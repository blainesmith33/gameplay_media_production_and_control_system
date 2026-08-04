#!/usr/bin/env bash

set -u

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
REPO_ROOT="$(cd -- "${SCRIPT_DIR}/.." && pwd -P)"

PRODUCTION_DIRECTORIES=(
  "production/recordings"
  "production/narration"
  "production/projects"
  "production/proxies"
  "production/thumbnails"
  "production/exports"
  "production/archive"
)

printf 'Ensuring local production directories under %s\n' "$REPO_ROOT"

for relative_directory in "${PRODUCTION_DIRECTORIES[@]}"; do
  target_directory="${REPO_ROOT}/${relative_directory}"
  mkdir -p -- "$target_directory"
  printf '  %s\n' "$target_directory"
done
