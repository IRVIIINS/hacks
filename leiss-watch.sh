#!/bin/zsh
# Two-file Claude Q&A system.
# Type questions in "LEISS NOTES 1.txt"; end each one with "done" (end of the
# line or on its own line) and save. Each NEW question is answered separately
# and appended to "LEISS NOTES 2.txt" with a double border between entries.
# Answers follow the style guide in LEISS_STYLE.txt (re-read every question).
export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"
cd "${0:A:h}" || exit 1          # run from the folder this script lives in
IN="LEISS NOTES 1.txt"
NOTES="LEISS NOTES 2.txt"
LOG="leiss.log"
touch "$IN" "$NOTES"

# Print each finished question (terminated by "done"), NUL-separated.
split_questions() {
  awk '
    function trim(s) { gsub(/^[ \t\r\n]+|[ \t\r\n]+$/, "", s); return s }
    {
      line = $0
      if (tolower(line) ~ /(^|[^a-z])done[ \t\r]*$/) {
        sub(/[Dd][Oo][Nn][Ee][ \t\r]*$/, "", line)
        buf = (buf == "" ? line : buf "\n" line)
        q = trim(buf)
        if (q != "") printf "%s%c", q, 0
        buf = ""
      } else {
        buf = (buf == "" ? line : buf "\n" line)
      }
    }' "$IN"
}

count_questions() { split_questions | tr -cd '\0' | wc -c | tr -d ' '; }

# Questions already in the file at startup count as answered.
# After that, every NEW question added to the file is answered (repeats too).
done_count=$(count_questions)

echo "[$(date '+%H:%M:%S')] watcher started" >> "$LOG"
fswatch -o -l 1 "$IN" | while read -r _; do
  qs=()
  while IFS= read -r -d $'\0' q; do qs+=("$q"); done < <(split_questions)

  total=${#qs[@]}
  (( total < done_count )) && { done_count=$total; continue; }   # questions deleted: resync
  new=( "${(@)qs[done_count+1,total]}" )
  done_count=$total

  for q in "${new[@]}"; do
    echo "[$(date '+%H:%M:%S')] asking Claude: ${q[1,60]}" >> "$LOG"
    style=$(cat LEISS_STYLE.txt 2>/dev/null)
    answer=$(printf '%s\n' "$q" | claude -p --append-system-prompt "$style" \
      "Answer the question given on stdin, following the answer style." 2>&1)

    entry=$(printf '\n==================================================\n==================================================\n[%s]\nQ: %s\n\nA:\n%s\n' \
      "$(date '+%Y-%m-%d %H:%M')" "$q" "$answer")
    print -r -- "$entry" >> "$NOTES"
    print -r -- "$entry" >> "$LOG"   # backup copy
  done
done
