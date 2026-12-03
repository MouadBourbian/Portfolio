#!/usr/bin/env bash

set -euo pipefail

prepare_browser() {
  local playwright=./node_modules/.bin/playwright
  if ! "$playwright" install-deps --dry-run chromium; then
    echo 'Installing missing Chromium system dependencies...'
    "$playwright" install-deps chromium || return $?
  fi
  "$playwright" install --only-shell chromium
}

log_dir=$(mktemp -d "${RUNNER_TEMP:-/tmp}/portfolio-checks.XXXXXX")
trap 'rm -rf "$log_dir"' EXIT
echo 'Running ESLint, Astro diagnostics and Chromium preparation...'
npm run lint > "$log_dir/lint.log" 2>&1 &
lint_pid=$!
npm run check > "$log_dir/astro.log" 2>&1 &
astro_pid=$!
prepare_browser > "$log_dir/browser.log" 2>&1 &
browser_pid=$!

status=0
report() {
  local label=$1 pid=$2 logfile=$3 result=0
  wait "$pid" || result=$?
  printf '::group::%s\n' "$label"
  cat "$logfile"
  echo '::endgroup::'
  if (( result != 0 )); then
    printf '::error::%s failed (exit code %s). See the task log above.\n' "$label" "$result" >&2
    status=1
  fi
}
report 'ESLint' "$lint_pid" "$log_dir/lint.log"
report 'Astro diagnostics' "$astro_pid" "$log_dir/astro.log"
report 'Chromium preparation' "$browser_pid" "$log_dir/browser.log"
exit "$status"
