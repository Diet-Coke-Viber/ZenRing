#!/usr/bin/env bash
# Structural checks for the ZenRing repo. Run: bash scripts/verify.sh
set -euo pipefail
cd "$(dirname "$0")/.."

fail=0

note() { echo "ok:   $*"; }
bad()  { echo "FAIL: $*"; fail=1; }

# Core files
[ -f VERSION ]         || bad "VERSION missing"
[ -f core/arena.md ]   || bad "core/arena.md missing"
[ -f core/arena-lite.md ] || bad "core/arena-lite.md missing"
[ -f LICENSE ]         || bad "LICENSE missing"
[ -f README.md ]       || bad "README.md missing"

# Every adapter must mention the mode and point at a protocol file
for dir in adapters/*/; do
  [ -d "$dir" ] || continue
  name="$(basename "$dir")"
  found=0
  while IFS= read -r f; do
    found=1
    if ! grep -qiE 'zenring|arena' "$f"; then bad "$f: does not mention ZenRing/Arena"; fi
    if ! grep -qE 'arena\.md|arena-lite\.md' "$f"; then bad "$f: does not point to the protocol"; fi
  done < <(find "$dir" -type f)
  [ "$found" -eq 1 ] || bad "adapters/$name: empty adapter"
done

# Commands and skills must point at the protocol too
for f in commands/*/*.md skills/*/*/SKILL.md; do
  [ -f "$f" ] || continue
  if ! grep -qE 'arena\.md|arena-lite\.md' "$f"; then bad "$f: does not point to the protocol"; fi
done

# The installer must exist for both shells
[ -f install/zenring.ps1 ] || bad "install/zenring.ps1 missing"
[ -f install/zenring.sh ]  || bad "install/zenring.sh missing"

# Documentation references that exist in the repo
for doc in README.md docs/usage.md docs/install.md docs/capability-tiers.md docs/custom-commands.md docs/lenses-and-rubrics.md; do
  [ -f "$doc" ] || bad "$doc missing"
done

if [ "$fail" -eq 0 ]; then note "all checks passed"; fi
exit "$fail"
