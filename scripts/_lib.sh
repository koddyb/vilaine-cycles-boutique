#!/usr/bin/env bash
# Shared helpers for the shop scripts. Sourced, never run directly.
# Every WP-CLI call goes through the "cli" service of docker-compose.yml.

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

log() { printf '\033[1;34m==>\033[0m %s\n' "$*"; }
die() { printf '\033[1;31mERROR:\033[0m %s\n' "$*" >&2; exit 1; }

load_env() {
  [ -f "$ROOT/.env" ] || die ".env is missing: run scripts/init-env.sh first"
  set -a
  # shellcheck disable=SC1091
  . "$ROOT/.env"
  set +a
}

# wp <args...>: WP-CLI as www-data, inside the stack.
wp() { docker compose run --rm -T cli wp "$@"; }

# wp_as_me <args...>: WP-CLI as the host user, to write into bind-mounted folders (sauvegardes/).
wp_as_me() { docker compose run --rm -T --user "$(id -u):$(id -g)" cli wp "$@"; }

# cli_as_me <command...>: any command in the cli container, as the host user.
cli_as_me() { docker compose run --rm -T --user "$(id -u):$(id -g)" --entrypoint "" cli "$@"; }

# Start the stack and wait until the wordpress container has written wp-config.php.
start_stack() {
  log "Starting the stack (db, wordpress, mailpit)"
  docker compose up -d --wait db wordpress mailpit
  local i
  for i in $(seq 1 60); do
    docker compose exec -T wordpress test -f /var/www/html/wp-config.php && return 0
    sleep 2
  done
  die "wordpress did not create wp-config.php in time (docker compose logs wordpress)"
}
