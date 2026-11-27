#!/usr/bin/env bash
# Copy skills out of submodules into tracked directories.
# `npx skills add` shallow-clones without submodules, so only tracked copies are discoverable.
#
# Usage: scripts/sync-submodule-skills.sh          # refresh tracked copies from checked-out submodules
#        scripts/sync-submodule-skills.sh --check  # fail if tracked copies differ (pre-commit guard)
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"

# submodule  skill-dir-inside-submodule  tracked-destination
SKILLS=(
  "google-colab-cli skills/colab-operator colab-operator"
)

check=false
[[ "${1:-}" == "--check" ]] && check=true
status=0

# Destination = upstream skill dir + upstream LICENSE (attribution must travel with the copy).
build() {
  local submodule=$1 src=$2 out=$3
  rm -rf "$out"
  mkdir -p "$out"
  cp -R "$submodule/$src/." "$out/"
  cp "$submodule/LICENSE" "$out/LICENSE"
}

for entry in "${SKILLS[@]}"; do
  read -r submodule src dest <<<"$entry"
  if [[ ! -f "$submodule/$src/SKILL.md" ]]; then
    echo "skip $dest: $submodule not checked out (git submodule update --init $submodule)" >&2
    continue
  fi
  if ! $check; then
    build "$submodule" "$src" "$dest"
    echo "synced $dest from $submodule/$src" >&2
    continue
  fi
  expected=$(mktemp -d)
  build "$submodule" "$src" "$expected/$dest"
  if ! diff -r -q "$expected/$dest" "$dest" >&2; then
    echo "out of date: $dest (run scripts/sync-submodule-skills.sh && git add $dest)" >&2
    status=1
  fi
  rm -rf "$expected"
done

exit "$status"
