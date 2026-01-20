#!/bin/bash
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
"$SCRIPT_DIR/../scripts/run.sh" --build \
    --template "$1" \
    --output "$2" \
    --patches "$(cat "$SCRIPT_DIR/sample-patches.json")" \
    --dry-run
