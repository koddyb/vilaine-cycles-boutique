#!/usr/bin/env bash
# Rebuild the shop from the repository and a backup, on any machine with Docker.
# Usage: scripts/restauration.sh [--yes] [base.sql] [medias.tar.gz]
#   Defaults: the most recent sauvegardes/**/base-*.sql and the medias-*.tar.gz of the same day.
# Steps (see the course subject, part 7):
#   docker compose up -d
#   docker compose run --rm cli wp db import /sauvegardes/base-AAAA-MM-JJ.sql
#   docker compose run --rm cli wp search-replace '<old url>' '<WP_URL>' --all-tables
#   docker compose run --rm cli wp plugin install woocommerce --activate
# The URL is ALWAYS changed with wp search-replace, never by editing the SQL file:
# WordPress stores serialized data that breaks if its length is changed by hand.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/_lib.sh"
load_env

yes=no
if [ "${1:-}" = "--yes" ]; then yes=yes; shift; fi

base=${1:-$(find sauvegardes -name 'base-*.sql' -type f -printf '%f\t%p\n' | sort | tail -1 | cut -f2)}
[ -n "$base" ] && [ -f "$base" ] || die "no backup found (expected sauvegardes/**/base-*.sql)"
medias=${2:-$(dirname "$base")/medias-$(basename "$base" .sql | sed 's/^base-//').tar.gz}
case "$base" in sauvegardes/*) ;; *) die "the backup must be inside sauvegardes/ (mounted in the container)";; esac

echo "Database to import : $base"
echo "Media to extract   : $( [ -f "$medias" ] && echo "$medias" || echo 'none found' )"
echo "Target URL         : $WP_URL"
if [ "$yes" != yes ]; then
  read -r -p "This REPLACES the current shop database. Continue? [y/N] " answer
  [ "$answer" = y ] || [ "$answer" = Y ] || die "aborted"
fi

start_stack

log "Import database"
wp db import "/$base"

old_url=$(wp option get siteurl | tr -d '\r')
if [ "$old_url" != "$WP_URL" ]; then
  log "Change address: $old_url -> $WP_URL"
  wp search-replace "$old_url" "$WP_URL" --all-tables --skip-columns=guid
fi

log "Reinstall third-party plugins (not versioned)"
wp plugin install woocommerce create-block-theme --activate
wp theme activate vilaine-cycles-classique
wp language core install fr_FR --activate >/dev/null 2>&1 || true
wp language plugin install woocommerce fr_FR >/dev/null 2>&1 || true

if [ -f "$medias" ]; then
  log "Extract media"
  docker compose run --rm -T --entrypoint "" cli sh -c "tar -xzf '/$medias' -C /var/www/html/wp-content"
fi

wp rewrite flush --hard >/dev/null
wp cache flush >/dev/null
log "Restored: $WP_URL"
