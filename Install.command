#!/bin/zsh
# One-time setup. Double-click (or run ./Install.command).
cd "${0:A:h}" || exit 1
export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"
echo "== Installing dependencies =="
command -v brew >/dev/null || { echo "Homebrew is required: https://brew.sh"; read -r "?Press return to close."; exit 1; }
command -v fswatch >/dev/null || brew install fswatch
[ -d /Applications/CotEditor.app ] || brew install --cask coteditor
command -v claude >/dev/null || { echo "Claude Code CLI not found. Install it, then run 'claude' once to log in."; }
# CotEditor: silently reload files changed by another app (live feed)
defaults write com.coteditor.CotEditor documentConflictOption -int 2
chmod +x leiss-watch.sh Start.command Stop.command
touch "LEISS NOTES 1.txt" "LEISS NOTES 2.txt"
echo "== Done. Double-click Start.command to begin. =="
read -r "?Press return to close."
