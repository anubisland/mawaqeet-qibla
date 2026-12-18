#!/usr/bin/env bash
# Deploy the static app to https://mawaqeet.elwazir.org (self-hosted Caddy on TrueNAS).
set -euo pipefail
cd "$(dirname "$0")/.."

SLUG="mawaqeet"
REMOTE="admin@ssh.elwazir.org"
DEST="/mnt/ZFS/elwazir-apps/www/${SLUG}/"
SSH_CMD='ssh -o ProxyCommand="cloudflared access ssh --hostname %h"'

OUT="$(mktemp -d)"
trap 'rm -rf "$OUT"' EXIT

# Plain static site: copy only the runtime files.
cp index.html styles.css manifest.json sw.js "$OUT/"
cp -R js icons "$OUT/"

if [[ ! -f "$OUT/index.html" ]]; then
  echo "index.html missing from build output; refusing to deploy" >&2
  exit 1
fi

# mktemp dirs are 0700 and rsync -a preserves modes; make output world-readable for Caddy.
find "$OUT" -type d -exec chmod 755 {} +
find "$OUT" -type f -exec chmod 644 {} +

eval "$SSH_CMD" "$REMOTE" "mkdir -p '$DEST'"
rsync -az --delete --exclude='.*' -e "$SSH_CMD" "$OUT/" "$REMOTE:$DEST"
echo "Deployed to https://${SLUG}.elwazir.org/"
