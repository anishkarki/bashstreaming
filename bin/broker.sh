#!/bin/bash
#------
# Shebang: which environment to use to run
# Strict error handling with -e (exit for fail-fast), -u (unset variable as error) -o if any command in the pipeline fails the whole pipeline fails
# project directory structure
# source runs the files in the current shell
# Ensure the directory and qqueue exists
# Gracefull shutdown with TRAP. handle when user press Ctrl + C, kills process or exit, ensure clean shutdown
# save process id
# the broker daemon for the named pipe
#
# read message in the broker queue, the expected format will be topic_name | message_content
# everything before | will be gone to topic
# everyuthing after the | will be content andif the topic and message is empty then skip
# write topic content to specific folder in data.log. Persistant append-only log like kafka segement files
# How to send the message: echo "users|{\"id\":123,\"name\":\"Alice\"}" > /tmp/broker-1.fifo
#------

set -euo pipefail

PROJECT_ROOT="$(cd $(dirname ${BASH_SOURCE[0]})/.. && pwd)"
source "$PROJECT_ROOT/conf/broker.conf"
source "$PROJECT_ROOT/lib/log.sh"
source "$PROJECT_ROOT/lib/meta_store.sh"

mkdir -p "$META_DIR" "$TOPIC_DIR"
[ -p "$BROKER_QUEUE" ] || mkfifo "$BROKER_QUEUE"

# A named pipe (mkfifo) lets processes communicate: one writes, another reads—like a queue.
# Example: echo "hello" > /tmp/my.fifo blocks until another process reads from it. 

log_info "starting broker $BROKER_NAME (ID: $BROKER_ID)"

#TRAP for clean shutdown
cleanup(){
    log_info "BROKER shutting down"
    rm -f "$BROKER_PID" "BROKER_QUEUE"
    exit 0
}
trap cleanup SIGINT SIGTERM EXIT

echo $$ > "$BROKER_PID"
log_info "Broker PID $$ saved to $BROKER_PID"

while true; do
  # Open FIFO in read-only + blocking mode
  while read -r message; do
    topic="${message%%|*}"
    content="${message#*|}"
    [ -z "$topic" ] && continue
    [ -z "$content" ] && continue
    
    mkdir -p "$TOPIC_DIR/$topic"
    echo "$content" >>"$TOPIC_DIR/$topic/data.log"
    log_info "Appended message to [$topic]: $content"
  done < "$BROKER_QUEUE"
done