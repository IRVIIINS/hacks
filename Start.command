#!/bin/zsh
# Starts the watcher and opens both files. Keep this window open while using it.
cd "${0:A:h}" || exit 1
pkill -f "fswatch -o -l 1 LEISS NOTES 1.txt" 2>/dev/null
touch "LEISS NOTES 1.txt" "LEISS NOTES 2.txt"
open -a TextEdit "LEISS NOTES 1.txt"
if [ -d /Applications/CotEditor.app ]; then open -a CotEditor "LEISS NOTES 2.txt"; else open "LEISS NOTES 2.txt"; fi
echo "Watcher running. Type in LEISS NOTES 1.txt, end with 'done', save (Cmd+S)."
echo "Answers appear in LEISS NOTES 2.txt. Close this window or run Stop.command to stop."
exec ./leiss-watch.sh
