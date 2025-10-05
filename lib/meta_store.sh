#!/usr/bin/env bash
#-----------------------------------------------
# Meta store module -- manages topics and metadata
#-----------------------------------------------
set -euo pipefail

# Always compute absolute project root
source "$(dirname "${BASH_SOURCE[0]}")/path.sh"
PROJECT_ROOT="$(get_project_root)"

# Now load logging with absolute path
source "$PROJECT_ROOT/lib/log.sh"

TOPIC_DIR="$PROJECT_ROOT/topics"
META_DIR="$PROJECT_ROOT/meta"

mkdir -p "$TOPIC_DIR" "$META_DIR/consumers"

create_topic() {
  local topic="$1"
  local topic_path="$TOPIC_DIR/$topic"
  if [ -d "${topic_path}" ]; then
    log_warn "Topic '$topic' already exists."
  else
    mkdir -p "$topic_path"
    log_info "Created topic '$topic' at $topic_path"
  fi
}

list_topics() {
  log_info "Listing topics in $TOPIC_DIR"
  find "$TOPIC_DIR" -mindepth 1 -maxdepth 1 -type d -exec basename {} \;
}
