# hacks — two-file Claude Q&A system (macOS)

Type a question in one text file, save, and Claude's answer shows up in a
second text file that updates live.

| File | Role |
|---|---|
| `LEISS NOTES 1.txt` | **Input.** Type questions here. End each with `done` and save (Cmd+S). |
| `LEISS NOTES 2.txt` | **Output / live feed.** Each answer is appended with a double `=====` border. |
| `LEISS_STYLE.txt` | Style guide sent with every question (format + course conventions + a verify step). Edit anytime; applies to the next question. |
| `leiss-watch.sh` | The watcher (fswatch → `claude -p`). |
| `Install.command` / `Start.command` / `Stop.command` | Double-click helpers. |

## Requirements
- macOS with [Homebrew](https://brew.sh)
- [Claude Code](https://claude.com/claude-code) CLI, logged in (`claude` works in Terminal)
- `fswatch` and CotEditor (installed by `Install.command`)

## Setup (once)
```bash
git clone https://github.com/IRVIIINS/hacks.git
cd hacks
./Install.command        # or double-click it in Finder
```
If macOS blocks a `.command` file: right-click → Open.

## Use
1. Double-click **`Start.command`** (keep its Terminal window open).
   It opens `LEISS NOTES 1.txt` in TextEdit and `LEISS NOTES 2.txt` in CotEditor.
2. In NOTES 1, type a question and end it with `done`:
   ```
   How many multiplications are sufficient to compute a^2309? done
   ```
   Multi-line questions are fine — put `done` at the very end.
3. Save. The answer appears in NOTES 2 in ~30–60 s.
4. Stop with **`Stop.command`** or by closing the Start window.

## Notes
- Only questions added after the watcher starts are answered; repeats are answered again.
- Don't type in NOTES 2 — CotEditor reloads it live only while it has no unsaved edits.
- TextEdit does **not** live-reload files changed by scripts; that's why NOTES 2 uses CotEditor.
- `leiss.log` keeps a backup of every answer.
