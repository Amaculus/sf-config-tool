#!/bin/bash
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
"$SCRIPT_DIR/../scripts/run.sh" --inspect --config "$1" --prefix "mCrawlConfig"
