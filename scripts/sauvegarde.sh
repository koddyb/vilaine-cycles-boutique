#!/usr/bin/env bash
# Backup of the shop: database (products, orders, settings, pages) + media (product images, logo).
# Usage: scripts/sauvegarde.sh [destination folder inside sauvegardes/, default: sauvegardes/]
# Same commands as in a Local site shell, run through the Docker "cli" service:
#   wp db export sauvegardes/base-$(date +%F).sql
#   tar -czf sauvegardes/medias-$(date +%F).tar.gz -C wp-content uploads
# Nightly on a server: see README (cron + copy to a remote storage, never the site's disk).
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
cli_as_me sh -c "mkdir -p /var/www/html/wp-content/uploads && tar -czf '$dest/medias-$day.tar.gz' -C /var/www/html/wp-content uploads"

ls -lh "$ROOT/sauvegardes${sub:+/$sub}"/*"$day"* | awk '{print "   " $5 "  " $9}'
