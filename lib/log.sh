#!/bin/bash
# Logging utility
#------------------------
# Logging utility for Bash-kafka
#------------------------
set -euo pipefail

# --- Find project root (reuses path.sh if available) ---
if [ -f "$(dirname "${BASH_SOURCE[0]}")/path.sh" ]; then
  source "$(dirname "${BASH_SOURCE[0]}")/path.sh"
  PROJECT_ROOT="$(get_project_root)"
else
  PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
fi

mkdir -p "$PROJECT_ROOT/logs"
LOG_FILE="$PROJECT_ROOT/logs/bash-kafka.log"
LOG_LEVEL="${LOG_LEVEL:-INFO}"

_log_level_value() {
  case "$1" in
    DEBUG) echo 0 ;;
    INFO)  echo 1 ;;
    WARN)  echo 2 ;;
    ERROR) echo 3 ;;
    *)     echo 1 ;; # default INFO
  esac
}

log() {
  local level="$1"; shift
  local msg="$*"
  local ts
  ts=$(date -u +"%Y-%m-%dT%H:%M:%SZ")

  local level_value=$(_log_level_value "$level")
  local current_value=$(_log_level_value "$LOG_LEVEL")

  # Only log if level >= configured level
  if [ "$level_value" -ge "$current_value" ]; then
    printf '%s %s [%s] %s\n' "$ts" "$USER" "$level" "$msg" >> "$LOG_FILE"
  fi
}

log_debug() { log DEBUG "$*"; }
log_info()  { log INFO  "$*"; }
log_warn()  { log WARN  "$*"; }
log_error() { log ERROR "$*"; }