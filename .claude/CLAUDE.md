# Working in this repo

What to know before the first edit here. What each folder is and where it is linked is README.md.

- **The files under `claude/` are live.** `~/.claude/CLAUDE.md`, `settings.json` and each skill are symlinks into this repo, so a saved edit changes every Claude session on this machine at once, before any commit.
- **A rule is added to `claude/CLAUDE.md` only on my word.** Propose the line; never add one silently. Code rules go in `claude/skills/write-code`, not in `CLAUDE.md`.
- **`claude/CLAUDE.work.md` is loaded on the work laptop only.** A rule lives there only while it is wrong for home.
- **Commit only the files you changed.** `claude/settings.json` and `config/nvim/lazy-lock.json` change by themselves and are often dirty; they are mine to commit.
- **A commit is one line: the area, then what changed.** `CLAUDE.md: …`, `write-code: …`, `zsh: …`.
