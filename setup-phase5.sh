mkdir -p shared/middleware messaging/kafka messaging/schemas ci-cd/github-actions/workflows ci-cd/jenkins platform/gitops/argocd/projects platform/gitops/argocd/applications platform/security/kyverno/policies platform/security/external-secrets scripts

cat << 'EOF' > shared/package.json
{
  "name": "@generapay/shared",
  "version": "1.0.0",
  "description": "Shared middleware and utilities for GeneraPay services",
  "main": "index.js",
  "private": true,
  "dependencies": {
    "jsonwebtoken": "^9.0.2"
  }
}
EOF

cat << 'EOF' > shared/index.js
'use strict';
module.exports = {
  auth: require('./middleware/auth'),
};
EOF

cat << 'EOF' > shared/middleware/auth.js
'use strict';

const jwt = require('jsonwebtoken');

/**
 * JWT authentication middleware.
 * Verifies the Bearer token from the Authorization header.
 * Attaches the decoded payload to req.user.
 *
 * Algorithm is pinned to HS256 to prevent algorithm-substitution attacks.
 */
function authenticate(req, res, next) {
  const authHeader = req.headers['authorization'];

  if (!authHeader || !authHeader.startsWith('Bearer ')) {
    return res.status(401).json({ error: 'Authorization header required' });
  }

  const token = authHeader.slice(7);

  try {
    const payload = jwt.verify(token, process.env.JWT_SECRET, {
      algorithms: ['HS256'],
    });
    req.user = payload;
    next();
  } catch (err) {
    if (err.name === 'TokenExpiredError') {
      return res.status(401).json({ error: 'Token expired' });
    }
    return res.status(401).json({ error: 'Invalid token' });
  }
}

module.exports = { authenticate };
EOF

cat << 'EOF' > shared/README.md
# @generapay/shared

Shared utilities and middleware for GeneraPay microservices.

## Usage

Install locally (until a private registry is set up):
```bash
npm install file:../../shared
```

## Modules

- `shared/middleware/auth.js` — JWT Bearer token verification (HS256, algorithm-pinned)

## Note

Each service currently contains its own copy of `auth.middleware.js`.
Migrate services to use this shared library to eliminate algorithm drift risk.
EOF

cat << 'EOF' > messaging/kafka/topics.yaml
# GeneraPay Kafka Topic Definitions
# Apply with: bash messaging/kafka/create-topics.sh

topics:

  # Payment lifecycle events
  - name: generapay.payments.created
    partitions: 6
    replication_factor: 3
    config:
      retention.ms: 604800000        # 7 days
      cleanup.policy: delete
      compression.type: snappy

  - name: generapay.payments.status_changed
    partitions: 6
    replication_factor: 3
    config:
      retention.ms: 604800000
      cleanup.policy: delete
      compression.type: snappy

  # Transaction events
  - name: generapay.transactions.created
    partitions: 6
    replication_factor: 3
    config:
      retention.ms: 604800000
      cleanup.policy: delete
      compression.type: snappy

  # Notification requests
  - name: generapay.notifications.requested
    partitions: 3
    replication_factor: 3
    config:
      retention.ms: 259200000        # 3 days
      cleanup.policy: delete
      compression.type: snappy

  # Fraud assessment requests
  - name: generapay.fraud.assessment_requested
    partitions: 3
    replication_factor: 3
    config:
      retention.ms: 604800000
      cleanup.policy: delete
      compression.type: snappy

  # Audit events stream
  - name: generapay.audit.events
    partitions: 3
    replication_factor: 3
    config:
      retention.ms: 31536000000      # 365 days (compliance)
      cleanup.policy: delete
      compression.type: snappy

  # Dead-letter queues
  - name: generapay.dlq.notifications
    partitions: 1
    replication_factor: 3
    config:
      retention.ms: 2592000000       # 30 days
      cleanup.policy: delete

  - name: generapay.dlq.fraud
    partitions: 1
    replication_factor: 3
    config:
      retention.ms: 2592000000
      cleanup.policy: delete
EOF

cat << 'EOF' > messaging/kafka/create-topics.sh
#!/usr/bin/env bash
# Create GeneraPay Kafka topics
# Usage: bash messaging/kafka/create-topics.sh [BOOTSTRAP_SERVER]
# Default bootstrap: localhost:9092 (local dev)

set -euo pipefail

BOOTSTRAP=${1:-localhost:9092}

topics=(
  "generapay.payments.created:6:1"
  "generapay.payments.status_changed:6:1"
  "generapay.transactions.created:6:1"
  "generapay.notifications.requested:3:1"
  "generapay.fraud.assessment_requested:3:1"
  "generapay.audit.events:3:1"
  "generapay.dlq.notifications:1:1"
  "generapay.dlq.fraud:1:1"
)

for entry in "${topics[@]}"; do
  IFS=':' read -r topic partitions replication <<< "$entry"
  echo "Creating topic: $topic (partitions=$partitions, replication=$replication)"
  kafka-topics.sh \
    --bootstrap-server "$BOOTSTRAP" \
    --create \
    --if-not-exists \
    --topic "$topic" \
    --partitions "$partitions" \
    --replication-factor "$replication" || true
done

echo "Done. Listing all topics:"
kafka-topics.sh --bootstrap-server "$BOOTSTRAP" --list | grep generapay
EOF

cat << 'EOF' > messaging/schemas/payment-created.json
{
  "$schema": "http://json-schema.org/draft-07/schema#",
  "title": "PaymentCreated",
  "description": "Event emitted when a payment is created in payment-service",
  "type": "object",
  "required": ["eventId", "eventType", "version", "timestamp", "payload"],
  "properties": {
    "eventId":    { "type": "string", "format": "uuid" },
    "eventType":  { "type": "string", "const": "payment.created" },
    "version":    { "type": "string", "const": "1.0" },
    "timestamp":  { "type": "string", "format": "date-time" },
    "payload": {
      "type": "object",
      "required": ["paymentId", "paymentReference", "userId", "amount", "currency", "status"],
      "properties": {
        "paymentId":        { "type": "string", "format": "uuid" },
        "paymentReference": { "type": "string" },
        "userId":           { "type": "string", "format": "uuid" },
        "amount":           { "type": "string", "description": "Decimal string, e.g. '100.00'" },
        "currency":         { "type": "string", "minLength": 3, "maxLength": 3 },
        "paymentMethod":    { "type": "string" },
        "status":           { "type": "string", "enum": ["PENDING"] }
      }
    }
  }
}
EOF

cat << 'EOF' > messaging/schemas/notification-requested.json
{
  "$schema": "http://json-schema.org/draft-07/schema#",
  "title": "NotificationRequested",
  "type": "object",
  "required": ["eventId", "eventType", "version", "timestamp", "payload"],
  "properties": {
    "eventId":   { "type": "string", "format": "uuid" },
    "eventType": { "type": "string", "const": "notification.requested" },
    "version":   { "type": "string", "const": "1.0" },
    "timestamp": { "type": "string", "format": "date-time" },
    "payload": {
      "type": "object",
      "required": ["userId", "channel", "notificationType", "recipient", "message"],
      "properties": {
        "userId":           { "type": "string", "format": "uuid" },
        "channel":          { "type": "string", "enum": ["EMAIL", "SMS", "PUSH"] },
        "notificationType": { "type": "string" },
        "recipient":        { "type": "string" },
        "subject":          { "type": "string" },
        "message":          { "type": "string" },
        "metadata":         { "type": "object" },
        "idempotencyKey":   { "type": "string" }
      }
    }
  }
}
EOF

cat << 'EOF' > messaging/schemas/audit-event.json
{
  "$schema": "http://json-schema.org/draft-07/schema#",
  "title": "AuditEvent",
  "type": "object",
  "required": ["eventId", "eventType", "version", "timestamp", "payload"],
  "properties": {
    "eventId":   { "type": "string", "format": "uuid" },
    "eventType": { "type": "string", "const": "audit.event" },
    "version":   { "type": "string", "const": "1.0" },
    "timestamp": { "type": "string", "format": "date-time" },
    "payload": {
      "type": "object",
      "required": ["eventType", "action", "service"],
      "properties": {
        "eventType":    { "type": "string", "enum": ["AUTHENTICATION","AUTHORIZATION","PAYMENT","TRANSACTION","FRAUD","USER","ADMIN","SYSTEM","SECURITY"] },
        "action":       { "type": "string" },
        "actorId":      { "type": ["string", "null"] },
        "actorType":    { "type": "string", "enum": ["USER","SERVICE","ADMIN","SYSTEM"] },
        "service":      { "type": "string" },
        "resourceType": { "type": ["string", "null"] },
        "resourceId":   { "type": ["string", "null"] },
        "status":       { "type": "string", "enum": ["SUCCESS","FAILED","PENDING"] },
        "ipAddress":    { "type": ["string", "null"] },
        "metadata":     { "type": ["object", "null"] }
      }
    }
  }
}
EOF

cat << 'EOF' > ci-cd/github-actions/workflows/ci.yml
name: CI

on:
  push:
    branches: [main, develop]
  pull_request:
    branches: [main]

env:
  AWS_REGION: us-east-1
  ECR_REGISTRY: 300042230284.dkr.ecr.us-east-1.amazonaws.com

jobs:
  detect-changes:
    runs-on: ubuntu-24.04
    outputs:
      services: ${{ steps.filter.outputs.changes }}
    steps:
      - uses: actions/checkout@v4
      - uses: dorny/paths-filter@v3
        id: filter
        with:
          filters: |
            gateway: services/gateway/**
            auth-service: services/auth-service/**
            user-service: services/user-service/**
            payment-service: services/payment-service/**
            transaction-service: services/transaction-service/**
            ledger-service: services/ledger-service/**
            notification-service: services/notification-service/**
            reporting-service: services/reporting-service/**
            fraud-detection: services/fraud-detection/**
            audit-service: services/audit-service/**
            frontend: services/frontend/**
            admin-portal: services/admin-portal/**

  lint-and-test:
    runs-on: ubuntu-24.04
    strategy:
      matrix:
        service:
          - gateway
          - auth-service
          - user-service
          - payment-service
          - transaction-service
          - ledger-service
          - notification-service
          - reporting-service
          - fraud-detection
          - audit-service
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-node@v4
        with:
          node-version: '22'
          cache: 'npm'
          cache-dependency-path: services/${{ matrix.service }}/package-lock.json
      - name: Install dependencies
        run: npm ci
        working-directory: services/${{ matrix.service }}
      - name: Run tests
        run: npm test
        working-directory: services/${{ matrix.service }}
        env:
          NODE_ENV: test
          DATABASE_URL: postgresql://test:test@localhost:5432/test
          JWT_SECRET: test-secret-for-ci-only
          REDIS_URL: redis://localhost:6379

  terraform-validate:
    runs-on: ubuntu-24.04
    steps:
      - uses: actions/checkout@v4
      - uses: hashicorp/setup-terraform@v3
        with:
          terraform_version: '~1.9'
      - name: Terraform fmt check
        run: terraform fmt -check -recursive
        working-directory: infra/terraform
      - name: Terraform validate
        run: |
          terraform init -backend=false
          terraform validate
        working-directory: infra/terraform

  build-and-push:
    needs: [lint-and-test]
    runs-on: ubuntu-24.04
    if: github.ref == 'refs/heads/main' && github.event_name == 'push'
    permissions:
      id-token: write
      contents: read
    strategy:
      matrix:
        service:
          - gateway
          - auth-service
          - user-service
          - payment-service
          - transaction-service
          - ledger-service
          - notification-service
          - reporting-service
          - fraud-detection
          - audit-service
          - frontend
          - admin-portal
    steps:
      - uses: actions/checkout@v4
      - name: Configure AWS credentials
        uses: aws-actions/configure-aws-credentials@v4
        with:
          role-to-assume: arn:aws:iam::300042230284:role/generapay-github-actions
          aws-region: ${{ env.AWS_REGION }}
      - name: Login to ECR
        uses: aws-actions/amazon-ecr-login@v2
      - name: Build and push image
        run: |
          IMAGE_TAG=${{ github.sha }}
          IMAGE=${{ env.ECR_REGISTRY }}/generapay-${{ matrix.service }}
          docker build \
            --tag $IMAGE:$IMAGE_TAG \
            --tag $IMAGE:latest \
            --file services/${{ matrix.service }}/Dockerfile \
            services/${{ matrix.service }}
          docker push $IMAGE:$IMAGE_TAG
          docker push $IMAGE:latest
          echo "IMAGE_URI=$IMAGE:$IMAGE_TAG" >> $GITHUB_ENV
      - name: Scan image with Trivy
        uses: aquasecurity/trivy-action@0.24.0
        with:
          image-ref: ${{ env.IMAGE_URI }}
          format: table
          exit-code: 1
          ignore-unfixed: true
          severity: CRITICAL,HIGH
EOF

cat << 'EOF' > ci-cd/github-actions/workflows/deploy-dev.yml
name: Deploy to Dev

on:
  workflow_run:
    workflows: [CI]
    types: [completed]
    branches: [main]

jobs:
  deploy:
    runs-on: ubuntu-24.04
    if: ${{ github.event.workflow_run.conclusion == 'success' }}
    environment: dev
    permissions:
      id-token: write
      contents: read

    steps:
      - uses: actions/checkout@v4

      - name: Configure AWS credentials
        uses: aws-actions/configure-aws-credentials@v4
        with:
          role-to-assume: arn:aws:iam::300042230284:role/generapay-github-actions
          aws-region: us-east-1

      - name: Update kubeconfig
        run: aws eks update-kubeconfig --name generapay-dev --region us-east-1

      - name: Setup Helm
        uses: azure/setup-helm@v4
        with:
          version: '3.16.0'

      - name: Deploy via Helm
        run: |
          helm upgrade generapay charts/generapay \
            --install \
            --namespace generapay-dev \
            --create-namespace \
            --values charts/generapay/values.yaml \
            --values charts/generapay/values-dev.yaml \
            --set global.image.tag=${{ github.sha }} \
            --set global.image.registry=300042230284.dkr.ecr.us-east-1.amazonaws.com \
            --atomic \
            --timeout 10m \
            --wait

      - name: Smoke test
        run: bash scripts/smoke-test.sh https://dev-api.generapay.example.com

      - name: Rollback on failure
        if: failure()
        run: helm rollback generapay 0 --namespace generapay-dev
EOF

cat << 'EOF' > ci-cd/github-actions/workflows/security-scan.yml
name: Security Scan

on:
  schedule:
    - cron: '0 3 * * 1'  # Weekly on Monday at 03:00 UTC
  workflow_dispatch:

jobs:
  trivy-repo:
    runs-on: ubuntu-24.04
    steps:
      - uses: actions/checkout@v4
      - name: Run Trivy filesystem scan
        uses: aquasecurity/trivy-action@0.24.0
        with:
          scan-type: fs
          scan-ref: .
          format: sarif
          output: trivy-results.sarif
          severity: CRITICAL,HIGH
      - name: Upload SARIF
        uses: github/codeql-action/upload-sarif@v3
        with:
          sarif_file: trivy-results.sarif

      tfsec:
        runs-on: ubuntu-24.04
        steps:
          - uses: actions/checkout@v4
          - name: tfsec
            uses: aquasecurity/tfsec-action@v1.0.3
            with:
              working_directory: infra/terraform
              soft_fail: false

      dependency-audit:
        runs-on: ubuntu-24.04
        strategy:
          matrix:
            service:
              - gateway
              - auth-service
              - user-service
              - payment-service
              - transaction-service
              - ledger-service
              - notification-service
              - reporting-service
              - fraud-detection
              - audit-service
        steps:
          - uses: actions/checkout@v4
          - uses: actions/setup-node@v4
            with:
              node-version: '22'
          - run: npm audit --audit-level=high
            working-directory: services/${{ matrix.service }}
EOF

cat << 'EOF' > ci-cd/jenkins/Jenkinsfile
pipeline {
  agent { label 'docker' }

  environment {
    AWS_REGION      = 'us-east-1'
    ECR_REGISTRY    = '300042230284.dkr.ecr.us-east-1.amazonaws.com'
    EKS_CLUSTER_DEV = 'generapay-dev'
    HELM_CHART      = 'charts/generapay'
  }

  stages {

    stage('Checkout') {
      steps { checkout scm }
    }

    stage('Test') {
      parallel {
        stage('gateway')              { steps { sh 'cd services/gateway && npm ci && npm test' } }
        stage('auth-service')         { steps { sh 'cd services/auth-service && npm ci && npm test' } }
        stage('user-service')         { steps { sh 'cd services/user-service && npm ci && npm test' } }
        stage('payment-service')      { steps { sh 'cd services/payment-service && npm ci && npm test' } }
        stage('transaction-service')  { steps { sh 'cd services/transaction-service && npm ci && npm test' } }
        stage('ledger-service')       { steps { sh 'cd services/ledger-service && npm ci && npm test' } }
        stage('notification-service') { steps { sh 'cd services/notification-service && npm ci && npm test' } }
        stage('reporting-service')    { steps { sh 'cd services/reporting-service && npm ci && npm test' } }
        stage('fraud-detection')      { steps { sh 'cd services/fraud-detection && npm ci && npm test' } }
        stage('audit-service')        { steps { sh 'cd services/audit-service && npm ci && npm test' } }
      }
    }

    stage('Build & Scan') {
      when { branch 'main' }
      steps {
        script {
          def services = [
            'gateway', 'auth-service', 'user-service', 'payment-service',
            'transaction-service', 'ledger-service', 'notification-service',
            'reporting-service', 'fraud-detection', 'audit-service',
            'frontend', 'admin-portal'
          ]
          services.each { svc ->
            def image = "${ECR_REGISTRY}/generapay-${svc}:${env.GIT_COMMIT}"
            sh "docker build -t ${image} services/${svc}"
            sh "trivy image --exit-code 1 --severity CRITICAL,HIGH ${image}"
            sh "docker push ${image}"
          }
        }
      }
    }

    stage('Deploy Dev') {
      when { branch 'main' }
      steps {
        withAWS(credentials: 'aws-generapay-cicd', region: AWS_REGION) {
          sh "aws eks update-kubeconfig --name ${EKS_CLUSTER_DEV} --region ${AWS_REGION}"
          sh """
            helm upgrade generapay ${HELM_CHART} \\
              --install \\
              --namespace generapay-dev \\
              --values ${HELM_CHART}/values.yaml \\
              --values ${HELM_CHART}/values-dev.yaml \\
              --set global.image.tag=${env.GIT_COMMIT} \\
              --set global.image.registry=${ECR_REGISTRY} \\
              --atomic --timeout 10m
          """
        }
      }
    }

    stage('Smoke Test') {
      when { branch 'main' }
      steps { sh 'bash scripts/smoke-test.sh https://dev-api.generapay.example.com' }
    }
  }

  post {
    failure {
      sh 'helm rollback generapay 0 --namespace generapay-dev || true'
    }
  }
}
EOF

cat << 'EOF' > platform/gitops/argocd/app-of-apps.yaml
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: generapay-app-of-apps
  namespace: argocd
  finalizers:
    - resources-finalizer.argocd.argoproj.io
spec:
  project: generapay
  source:
    repoURL: https://github.com/elvdevops/generapay.git
    targetRevision: HEAD
    path: platform/gitops/argocd/applications
  destination:
    server: https://kubernetes.default.svc
    namespace: argocd
  syncPolicy:
    automated:
      prune: true
      selfHeal: true
    syncOptions:
      - CreateNamespace=true
EOF

cat << 'EOF' > platform/gitops/argocd/projects/generapay.yaml
apiVersion: argoproj.io/v1alpha1
kind: AppProject
metadata:
  name: generapay
  namespace: argocd
spec:
  description: GeneraPay fintech platform
  sourceRepos:
    - https://github.com/elvdevops/generapay.git
    - https://charts.bitnami.com/bitnami
    - https://aws.github.io/eks-charts
  destinations:
    - namespace: generapay-dev
      server: https://kubernetes.default.svc
    - namespace: generapay-staging
      server: https://kubernetes.default.svc
    - namespace: generapay-prod
      server: https://kubernetes.default.svc
    - namespace: argocd
      server: https://kubernetes.default.svc
  clusterResourceWhitelist:
    - group: ''
      kind: Namespace
  namespaceResourceWhitelist:
    - group: '*'
      kind: '*'
  orphanedResources:
    warn: true
EOF

cat << 'EOF' > platform/gitops/argocd/applications/generapay-dev.yaml
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: generapay-dev
  namespace: argocd
  finalizers:
    - resources-finalizer.argocd.argoproj.io
spec:
  project: generapay
  source:
    repoURL: https://github.com/elvdevops/generapay.git
    targetRevision: HEAD
    path: charts/generapay
    helm:
      valueFiles:
        - values.yaml
        - values-dev.yaml
  destination:
    server: https://kubernetes.default.svc
    namespace: generapay-dev
  syncPolicy:
    automated:
      prune: true
      selfHeal: true
    syncOptions:
      - CreateNamespace=true
      - PrunePropagationPolicy=foreground
    retry:
      limit: 3
      backoff:
        duration: 30s
        maxDuration: 3m
        factor: 2
  revisionHistoryLimit: 5
EOF

cat << 'EOF' > platform/gitops/argocd/applications/generapay-staging.yaml
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: generapay-staging
  namespace: argocd
  finalizers:
    - resources-finalizer.argocd.argoproj.io
spec:
  project: generapay
  source:
    repoURL: https://github.com/elvdevops/generapay.git
    targetRevision: HEAD
    path: charts/generapay
    helm:
      valueFiles:
        - values.yaml
        - values-staging.yaml
  destination:
    server: https://kubernetes.default.svc
    namespace: generapay-staging
  syncPolicy:
    syncOptions:
      - CreateNamespace=true
      - PrunePropagationPolicy=foreground
  revisionHistoryLimit: 5
EOF

cat << 'EOF' > platform/gitops/argocd/applications/generapay-prod.yaml
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: generapay-prod
  namespace: argocd
  finalizers:
    - resources-finalizer.argocd.argoproj.io
spec:
  project: generapay
  source:
    repoURL: https://github.com/elvdevops/generapay.git
    targetRevision: HEAD
    path: charts/generapay
    helm:
      valueFiles:
        - values.yaml
        - values-prod.yaml
  destination:
    server: https://kubernetes.default.svc
    namespace: generapay-prod
  # No automated sync for production — must be triggered manually
  syncPolicy:
    syncOptions:
      - CreateNamespace=true
      - PrunePropagationPolicy=foreground
  revisionHistoryLimit: 10
EOF

cat << 'EOF' > platform/security/kyverno/policies/disallow-latest-tag.yaml
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  name: disallow-latest-tag
  annotations:
    policies.kyverno.io/title: Disallow Latest Tag
    policies.kyverno.io/severity: high
    policies.kyverno.io/description: >-
      Requiring image tags and disallowing 'latest' helps ensure images
      are pinned to specific versions for reproducibility.
spec:
  validationFailureAction: Enforce
  background: true
  rules:
    - name: require-image-tag
      match:
        any:
          - resources:
              kinds: [Pod]
              namespaces: [generapay-dev, generapay-staging, generapay-prod]
      validate:
        message: "An image tag is required. Use a specific version, not 'latest'."
        pattern:
          spec:
            containers:
              - image: "*:*"
    - name: disallow-latest-tag
      match:
        any:
          - resources:
              kinds: [Pod]
              namespaces: [generapay-staging, generapay-prod]
      validate:
        message: "Image tag 'latest' is not allowed in staging or production."
        pattern:
          spec:
            containers:
              - image: "!*:latest"
EOF

cat << 'EOF' > platform/security/kyverno/policies/require-resource-limits.yaml
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  name: require-resource-limits
  annotations:
    policies.kyverno.io/title: Require Resource Limits
    policies.kyverno.io/severity: medium
spec:
  validationFailureAction: Enforce
  background: true
  rules:
    - name: require-limits
      match:
        any:
          - resources:
              kinds: [Pod]
              namespaces: [generapay-dev, generapay-staging, generapay-prod]
      validate:
        message: "CPU and memory limits are required for all containers."
        pattern:
          spec:
            containers:
              - resources:
                  limits:
                    cpu: "?*"
                    memory: "?*"
EOF

cat << 'EOF' > platform/security/kyverno/policies/disallow-privileged.yaml
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  name: disallow-privileged-containers
  annotations:
    policies.kyverno.io/title: Disallow Privileged Containers
    policies.kyverno.io/severity: critical
spec:
  validationFailureAction: Enforce
  background: true
  rules:
    - name: disallow-privileged
      match:
        any:
          - resources:
              kinds: [Pod]
              namespaces: [generapay-dev, generapay-staging, generapay-prod]
      validate:
        message: "Privileged containers are not allowed."
        pattern:
          spec:
            containers:
              - =(securityContext):
                  =(privileged): false
EOF

cat << 'EOF' > platform/security/external-secrets/cluster-secret-store.yaml
apiVersion: external-secrets.io/v1beta1
kind: ClusterSecretStore
metadata:
  name: aws-secrets-manager
spec:
  provider:
    aws:
      service: SecretsManager
      region: us-east-1
      auth:
        jwt:
          serviceAccountRef:
            name: external-secrets-sa
            namespace: external-secrets
EOF

cat << 'EOF' > platform/security/external-secrets/generapay-runtime-secrets.yaml
apiVersion: external-secrets.io/v1beta1
kind: ExternalSecret
metadata:
  name: generapay-runtime-secrets
  namespace: generapay-dev
spec:
  refreshInterval: 5m
  secretStoreRef:
    name: aws-secrets-manager
    kind: ClusterSecretStore
  target:
    name: generapay-runtime-secrets
    creationPolicy: Owner
  data:
    - secretKey: JWT_SECRET
      remoteRef:
        key: generapay-dev-secrets
        property: JWT_SECRET
    - secretKey: DATABASE_URL
      remoteRef:
        key: generapay-dev-secrets
        property: DATABASE_URL
    - secretKey: REDIS_URL
      remoteRef:
        key: generapay-dev-secrets
        property: REDIS_URL
    - secretKey: KAFKA_BROKERS
      remoteRef:
        key: generapay-dev-secrets
        property: KAFKA_BROKERS
EOF

cat << 'EOF' > scripts/smoke-test.sh
#!/usr/bin/env bash
# GeneraPay smoke test
# Usage: bash scripts/smoke-test.sh [BASE_URL]
# Default: http://localhost:3000

set -euo pipefail

BASE=${1:-http://localhost:3000}
PASS=0
FAIL=0

check() {
  local name="$1" url="$2" expected="$3"
  local status
  status=$(curl -s -o /dev/null -w "%{http_code}" "$url" 2>/dev/null || echo 000)
  if [ "$status" = "$expected" ]; then
    echo "  ✅ $name → HTTP $status"
    ((PASS++))
  else
    echo "  ❌ $name → HTTP $status (expected $expected)"
    ((FAIL++))
  fi
}

echo "=== GeneraPay Smoke Test ==="
echo "Target: $BASE"
echo ""

echo "--- Gateway ---"
check "Gateway health"    "$BASE/health"                     200

echo "--- Auth service (via gateway) ---"
check "Auth health"       "$BASE/api/v1/auth/health"         200

echo "--- Protected routes (expect 401 without token) ---"
check "Users 401"         "$BASE/api/v1/users"               401
check "Payments 401"      "$BASE/api/v1/payments"            401
check "Transactions 401"  "$BASE/api/v1/transactions"        401
check "Ledger 401"        "$BASE/api/v1/ledger"              401
check "Reports 401"       "$BASE/api/v1/reports"             401
check "Fraud 401"         "$BASE/api/v1/fraud"               401
check "Audit 401"         "$BASE/api/v1/audit"               401

echo ""
echo "=== Results: $PASS passed, $FAIL failed ==="

[ "$FAIL" -eq 0 ] || exit 1
EOF

cat << 'EOF' > scripts/db-migrate.sh
#!/usr/bin/env bash
# GeneraPay database migration helper
# Applies SQL init files in order
# Usage: bash scripts/db-migrate.sh [DATABASE_URL]

set -euo pipefail

DB_URL=${1:-${DATABASE_URL:-}}

if [ -z "$DB_URL" ]; then
  echo "ERROR: DATABASE_URL not set and no argument provided" >&2
  exit 1
fi

echo "=== GeneraPay DB Migration ==="
echo "Target: $(echo "$DB_URL" | sed 's|:[^@]*@|:***@|')"  # mask password

for file in data/init/*.sql; do
  echo "Applying: $file"
  psql "$DB_URL" -f "$file"
  echo "  ✅ Done"
done

echo "=== Migration complete ==="
EOF

cat << 'EOF' > scripts/rollback.sh
#!/usr/bin/env bash
# GeneraPay Helm rollback helper
# Usage: bash scripts/rollback.sh <environment> [revision]
# Example: bash scripts/rollback.sh dev
#          bash scripts/rollback.sh prod 5

set -euo pipefail

ENV=${1:-}
REVISION=${2:-0}  # 0 = one revision back

if [ -z "$ENV" ]; then
  echo "Usage: bash scripts/rollback.sh <dev|staging|prod> [revision]" >&2
  exit 1
fi

case "$ENV" in
  dev)     CLUSTER=generapay-dev;     NAMESPACE=generapay-dev ;;
  staging) CLUSTER=generapay-staging; NAMESPACE=generapay-staging ;;
  prod)    CLUSTER=generapay-prod;    NAMESPACE=generapay-prod ;;
  *) echo "Unknown environment: $ENV" >&2; exit 1 ;;
esac

echo "=== GeneraPay Rollback ==="
echo "Environment : $ENV"
echo "Cluster     : $CLUSTER"
echo "Namespace   : $NAMESPACE"
echo "Revision    : $( [ "$REVISION" = "0" ] && echo 'previous' || echo "$REVISION" )"
echo ""

# Update kubeconfig
aws eks update-kubeconfig --name "$CLUSTER" --region us-east-1

# Show current history
echo "Current Helm history:"
helm history generapay --namespace "$NAMESPACE" --max 5

# Confirm for production
if [ "$ENV" = "prod" ]; then
  read -rp "CONFIRM production rollback? [yes/no]: " confirm
  [ "$confirm" = "yes" ] || { echo "Aborted."; exit 0; }
fi

# Execute rollback
helm rollback generapay "$REVISION" --namespace "$NAMESPACE" --wait --timeout 5m

# Verify
echo ""
echo "Post-rollback status:"
helm status generapay --namespace "$NAMESPACE"
bash scripts/smoke-test.sh

echo "=== Rollback complete ==="
EOF

chmod +x messaging/kafka/create-topics.sh scripts/smoke-test.sh scripts/db-migrate.sh scripts/rollback.sh
