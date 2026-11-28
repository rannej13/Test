#!/usr/bin/env bash
# Setup helper for the EWL Technologies site (ewltech.co.uk) on the Petavilo server.
# Contains no secrets: it uses the server's own read-only deploy key.
set -euo pipefail
KEY=/root/.ssh/ewltech-deploy
[ -f "$KEY" ] || { echo "Key $KEY not found. Make it first with ssh-keygen."; exit 1; }
mkdir -p /root/.ssh && chmod 700 /root/.ssh
if ! grep -q "Host github-ewltech" /root/.ssh/config 2>/dev/null; then
  printf 'Host github-ewltech\n  HostName github.com\n  User git\n  IdentityFile %s\n  IdentitiesOnly yes\n' "$KEY" >> /root/.ssh/config
fi
ssh-keyscan -t ed25519 github.com >> /root/.ssh/known_hosts 2>/dev/null
if [ ! -d /opt/ewltech/.git ]; then
  git clone git@github-ewltech:rannej13/ewltech.git /opt/ewltech
fi
bash /opt/ewltech/deploy/install.sh
