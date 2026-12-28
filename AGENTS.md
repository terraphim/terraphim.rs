# Agent notes: terraphim.rs

- Every published page must have a Markdown version that is linked from `llms.txt`. CI runs `bash scripts/build.sh` on pull requests and pushes and fails otherwise.
- Only `dist/` is deployed. A new page must be copied into `dist/` by `scripts/build.sh`, never published without its Markdown.
