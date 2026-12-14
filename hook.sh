#!/bin/sh
# Manuscript hook. Installed into a project as .manuscript/hook.sh.
#   hook.sh session   print the rules so the agent starts every session with them
#   hook.sh stop      at the end of a turn: block once if code changed and the manuscript didn't
#   hook.sh commit    git pre-commit: fail on untagged lines, warn if code is committed without the manuscript
#   hook.sh lint      check that every line carries a tag from the key

mode="${1:-lint}"
root=$(git rev-parse --show-toplevel 2>/dev/null) || root="${CLAUDE_PROJECT_DIR:-$PWD}"
cd "$root" || exit 0

if [ -f MANUSCRIPT.md ]; then front=MANUSCRIPT.md; files=MANUSCRIPT.md
elif [ -f MANUSCRIPT/MANUSCRIPT.md ]; then front=MANUSCRIPT/MANUSCRIPT.md; files=$(ls MANUSCRIPT/*.md)
else exit 0; fi

rules() { awk '/^## Rules[[:space:]]*$/{on=1} on' "$front"; }

lint() {
  tags=$(awk '/^## Who decided what/{on=1;next} /^## /{on=0} on && /^- [^:]+:/{sub(/^- /,"");sub(/:.*/,"");print}' "$front" | tr '\n' ' ')
  # shellcheck disable=SC2086
  awk -v tags="$tags" '
    BEGIN{n=split(tags,t," ");for(i=1;i<=n;i++)ok[t[i]]=1}
    FNR==1{skip=0}
    /^## Who decided what/{skip=1;next} /^## Rules/{skip=1;next} /^## /{skip=0}
    skip||!/^[[:space:]]*- /{next}
    { if(match($0,/\(([^()]+)\)[[:space:]]*$/)){tag=substr($0,RSTART+1,RLENGTH-1);sub(/\)[[:space:]]*$/,"",tag);if(!(tag in ok)){printf "%s:%d: tag (%s) is not in the key\n",FILENAME,FNR,tag;bad=1}}
      else{printf "%s:%d: no tag at the end of the line\n",FILENAME,FNR;bad=1} }
    END{exit bad}' $files
}

is_code() { grep -v -E '(^|/)MANUSCRIPT(\.md|/)|^\.manuscript/|^\.claude/|^\.codex/|^\.cursor/|\.md$'; }

case "$mode" in
session)
  echo "This project keeps a manuscript in $front. Follow these rules in every turn:"
  echo
  rules
  ;;
stop)
  cat >/dev/null 2>&1 &  # ignore the event JSON on stdin
  status=$(git status --porcelain 2>/dev/null) || exit 0
  changed=$(printf '%s\n' "$status" | cut -c4- | sed 's/.* -> //')
  code=$(printf '%s\n' "$changed" | is_code | grep -c .)
  ms=$(printf '%s\n' "$changed" | grep -c -E '(^|/)MANUSCRIPT(\.md|/)')
  problems=$(lint 2>&1); lintbad=$?
  [ "$code" -gt 0 ] && [ "$ms" -eq 0 ] && stale=1 || stale=0
  [ "$stale" -eq 0 ] && [ "$lintbad" -eq 0 ] && exit 0
  # Block only once for the same state, so "nothing changed for the user" can end the turn.
  state=$(printf '%s\n%s\n' "$status" "$problems" | cksum)
  memo="$(git rev-parse --git-dir)/manuscript-last-check"
  [ -f "$memo" ] && [ "$(cat "$memo")" = "$state" ] && exit 0
  printf '%s' "$state" > "$memo"
  {
    [ "$stale" -eq 1 ] && echo "Code changed in this turn and $front did not. Go back over this conversation. If what the product does changed, update the manuscript now: what the user asked for carries their tag, and what you chose carries yours. If nothing a user would notice changed, say so in one line and finish."
    [ "$lintbad" -ne 0 ] && { echo "These manuscript lines need a tag from the key:"; echo "$problems"; }
  } >&2
  exit 2
  ;;
commit)
  staged=$(git diff --cached --name-only)
  problems=$(lint 2>&1) || { echo "Manuscript: fix these lines before committing:" >&2; echo "$problems" >&2; exit 1; }
  if [ "$(printf '%s\n' "$staged" | is_code | grep -c .)" -gt 0 ] && ! printf '%s\n' "$staged" | grep -q -E '(^|/)MANUSCRIPT(\.md|/)'; then
    echo "Manuscript: this commit changes code and not $front. If the product's behavior changed, add the manuscript change to this commit." >&2
  fi
  exit 0
  ;;
lint) lint ;;
*) echo "usage: hook.sh session|stop|commit|lint" >&2; exit 64 ;;
esac
