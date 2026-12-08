#!/usr/bin/env bash
# Rebuild the shop from the repository and a backup, on any machine with Docker.
# Usage: scripts/restauration.sh [--yes] [base.sql] [medias.tar.gz]
#   Defaults: the most recent sauvegardes/**/base-*.sql and the medias-*.tar.gz of the same day.
#   Example: scripts/restauration.sh --yes sauvegardes/demo/base-2026-12-08.sql
# Steps (see the course subject, part 7):
#   docker compose up -d
#   docker compose run --rm cli wp db import /sauvegardes/base-AAAA-MM-JJ.sql
#   docker compose run --rm cli wp search-replace '<old url>' '<WP_URL>' --all-tables
#   docker compose run --rm cli wp plugin install woocommerce --activate
# The URL is ALWAYS changed with wp search-replace, never by editing the SQL file:
# WordPress stores serialized data that breaks if its length is changed by hand.
# Rehearsal on a separate stack (keeps your working database untouched):
#   COMPOSE_PROJECT_NAME=vilaine-restore scripts/restauration.sh --yes <base.sql>
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/_lib.sh"
load_env
yes=no
if [ "${1:-}" = "--yes" ]; then yes=yes; shift; fi
base=${1:-$(find sauvegardes -name 'base-*.sql' -type f -printf '%f\t%p\n' | sort | tail -1 | cut -f2)}
[ -n "$base" ] && [ -f "$base" ] || die "no backup found (expected sauvegardes/**/base-*.sql)"
medias=${2:-$(dirname "$base")/medias-$(basename "$base" .sql | sed 's/^base-//').tar.gz}
case "$base" in sauvegardes/*) ;; *) die "the backup must be inside sauvegardes/ (mounted in the container)";; esac
# stderr hidden (it may echo interpolated .env values); a failure is reported, never silent.
project=$(docker compose config 2>/dev/null | sed -n 's/^name: //p') \
  || die "'docker compose config' failed: check docker-compose.yml and .env (run it by hand to see the error)"
echo "Compose project    : ${project:-?}"
echo "Database to import : $base"
echo "Media to extract   : $( [ -f "$medias" ] && echo "$medias" || echo 'none found' )"
echo "Target URL         : $WP_URL"
if [ "$yes" != yes ]; then
  read -r -p "This REPLACES the database of project '${project:-?}'. Continue? [y/N] " answer
  [ "$answer" = y ] || [ "$answer" = Y ] || die "aborted"
fi
# WooCommerce + Stripe need more than PHP's default 128M in WP-CLI (mu-plugin vilaine-memory.php does it too).
MEM=(--exec='ini_set("memory_limit", "512M");')
start_stack
log "Import database"
wp db import "/$base"
old_url=$(wp option get siteurl "${MEM[@]}" 2>/dev/null | tr -d '\r') \
  || die "cannot read siteurl after import: is $base a WordPress dump? (see: docker compose run --rm cli wp option get siteurl)"
[ -n "$old_url" ] || die "siteurl is empty after import: $base is not a complete WordPress backup"
if [ "$old_url" != "$WP_URL" ]; then
  log "Change address: $old_url -> $WP_URL"
  wp search-replace "$old_url" "$WP_URL" --all-tables --skip-columns=guid "${MEM[@]}"
fi
log "Reinstall third-party plugins (not versioned)"
wp plugin install woocommerce create-block-theme --activate "${MEM[@]}"
# Stripe last: it needs WooCommerce active. Its keys are not in the demo backup (see below).
wp plugin install woocommerce-gateway-stripe --activate "${MEM[@]}"
log "Theme: block child theme vilaine-cycles (parent Twenty Twenty-Five)"
wp theme is-installed twentytwentyfive || wp theme install twentytwentyfive
wp theme activate vilaine-cycles
wp language core install fr_FR --activate >/dev/null 2>&1 || true
wp language plugin install woocommerce woocommerce-gateway-stripe fr_FR >/dev/null 2>&1 || true
if [ -f "$medias" ]; then
  log "Extract media"
  docker compose run --rm -T --entrypoint "" cli sh -c "tar -xzf '/$medias' -C /var/www/html/wp-content"
fi
log "Administrator password: set from WP_ADMIN_PASSWORD (.env), never shown"
# The password travels as an environment variable read by getenv(): never on a command line or in a log.
docker compose run --rm -T -e WP_ADMIN_USER -e WP_ADMIN_PASSWORD cli wp eval '
  $pass = (string) getenv("WP_ADMIN_PASSWORD");
  if ($pass === "") { WP_CLI::error("WP_ADMIN_PASSWORD is empty in .env"); }
  $user = get_user_by("login", (string) getenv("WP_ADMIN_USER"));
  if (!$user) {
    $admins = get_users(["role" => "administrator", "number" => 1, "orderby" => "ID"]);
    $user = $admins ? $admins[0] : null;
  }
  if (!$user) { WP_CLI::error("no administrator account in the restored database"); }
  wp_set_password($pass, $user->ID);
  WP_CLI::success("password updated for administrator \"" . $user->user_login . "\"");
' "${MEM[@]}"
wp rewrite flush --hard >/dev/null
wp cache flush >/dev/null
log "Restored: $WP_URL"
if [ -n "${STRIPE_TEST_SECRET_KEY:-}" ]; then
  echo "Stripe is installed without keys: run scripts/setup-vente.sh to put your test keys back from .env."
else
  echo "Stripe is installed without keys: add STRIPE_TEST_* to .env, then run scripts/setup-vente.sh."
fi
