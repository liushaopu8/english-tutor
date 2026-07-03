#!/usr/bin/env bash
# SessionEnd hook: print today's new English words AND tech terms.
# Fires when Sir closes Claude Code (or leaves this workspace).

set -euo pipefail

WEEK=$(date +%G-W%V)
TODAY=$(date +%Y-%m-%d)
WEEK_FILE="$HOME/english-tutor/vocab/${WEEK}.md"
TECH_DIR="$HOME/english-tutor/tech-terms/categories"

# --- 1. Collect today's English words from vocab/<week>.md ---
english_words=""
if [ -f "$WEEK_FILE" ]; then
  english_words=$(awk -v today="$TODAY" '
    /^## / { word=$2; next }
    /^- learned:/ || /^- .*learned:/ {
      if ($0 ~ today) print word
    }
  ' "$WEEK_FILE" | sort -u)
fi

# --- 2. Collect today's tech terms from tech-terms/categories/*.md ---
tech_terms=""
if [ -d "$TECH_DIR" ]; then
  # Search all category files for terms added today
  tech_terms=$(awk -v today="$TODAY" '
    FNR==1 { fname=FILENAME; sub(".*/", "", fname); sub(".md$", "", fname) }
    /^## / { term=$2; cat=fname; next }
    /^- added:/ {
      if ($0 ~ today) print term " [" cat "]"
    }
  ' "$TECH_DIR"/*.md 2>/dev/null | sort -u)
fi

# --- 3. Print recap only if we have anything ---
english_count=0
tech_count=0
[ -n "$english_words" ] && english_count=$(echo "$english_words" | wc -l | tr -d ' ')
[ -n "$tech_terms" ] && tech_count=$(echo "$tech_terms" | wc -l | tr -d ' ')

if [ "$english_count" -eq 0 ] && [ "$tech_count" -eq 0 ]; then
  exit 0
fi

echo ""
echo "📚 Today ($TODAY) Sir 的学习记录:"

if [ "$english_count" -gt 0 ]; then
  echo ""
  echo "  📖 英语词 ($english_count):"
  echo "$english_words" | sed 's/^/     • /'
fi

if [ "$tech_count" -gt 0 ]; then
  echo ""
  echo "  🔧 技术术语 ($tech_count):"
  echo "$tech_terms" | sed 's/^/     • /'
fi

echo ""
echo "  → 英语词详情: $WEEK_FILE"
echo "  → 技术术语: ~/english-tutor/tech-terms/"
echo "  → 明天 /english 继续。Sir 晚安 ☕"
echo ""
