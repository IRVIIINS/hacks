#!/bin/zsh
pkill -f "leiss-watch.sh"; pkill -f "fswatch -o -l 1 LEISS NOTES 1.txt"
echo "Watcher stopped."
