#!/usr/bin/env bash
# Builds the published site into dist/: every public *.html page, its Markdown
# version and llms.txt. Only dist/ is deployed, so nothing else in the
# repository is served. The build happens in a fresh staging directory, so a
# deleted or renamed page never lingers in dist/.
set -euo pipefail
cd "$(dirname "$0")/.."
stage="$PWD/.build.$$"
mkdir "$stage"
trap 'if [ -d "$stage" ]; then rm -r -- "$stage"; fi' EXIT
# Public pages are all *.html outside dist/, node_modules/ and dot-directories.
while IFS= read -r -d '' page; do
  mkdir -p "$stage/$(dirname "$page")"
  cp "$page" "$stage/$page"
done < <(find . \( -path ./dist -o -name node_modules -o -name '.?*' \) -prune \
  -o -type f -name '*.html' -print0)
python3 scripts/llms_md.py build "$stage" --base-url https://terraphim.rs \
  --title "Terraphim AI for Rust" \
  --summary "Privacy-first knowledge graph search engine built in Rust."
python3 scripts/llms_md.py check "$stage" --base-url https://terraphim.rs
if [ -d dist ]; then rm -r -- dist; fi
mv -- "$stage" dist
