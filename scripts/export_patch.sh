#!/bin/sh
set -eu

REPO_ROOT="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)"
STAMP="$(date +%Y%m%d-%H%M%S)"
OUT_DIR="$REPO_ROOT/patches/$STAMP"
mkdir -p "$OUT_DIR"

git -C "$REPO_ROOT" format-patch --stdout HEAD~1..HEAD > "$OUT_DIR/0001-latest.patch"
echo "$OUT_DIR/0001-latest.patch"
