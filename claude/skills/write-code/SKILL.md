---
name: write-code
description: The rules for code in my projects, split by file — how to write it, how a file and its comments are shaped, and what keeps a codebase maintainable (boundaries, shortcuts and their payback, precedents). Load before the first edit of a code file in a session, and before writing a spec for code, refactoring or reviewing it. Not for docs (write-doc) or prose.
---

# Write code

Reviewing and refactoring are writing code too: the same rules say what good looks like.
Each file holds rules with their reasons. Read the ones the work in front of you needs.

| File | Read it before |
| :-- | :-- |
| `principles.md` | writing or changing any logic, or designing a tool |
| `shape.md` | creating a file, moving code inside one, or writing a comment |
| `maintain.md` | a spec, a new module or layer, a second implementation of anything, a refactor, a review |

A rule is added to the file whose "before" matches when it would be read; a new file gets a row here.
