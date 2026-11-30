#!/usr/bin/env bash
# Spins up a throwaway PostgreSQL cluster, applies all migrations, runs tests.
# Usage: db/tests/run.sh   (requires initdb/pg_ctl on PATH or PG_BIN set)
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
PG_BIN="${PG_BIN:-$(ls -d /usr/lib/postgresql/*/bin 2>/dev/null | sort -V | tail -1)}"
export PATH="$PG_BIN:$PATH"

WORK="$(mktemp -d)"
PORT="${PGTEST_PORT:-54329}"
RUN_AS=""
if [ "$(id -u)" = "0" ]; then
  # initdb refuses to run as root; use an unprivileged account.
  id -u postgres >/dev/null 2>&1 || useradd -r postgres
  chown -R postgres "$WORK"
  RUN_AS="runuser -u postgres --"
fi

cleanup() { $RUN_AS pg_ctl -D "$WORK/data" -m immediate stop >/dev/null 2>&1 || true; rm -rf "$WORK"; }
trap cleanup EXIT

$RUN_AS initdb -D "$WORK/data" -U postgres -A trust >/dev/null
$RUN_AS pg_ctl -D "$WORK/data" -o "-p $PORT -k $WORK -c listen_addresses=''" -l "$WORK/log" -w start >/dev/null

PSQL=(psql -h "$WORK" -p "$PORT" -U postgres -v ON_ERROR_STOP=1 -q)
"${PSQL[@]}" -c "CREATE DATABASE dealer_test" >/dev/null
for m in "$ROOT"/db/migrations/*.sql; do
  echo "apply $(basename "$m")"
  "${PSQL[@]}" -d dealer_test -f "$m" >/dev/null
done
for t in "$ROOT"/db/tests/*_test.sql; do
  echo "test  $(basename "$t")"
  "${PSQL[@]}" -d dealer_test -f "$t"
done
