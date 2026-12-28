# Agent notes: terraphim.rs

- Every published page must have a Markdown version that is linked from `llms.txt`. CI runs `bash scripts/build.sh` on pull requests and pushes and fails otherwise.
- Only `dist/` is deployed. `scripts/build.sh` rebuilds it from scratch and picks up every `*.html` in the repository (outside `dist/`, `node_modules/` and dot-directories), so anything that must not be published must not be an `.html` file here.
