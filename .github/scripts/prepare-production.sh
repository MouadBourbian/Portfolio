#!/usr/bin/env bash

set -euo pipefail

install_vercel() {
  if [[ "$VERCEL_CACHE_HIT" == true && -s .github/tools/vercel/node_modules/.package-lock.json && -x .github/tools/vercel/node_modules/.bin/vercel ]]; then
    echo 'Using cached Vercel CLI dependencies.'
  else
    npm ci --prefix .github/tools/vercel --include=dev --prefer-offline --no-fund --ignore-scripts --cache "$RUNNER_TEMP/portfolio-vercel-npm"
  fi
}

log_dir=$(mktemp -d "$RUNNER_TEMP/portfolio-production.XXXXXX")
trap 'rm -rf "$log_dir"' EXIT
echo 'Preparing Vercel CLI...'
install_vercel > "$log_dir/vercel.log" 2>&1 &
vercel_pid=$!
if [[ "$BUILD_CACHE_USABLE" != 'true' ]]; then
  echo 'Building application...'
  bash .github/scripts/build-production.sh > "$log_dir/build.log" 2>&1 &
  build_pid=$!
else
  echo 'Using cached production build.'
  build_pid=''
fi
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
report 'Vercel CLI preparation' "$vercel_pid" "$log_dir/vercel.log"
if [[ -n "$build_pid" ]]; then
  report 'Astro production build' "$build_pid" "$log_dir/build.log"
fi
exit "$status"
