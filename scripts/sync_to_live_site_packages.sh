#!/bin/sh
set -eu

LIVE_SITE_PACKAGES="${LIVE_SITE_PACKAGES:-/root/jiuwenclaw/lib/python3.11/site-packages}"
REPO_ROOT="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)"

if [ ! -d "$REPO_ROOT/jiuwenclaw" ]; then
  echo "Missing repo package dir: $REPO_ROOT/jiuwenclaw" >&2
  exit 1
fi

rm -rf "$LIVE_SITE_PACKAGES/jiuwenclaw"
cp -a "$REPO_ROOT/jiuwenclaw" "$LIVE_SITE_PACKAGES/"

echo "Synced repo jiuwenclaw package into: $LIVE_SITE_PACKAGES"
