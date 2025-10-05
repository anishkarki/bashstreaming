#!/usr/bin/env bash
set -euo pipefail
PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$PROJECT_ROOT/conf/broker.conf"
source "$PROJECT_ROOT/lib/log.sh"

topic="$1"
consumer_id="${2:-default}"

[ -z "$topic" ] && echo "Usage: consumer.sh <topic> [consumer-id]" && exit 1

offset_file="$PROJECT_ROOT/meta/consumers/${consumer_id}.${topic}.offset"
topic_file="$PROJECT_ROOT/topics/$topic/data.log"

[ -f "$topic_file" ] || { log_error "Topic not found: $topic"; exit 1; }

touch "$offset_file"

offset=$(cat "$offset_file" 2>/dev/null || echo 0)
offset="${offset:-0}"

line_num=0

while IFS= read -r msg; do
    offset=$((offset+1))
    echo "$msg"
    echo "$offset" > "$offset_file"
    log_info "Consumer [$consumer_id] read message #$offset from [$topic]"
done <"$topic_file"
