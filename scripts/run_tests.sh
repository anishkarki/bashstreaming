#!/bin/bash
set -euo pipefail # stop on error signal, unset variable, set the exit status of a pipeline to the exit status of the last command that returned a non-zero status.

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

echo "Running all the tests..."

for test in "$PROJECT_ROOT"/tests/**/*.sh "$PROJECT_ROOT"/tests/*.sh; do
    [ -f "$test" ] || continue
    echo "Running $test"
    bash "$test"
done

echo "All tests completed successfully."