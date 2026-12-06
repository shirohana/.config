# Working in this repo

What to know before the first edit here. What each folder is and where it is linked is README.md.

- **The files under `claude/` are live.** `~/.claude/CLAUDE.md`, `settings.json` and each skill are symlinks into this repo, so a saved edit changes every Claude session on this machine at once, before any commit.
- **A rule changes only on my word, and by the `write-rule` skill.** Load it before proposing, adding, moving or rewording a rule in `claude/CLAUDE.md`, `claude/CLAUDE.work.md` or a skill; it says where a rule lives and how it is worded.
- **`claude/CLAUDE.work.md` is loaded on the work laptop only.** A rule lives there only while it is wrong for home.
- **Commit only the files you changed.** `claude/settings.json` and `config/nvim/lazy-lock.json` change by themselves and are often dirty; they are mine to commit.
- **A commit is one line: the area, then what changed.** `CLAUDE.md: …`, `write-code: …`, `zsh: …`.
