#!/bin/bash
#---------------------------------------
# Shebang
# the directories
# pipefail for strict fail safety
# get the topic and msg and use shift for ease
# Validate inputs: if topic is empty
#---------------------------------------
set -euo pipefail
PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$PROJECT_ROOT/conf/broker.conf"
source "$PROJECT_ROOT/lib/log.sh"

topic="$1"; shift
msg="$*"

[ -z "$topic" ] && echo "Usage: producer.sh <topic> <message>" && exit 1
[ -p "$BROKER_QUEUE" ] || { log_error "Broker not running"; exit 1; }

echo "${topic}| ${msg}" > "$BROKER_QUEUE"
log_info "sent message to broker: topic=$topic msg=$msg"