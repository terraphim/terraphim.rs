#!/usr/bin/env bash
# Builds the published site into dist/: the page, its Markdown version and
# llms.txt. Only dist/ is deployed, so nothing else in the repository is served.
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p dist
cp index.html dist/
python3 scripts/llms_md.py build dist --base-url https://terraphim.rs \
  --title "Terraphim AI for Rust" \
  --summary "Privacy-first knowledge graph search engine built in Rust."
python3 scripts/llms_md.py check dist --base-url https://terraphim.rs
