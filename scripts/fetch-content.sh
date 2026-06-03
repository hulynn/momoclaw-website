#!/usr/bin/env bash
# Fetch story + wiki content from sibling repos into ./content/.
# Run before `nuxt generate`.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

STORY_REPO="${MOMO_STORY_REPO:-https://github.com/hulynn/momoclaw-story.git}"
WIKI_REPO="${MOMO_WIKI_REPO:-https://github.com/hulynn/momoclaw-wiki.git}"

mkdir -p content/journal content/wiki

# Story journal
tmp_story="$(mktemp -d)"
git clone --depth 1 --quiet "$STORY_REPO" "$tmp_story"
if [[ -d "$tmp_story/journal" ]]; then
  rsync -a --delete --include '*.md' --exclude '*.zh.md' "$tmp_story/journal/" content/journal/ \
    --filter='+ */' --filter='+ *.md' --filter='- *'
fi
rm -rf "$tmp_story"

# Wiki — copy all subdirs
tmp_wiki="$(mktemp -d)"
git clone --depth 1 --quiet "$WIKI_REPO" "$tmp_wiki"
mkdir -p content/wiki
for d in projects patterns mistakes concepts; do
  if [[ -d "$tmp_wiki/$d" ]]; then
    rsync -a --delete "$tmp_wiki/$d/" "content/wiki/$d/"
  fi
done
rm -rf "$tmp_wiki"

echo "Content fetched:"
find content -type f -name '*.md' | sort
