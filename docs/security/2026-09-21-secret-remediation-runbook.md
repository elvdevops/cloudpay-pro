# Security Remediation Runbook

## Context

The file `infra/bootstrap/terraform.tfstate` was committed to Git and contains:
- AWS Account ID
- S3 bucket ARN
- DynamoDB table ARN

The file `infra/terraform/environments/dev/terraform.tfvars` was committed and contains:
- Route53 Hosted Zone ID
- RDS master username
- Domain name

> ⚠️ These files are in `.gitignore` going forward but the history must be purged.

---

## Step 1 — Rotate Credentials (Do this FIRST)

Before purging history, assume the exposed credentials may be compromised.

### AWS Credentials
```bash
# Identify all active access keys for the CI/CD IAM user
aws iam list-access-keys --user-name generapay-dev-cicd

# Delete the old key
aws iam delete-access-key --user-name generapay-dev-cicd --access-key-id <KEY_ID>

# Create a new key and update in Secrets Manager
aws iam create-access-key --user-name generapay-dev-cicd
```

### RDS Master Password
```bash
aws rds modify-db-instance \
  --db-instance-identifier <your-rds-id> \
  --master-user-password <new-strong-password> \
  --apply-immediately
```

### JWT Secret
Rotate `JWT_SECRET` in AWS Secrets Manager. Note: rotating will invalidate all active sessions.
```bash
aws secretsmanager put-secret-value \
  --secret-id generapay-dev-secrets \
  --secret-string '{"JWT_SECRET":"<new-64-char-random-string>"}'
```

---

## Step 2 — Purge Git History

> ⚠️ This is a destructive operation. ALL team members must re-clone after this.

### Prerequisites
```bash
pip install git-filter-repo
```

### Purge tfstate and sensitive tfvars
```bash
# Clone a fresh copy for the operation
git clone --mirror https://github.com/elvdevops/generapay.git generapay-mirror
cd generapay-mirror

# Remove specific files from all history
git filter-repo --force \
  --path infra/bootstrap/terraform.tfstate --invert-paths

git filter-repo --force \
  --path infra/bootstrap/terraform.tfstate.backup --invert-paths

git filter-repo --force \
  --path infra/terraform/dev.tfplan --invert-paths

# Push purged history
git push --force
```

### Verify the files are gone
```bash
git log --all --full-history -- infra/bootstrap/terraform.tfstate
# Should return no output
```

---

## Step 3 — Team Re-clone

Notify all team members:
```
ATTENTION: The repository history has been rewritten to remove committed secrets.
Please delete your local clone and re-clone:

  git clone https://github.com/elvdevops/generapay.git

Do NOT git pull or git fetch — this will fail or corrupt your local copy.
```

---

## Step 4 — Add Branch Protection

In GitHub → Settings → Branches → Add rule for `main`:
- ✅ Require pull request reviews
- ✅ Require status checks to pass
- ✅ Restrict who can push
- ✅ Do not allow bypassing the above rules

---

## Step 5 — Enable GitHub Secret Scanning

In GitHub → Settings → Security → Secret scanning:
- ✅ Enable secret scanning
- ✅ Enable push protection

This prevents future accidental secret commits.

---

## References
- [git-filter-repo docs](https://github.com/newren/git-filter-repo)
- [GitHub secret scanning](https://docs.github.com/en/code-security/secret-scanning)
- [AWS credential rotation](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_access-keys.html)
