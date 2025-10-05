#!/bin/bash

set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
source "$PROJECT_ROOT/lib/meta_store.sh"

topic_name="unit-test-topic"
create_topic "$topic_name"

if [ -d "$PROJECT_ROOT/topics/$topic_name" ]; then
    echo "Meta_store.sh topic creation passed"
else
    echo "Meta_store.sh topic creation failed"
fi