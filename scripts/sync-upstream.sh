#!/usr/bin/env bash
# Replaces the folders and scripts copied from cursor/plugins with the upstream version, and records the commit in
# UPSTREAM. Those paths are exact copies, so never edit them here.
#
#   scripts/sync-upstream.sh [ref]     copy from a branch or full commit SHA (default: main)
#   scripts/sync-upstream.sh --check   fail if a copied path differs from the commit in UPSTREAM
#
# After a sync, run `node scripts/generate-pstack-harness-trees.mjs` and commit everything together.
set -euo pipefail

URL=https://github.com/cursor/plugins
PATHS=(
  pstack
  cursor-team-kit
  schemas
  scripts/check-pstack-docs.mjs
  scripts/generate-pstack-harness-trees.mjs
  scripts/validate-plugins.mjs
)

cd "$(dirname "${BASH_SOURCE[0]}")/.."

if [ "${1:-}" = --check ]; then
  sha=$(cat UPSTREAM)
  git fetch --quiet --no-tags --depth=1 "$URL" "$sha"
  drift=$(git diff --name-only "$sha" -- "${PATHS[@]}"; git ls-files --others --exclude-standard -- "${PATHS[@]}")
  if [ -n "$drift" ]; then
    echo "These files are copied from $URL and must not be edited here:"
    echo "$drift"
    exit 1
  fi
  echo "Copied paths match $URL at $sha."
  exit 0
fi

git fetch --quiet --no-tags --depth=1 "$URL" "${1:-main}"
sha=$(git rev-parse FETCH_HEAD)

# Unpack first, so a path that upstream moved or removed fails before anything here is deleted.
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
git archive "$sha" -- "${PATHS[@]}" | tar -x -C "$tmp"
rm -rf "${PATHS[@]}"
cp -R "$tmp/." .

# Most upstream commits touch other plugins. Leave UPSTREAM alone then, so a sync with no changes has no diff.
if [ -f UPSTREAM ] && [ -z "$(git status --porcelain -- "${PATHS[@]}")" ]; then
  echo "Already up to date with $URL at $sha."
else
  echo "$sha" > UPSTREAM
  echo "Synced from $URL at $sha."
fi
