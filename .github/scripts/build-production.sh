#!/usr/bin/env bash

set -euo pipefail

if [[ "$CONTENT_REPO" == 'true' ]]; then
  base_dir='../production-content'
  CONTENT_DIR="${CONTENT_DIR:-content}"
  PUBLIC_DIR="${PUBLIC_DIR:-public}"
else
  base_dir='.'
fi

for setting in CONTENT_DIR PUBLIC_DIR; do
  directory="${!setting}"
  if [[ -z "$directory" ]]; then
    unset "$setting"
    continue
  fi
  case "/$directory/" in
    *//* | */./* | */../* | *$'\r'* | *$'\n'* | *[\*\?\[\\]* | *[[:space:]]/)
      printf '::error::%s must be a relative directory path without traversal or glob characters.\n' \
        "$setting" >&2
      exit 1
      ;;
  esac
  target="$base_dir/$directory"
  if [[ ! -d "$target" ]]; then
    printf '::error::%s directory does not exist: %s. Check the configured path.\n' \
      "$setting" "$target" >&2
    exit 1
  fi
  export "$setting=$target"
done

rm -rf .vercel/output
npm run build
if [[ ! -s .vercel/output/config.json ]]; then
  echo '::error::Missing or empty .vercel/output/config.json. Check the Astro Vercel adapter configuration.' >&2
  exit 1
fi
