#!/usr/bin/env bash
# Cron-safe wrapper: prevent overlapping nightly shop backups.
# Usage: scripts/sauvegarde-planifiee.sh [destination folder inside sauvegardes/]
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
LOCK_FILE="${TMPDIR:-/tmp}/vilaine-cycles-backup.lock"

command -v flock >/dev/null 2>&1 || {
  echo "ERROR: flock is required (install util-linux)" >&2
  exit 1
}

if flock -n -E 75 "$LOCK_FILE" "$ROOT/scripts/sauvegarde.sh" "$@"; then
  exit 0
else
  result=$?
fi

if [ "$result" -eq 75 ]; then
  echo "Backup already running; this scheduled run was skipped."
  exit 0
fi

exit "$result"
