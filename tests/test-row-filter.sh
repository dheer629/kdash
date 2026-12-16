#!/usr/bin/env bash
# Regression for the row filter of the dashboard search box (/): only the matching
# rows of every table stay, a matching row keeps the rows it belongs to and the rows
# that belong to it, lines that are not rows (titles, legends, frames) stay, and
# case is ignored. Runs the shipped awk programs and rowf_index on fixture bodies.
# shellcheck disable=SC2034  # the DS_*, COLOR and BARCHR globals are read by the sourced rowf_index
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
count=0
fail() { printf 'FAIL: %s\n' "$*" >&2; exit 1; }
pass() { count=$((count + 1)); printf 'PASS: %s\n' "$*"; }

source "$ROOT/src/inspector.sh"
tmp="$(mktemp -d "${TMPDIR:-/tmp}/kdash-rowf-test.XXXXXXXX")"
trap 'rm -rf -- "$tmp"' EXIT
# The two awk programs and the function, sliced out of the built CLI.
awk '/^STICKY_AWK=\047/ { on = 1 } on { print } on && /\047$/ && !/^STICKY_AWK=\047$/ { exit }' "$ROOT/kdash" > "$tmp/lib.sh"
awk '/^ROWF_AWK=\047/ { on = 1 } on { print } on && /\047$/ && !/^ROWF_AWK=\047$/ { exit }' "$ROOT/kdash" >> "$tmp/lib.sh"
awk '/^rowf_index\(\) \{/,/^\}$/' "$ROOT/kdash" >> "$tmp/lib.sh"
grep -q '^rowf_index() {' "$tmp/lib.sh" || fail 'rowf_index is missing from the CLI'
source "$tmp/lib.sh"
BODYF="$tmp/body"; STICKYF="$tmp/sticky"; COLOR=0; BARCHR=unicode
H=$'\034'; S=$'\035'; K=$'\036'
{
  printf '%s► PODS\n' "$S"
  printf '%s  WORKLOAD / POD / CONTAINER   STATE\n' "$H"
  printf '► Deployment App-Server\n'
  printf '  app-server-1                 Running\n'
  printf '      cpu 12m  mem 80Mi  node worker-a\n'
  printf '    └─ app\n'
  printf '  app-server-2                 Running\n'
  printf '    └─ app\n'
  printf '► StatefulSet db\n'
  printf '  db-0                         CrashLoopBackOff\n'
  printf '    └─ postgres\n'
  printf '%s  N1   worker-a   pool default\n' "$K"
  printf '~{S}SERVICES  2 services\n'
  printf '┌──────────┬───────┐\n'
  printf '~{H}│ NAME     │ STATE │\n'
  printf '├──────────┼───────┤\n'
  printf '│ web      │ ok    │\n'
  printf '│ orphan   │ bad   │\n'
  printf '└──────────┴───────┘\n'
} > "$tmp/marked"
run() { # pattern -> $tmp/out (the body the screen shows)
  cp "$tmp/marked" "$BODYF.marked"; DS_ON=1; DS_MODE=rows; DS_PAT="$1"; rowf_index; cp "$BODYF" "$tmp/out"
}
has() { grep -Fq -- "$1" "$tmp/out"; }

run 'app-server-1'
has '► Deployment App-Server' && has 'app-server-1' && has 'node worker-a' && [ "$(grep -c '└─ app' "$tmp/out")" = 1 ] \
    || fail 'a matching pod lost its workload line, detail line or container'
! has 'app-server-2' && ! has 'db-0' && ! has 'postgres' || fail 'rows that do not match are still shown'
pass 'a matching pod keeps its workload, detail line and container; other rows are hidden'
[ "$DS_RM" = 1 ] && [ "$DS_RH" = 7 ] || fail "counts: $DS_RM matching, $DS_RH hidden (want 1, 7)"
pass 'the box counts 1 matching row and 7 hidden rows'
has 'WORKLOAD / POD / CONTAINER' && has '► PODS' && has 'N1   worker-a' && has '┌──' && has '└──' \
    || fail 'titles, header, legend or frames were removed'
! grep -q $'[\034\035\036]' "$tmp/out" && ! has '~{' || fail 'marks leaked into the screen body'
[ -s "$STICKYF" ] || fail 'the header index was not written'
pass 'titles, column headers, legend lines and frames stay; marks are removed; headers indexed'
has 'no row of this table matches /app-server-1' || fail 'the services table does not say that nothing matches'
pass 'a table with no match says so'

run 'APP-SERVER-1'; has 'app-server-1' && ! has 'app-server-2' || fail 'an upper-case pattern does not match'
run 'App-Server'; has 'app-server-1' && has 'app-server-2' && ! has 'db-0' || fail 'a matching workload does not keep its pods'
pass 'case is ignored, and a matching workload keeps all of its pods'

run 'ORPHAN'; has '│ orphan' && ! has '│ web' && has '├──' && has '└──' || fail 'the boxed table is not filtered or lost its frame'
pass 'boxed tables keep the matching row and their frame'

run 'a['; has 'app-server-2' && has 'db-0' && [ "$DS_BAD" = 1 ] || fail 'an incomplete pattern hid rows'
pass 'an incomplete pattern filters nothing'

cp "$tmp/marked" "$BODYF.marked"; DS_ON=0; DS_MODE=rows; DS_PAT=''; rowf_index
grep -Fq 'db-0' "$BODYF" && grep -Fq 'app-server-2' "$BODYF" || fail 'with the search off a row is missing'
pass 'with the search off every row is shown'

printf 'PASS: %s row-filter checks\n' "$count"
