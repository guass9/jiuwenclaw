#!/bin/sh
set -eu

LIVE_SITE_PACKAGES="${LIVE_SITE_PACKAGES:-/root/jiuwenclaw/lib/python3.11/site-packages}"
REPO_ROOT="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)"

rm -rf "$REPO_ROOT/jiuwenclaw" "$REPO_ROOT/jiuwenclaw-0.1.2.dist-info"
cp -a "$LIVE_SITE_PACKAGES/jiuwenclaw" "$REPO_ROOT/"
cp -a "$LIVE_SITE_PACKAGES/jiuwenclaw-0.1.2.dist-info" "$REPO_ROOT/"

echo "Captured live jiuwenclaw package into: $REPO_ROOT"
