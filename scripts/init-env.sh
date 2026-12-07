#!/usr/bin/env bash
# Create .env from .env.example with random secrets. Never prints a secret, never overwrites.
# Usage: scripts/init-env.sh
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

[ -f .env.example ] || { echo "ERROR: .env.example is missing" >&2; exit 1; }
[ ! -e .env ] || { echo ".env already exists: nothing done (delete it yourself to regenerate)"; exit 0; }

rand() { openssl rand -base64 48 | tr -dc 'A-Za-z0-9' | head -c "$1"; }

umask 077
awk -v dbp="$(rand 32)" -v rootp="$(rand 32)" -v adminp="$(rand 24)" -v webhook="$(openssl rand -hex 32)" '
  /^DB_PASSWORD=$/       { print "DB_PASSWORD=" dbp; next }
  /^DB_ROOT_PASSWORD=$/  { print "DB_ROOT_PASSWORD=" rootp; next }
  /^WP_ADMIN_USER=$/     { print "WP_ADMIN_USER=gerant-vilaine"; next }
  /^WP_ADMIN_PASSWORD=$/ { print "WP_ADMIN_PASSWORD=" adminp; next }
  /^VILAINE_WC_WEBHOOK_SECRET=$/ { print "VILAINE_WC_WEBHOOK_SECRET=" webhook; next }
  { print }
' .env.example > .env

echo ".env created (mode 600). Admin login: gerant-vilaine, password: see WP_ADMIN_PASSWORD in .env"
echo "Card payments: add your Stripe *test* keys to .env yourself if needed."
