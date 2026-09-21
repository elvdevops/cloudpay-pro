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
