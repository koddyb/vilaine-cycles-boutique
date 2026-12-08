#!/usr/bin/env bash
# Backup of the shop: database (products, orders, settings, pages) + media (product images, logo).
# Usage: scripts/sauvegarde.sh [destination folder inside sauvegardes/, default: sauvegardes/]
# Same commands as in a Local site shell, run through the Docker "cli" service:
#   wp db export sauvegardes/base-$(date +%F).sql
#   tar -czf sauvegardes/medias-$(date +%F).tar.gz -C wp-content uploads
# Nightly on a server: see README (cron + copy to a remote storage, never the site's disk).
# sauvegardes/demo/ is versioned: the export fails there if a secret is found (purge the base first, see README).
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/_lib.sh"
sub=${1:-}
dest="/sauvegardes${sub:+/$sub}"
mkdir -p "$ROOT/sauvegardes${sub:+/$sub}"
day=$(date +%F)
docker compose up -d --wait db wordpress >/dev/null
log "Database -> sauvegardes${sub:+/$sub}/base-$day.sql"
wp_as_me db export "$dest/base-$day.sql" --add-drop-table
log "Media -> sauvegardes${sub:+/$sub}/medias-$day.tar.gz"
# WooCommerce logs (uploads/wc-logs) can hold e-mails, payment errors and keys: never in a backup.
cli_as_me sh -c "mkdir -p /var/www/html/wp-content/uploads && tar -czf '$dest/medias-$day.tar.gz' --exclude='uploads/wc-logs' -C /var/www/html/wp-content uploads"
if [ "$sub" = demo ]; then
  log "Secret check (versioned demo backup)"
  secrets='sk_test|pk_test|rk_test|sk_live|pk_live|rk_live|whsec_|(ck|cs)_[0-9a-f]{40}'
  if grep -qE "$secrets" "$ROOT/sauvegardes/demo/base-$day.sql" \
    || tar -xzOf "$ROOT/sauvegardes/demo/medias-$day.tar.gz" | grep -aqE "$secrets"; then
    rm -f "$ROOT/sauvegardes/demo/base-$day.sql" "$ROOT/sauvegardes/demo/medias-$day.tar.gz"
    die "secret found: demo backup deleted, purge the database first (README, section Sauvegarde)"
  fi
fi
ls -lh "$ROOT/sauvegardes${sub:+/$sub}"/*"$day"* | awk '{print "   " $5 "  " $9}'
