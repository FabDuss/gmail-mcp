#!/usr/bin/env bash
# Installs Archify for Cairn's visualizer, in .claude/skills/archify/ of this repository.
# The pilot runs it by hand from the repository, reviews what it adds, and commits it on main:
# Cairn's settings forbid every agent, the session included, to write under .claude/skills/.
# It fetches the pinned release, checks its commit, and copies its skill folder without the
# rendered HTML examples, which neither the skill nor its commands read.
set -euo pipefail

VERSION="v3.2.0"
COMMIT="208acba8d412335185b2056fedf54b3405df43fb"
SOURCE="https://github.com/tt-a1i/archify.git"

root="$(git rev-parse --show-toplevel 2>/dev/null)" || { echo "Run this from inside the repository." >&2; exit 1; }
target="$root/.claude/skills/archify"
command -v node >/dev/null 2>&1 || { echo "Archify needs Node 18 or later, and node is not on PATH." >&2; exit 1; }

scratch="$(mktemp -d)"
trap 'rm -rf "$scratch"' EXIT

git clone --quiet --depth 1 --branch "$VERSION" "$SOURCE" "$scratch/archify"
fetched="$(cd "$scratch/archify" && git rev-parse HEAD)"
if [ "$fetched" != "$COMMIT" ]; then
  echo "The tag $VERSION points to $fetched, not to $COMMIT. Nothing was installed." >&2
  exit 1
fi

rm -rf "$target"
mkdir -p "$target"
cp -R "$scratch/archify/archify/." "$target/"
find "$target/examples" -maxdepth 1 -name '*.html' -delete

node "$target/bin/archify.mjs" doctor
echo
echo "Archify $VERSION ($COMMIT) is in .claude/skills/archify/."
echo "Review it with git status, commit it on main, then start a new session."
