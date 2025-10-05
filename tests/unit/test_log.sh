#!/bin/bash
set -euo pipefail

# Load project root helper
source "$(dirname "${BASH_SOURCE[0]}")/../../lib/path.sh"
PROJECT_ROOT="$(get_project_root)"

# Load the log library
source "$PROJECT_ROOT/lib/log.sh"

# Test the log functions
log_info "This is an info message"
log_error "This is an error message"

echo "Logging test passed"

