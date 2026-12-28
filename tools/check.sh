#!/usr/bin/env bash
# Checks that the brand brain is complete and decisions.md is well formed.
set -euo pipefail
fail=0
brain="AGENTS.md brand.md voice.md look.md audience.md facts.md constraints.md examples/README.md"

for f in $brain decisions.md skills/brand-check/SKILL.md; do
  [ -f "$f" ] || { echo "Missing: $f"; fail=1; }
done

# Every decision line: YYYY-MM-DD | Editor | what changed | why
bad=$(grep -E '^[0-9]{4}-' decisions.md | grep -vE '^[0-9]{4}-[0-9]{2}-[0-9]{2} \| [^|]+ \| [^|]+ \| [^|]+$' || true)
if [ -n "$bad" ]; then
  echo "decisions.md lines must read: YYYY-MM-DD | Editor | what changed | why"
  echo "$bad"
  fail=1
fi

# Once the brain has its first decision, no [bracketed] placeholders may be left.
# Markdown links [text](url) and checkboxes [ ] / [x] are fine.
if grep -qE '^[0-9]{4}-' decisions.md; then
  left=$(perl -ne 'print "$ARGV:$.: $_" if /\[(?![ xX]\])[^\]]+\](?!\()/; close ARGV if eof' $brain || true)
  if [ -n "$left" ]; then
    echo "Placeholders still to fill in:"
    echo "$left"
    fail=1
  fi
fi

[ "$fail" -eq 0 ] && echo "Brand brain check passed."
exit "$fail"
