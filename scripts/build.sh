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
    echo "Set SF_HOME environment variable to your SF installation path."
    exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SRC_DIR="$SCRIPT_DIR/../src"
OUT_DIR="$SCRIPT_DIR/../bin"

mkdir -p "$OUT_DIR"

echo "Compiling ConfigBuilder..."
"$SF_HOME/jre/bin/javac" \
    -cp "$SF_HOME/ScreamingFrogSEOSpider.jar:$SF_HOME/lib/*" \
    -d "$OUT_DIR" \
    "$SRC_DIR/ConfigBuilder.java"

if [ $? -eq 0 ]; then
    echo "Build successful: $OUT_DIR/ConfigBuilder.class"
else
    echo "Build failed."
    exit 1
fi
