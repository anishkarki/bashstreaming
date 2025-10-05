#!/usr/bin/env bash
set -euo pipefail
PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
cd "$PROJECT_ROOT"

# Clean environment
rm -rf topics/* meta/consumers/* meta/broker_queue || true

echo "Starting broker..."
nohup bash bin/broker.sh >/dev/null 2>&1 &
sleep 1

echo "Sending messages..."
bash bin/producer.sh test-topic "Hello World"
bash bin/producer.sh test-topic "Second Message"
sleep 1

echo "Consuming..."
output=$(bash bin/consumer.sh test-topic integration-consumer)
if [[ "$output" == *"Hello World"* && "$output" == *"Second Message"* ]]; then
  echo "Integration pipeline passed"
else
  echo "Integration pipeline failed"
fi

pkill -f broker.sh
