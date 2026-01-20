#!/bin/bash

# Detect Screaming Frog installation
if [ -d "/Applications/Screaming Frog SEO Spider.app/Contents/Resources" ]; then
    SF_HOME="/Applications/Screaming Frog SEO Spider.app/Contents/Resources"
elif [ -d "$HOME/Applications/Screaming Frog SEO Spider.app/Contents/Resources" ]; then
    SF_HOME="$HOME/Applications/Screaming Frog SEO Spider.app/Contents/Resources"
elif [ -n "$SF_HOME" ]; then
    : # Use environment variable
else
    echo "Error: Screaming Frog installation not found."
    exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
BIN_DIR="$SCRIPT_DIR/../bin"

if [ ! -f "$BIN_DIR/ConfigBuilder.class" ]; then
    echo "ConfigBuilder not compiled. Run build.sh first."
    exit 1
fi

"$SF_HOME/jre/bin/java" \
    -cp "$BIN_DIR:$SF_HOME/ScreamingFrogSEOSpider.jar:$SF_HOME/lib/*" \
    ConfigBuilder "$@"
