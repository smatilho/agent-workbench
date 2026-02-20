#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
ROOT_DIR=$(cd "$SCRIPT_DIR/.." && pwd)
SOURCE_FILE="$ROOT_DIR/global/AGENTS.md"
TARGET_FILE="$HOME/AGENTS.md"
LOCAL_BIN="$HOME/.local/bin"

if [ ! -f "$SOURCE_FILE" ]; then
  echo "Missing source file: $SOURCE_FILE" >&2
  exit 1
fi

cp "$SOURCE_FILE" "$TARGET_FILE"
mkdir -p "$LOCAL_BIN"
ln -sf "$ROOT_DIR/bin/docs-list" "$LOCAL_BIN/docs-list"
ln -sf "$ROOT_DIR/bin/browser-tools" "$LOCAL_BIN/browser-tools"
ln -sf "$ROOT_DIR/bin/committer" "$LOCAL_BIN/committer"

echo "Installed global AGENTS to $TARGET_FILE"
echo "Installed docs-list launcher to $LOCAL_BIN/docs-list"
echo "Installed browser-tools launcher to $LOCAL_BIN/browser-tools"
echo "Installed committer launcher to $LOCAL_BIN/committer"
echo "Ensure $LOCAL_BIN is in PATH."
