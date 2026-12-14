#!/bin/bash
set -euo pipefail

usage() {
  echo "usage: add-note.sh CONTAINER [--repo] < notes   (first line of each note is the one-liner; '---' separates notes)" >&2
  exit 2
}

[ $# -ge 1 ] || usage
container=$(printf '%s' "$1" | tr '[:lower:]' '[:upper:]')
[[ "$container" =~ ^[A-Z0-9_-]+$ ]] || { echo "container must be letters, digits, - or _" >&2; exit 2; }

case "${2:-}" in
  --repo)
    # A linked worktree is deleted with its branch, so repo notes go to the main checkout.
    root=$(git worktree list --porcelain 2>/dev/null | sed -n '1s/^worktree //p') || true
    [ -n "$root" ] || { echo "not inside a git repo; drop 'repo' to use the global notes" >&2; exit 1; }
    dir="$root/notes"
    ;;
  "") dir="${NTS_DIR:-$HOME/notes}" ;;
  *) usage ;;
esac

file="$dir/$container.md"
rows=$(mktemp)
trap 'rm -f "$rows"' EXIT

sed 's/|/\\|/g' | awk -v date="$(date +%F)" '
  function flush() {
    if (note != "") { printf "| %s | %s | %s |\n", date, note, details; count++ }
    note = ""; details = ""
  }
  /^---[[:space:]]*$/ { flush(); next }
  {
    sub(/^[[:space:]]+/, ""); sub(/[[:space:]]+$/, "")
    if ($0 == "") next
    if (note == "") note = $0
    else details = details (details == "" ? "" : "<br>") $0
  }
  END { flush(); if (!count) exit 1 }
' > "$rows" || { echo "no note text on stdin" >&2; exit 1; }

mkdir -p "$dir"
if [ ! -s "$file" ]; then
  printf '# %s\n\n| Date | Note | Details |\n| --- | --- | --- |\n' "$container" > "$file"
elif [ -n "$(tail -c 1 "$file")" ]; then
  echo >> "$file"
fi
cat "$rows" >> "$file"

echo "$file"
cat "$rows"
