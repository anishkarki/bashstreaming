#!/usr/bin/env bash
set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

case "$1" in
  start-broker)
    nohup bash "$PROJECT_ROOT/bin/broker.sh" >/dev/null 2>&1 &
    echo "Broker started."
    ;;
  stop-broker)
    pkill -f broker.sh && echo "Broker stopped."
    ;;
  produce)
    shift; bash "$PROJECT_ROOT/bin/producer.sh" "$@"
    ;;
  consume)
    shift; bash "$PROJECT_ROOT/bin/consumer.sh" "$@"
    ;;
  list-topics)
    source "$PROJECT_ROOT/lib/meta_store.sh"
    list_topics
    ;;
  *)
    echo "Usage: cli.sh {start-broker|stop-broker|produce|consume|list-topics}"
    ;;
esac
