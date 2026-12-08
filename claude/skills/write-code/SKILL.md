---
name: write-code
description: The rules for code in my projects — how to write it, how a file and its comments are shaped, and what keeps a codebase maintainable (boundaries, shortcuts and their payback, precedents). Load before the first edit of a code file in a session, and before writing a spec for code, refactoring or reviewing it. Not for docs (write-doc) or prose.
---

# Write code

Reviewing and refactoring are writing code too: the same rules say what good looks like.
A section moves to its own file, with a line here saying when to read it, once it is too long to read whole.

## Principles

How logic and tools are written.

**MAKE IT WORK FIRST** – Prove it works, then protect it. No theoretical defenses. Reason: a guard written before the code has run defends against a failure nobody has seen, and buries the line that does the work. The exception is a security boundary, defended from the first version: authentication and authorization, input that reaches a shell, a query or a page, keys and cryptography, and anything read from outside the system.

**ZERO DUPLICATION** – Same logic twice = extract once. Grep before writing. Reason: a fix made in one copy leaves the other broken, and nobody remembers the other exists.

**SINGLE SOURCE OF TRUTH** – One canonical source. Compute, don't cache. Reason: two copies of one state drift apart, and the stale one is read as true. This is a code rule: a doc may repeat a fact where it is read (see `write-doc`).

**A TOOL IS A BUTTON** – A tool built for an agent or a person does one thing per press, and its result never turns on a condition the caller cannot see; count the exceptions in a spec before building, and when one helps, the caller writes it as a parameter. Reason: a reminder tool that ran two minutes early on one platform "so the message lands on the minute" cost a second unit to delete; whoever wants early sets the earlier time.

## Shape

How a file and its comments are laid out.

**NAME THE BLOCK** – A block that needs a comment to say what it does is a function waiting for a name. Extract it; the name replaces the comment.

**THE FIRST SCREEN SAYS WHAT THE FILE IS** – The top of a file, what an editor shows without scrolling, carries what the file holds, what it can throw and what it exports, and it does so by the order of the code: a cheap constant or state cell sits above the functions that read it, the public functions above their helpers. A header comment that lists the exports is a second copy to keep in step and does not count. A file longer than a reader can hold whole, about two hundred lines, is a candidate to split. A strategy for code people maintain, not a hard rule. Reason: "public first" alone filed a module's state and error below its getters; asking what deserves the first screen decides the order where a table of kinds cannot.

**A COMMENT IS FOR THE NEXT EDIT, NOT THE LAST ONE** – A comment is a warning to the next editor: keep it only if deleting it could let a bug back in. The story of the last edit — what was wrong, why it changed — belongs in the commit, the spec, or a test, never the file.

## Maintain

What keeps a codebase workable after the unit that wrote it.

**THE SECOND ONE IS BUILT AGAINST AN INTERFACE** – Bad coupling costs more than duplication: a duplicate is fixed where it is found, while a module that imports another's internals changes whenever the other does, and every later unit builds on the tangle. In a project past its proof of concept, a second platform, provider or store is the moment the boundary is written: name the interface the first one already implies, build the second against it, and let neither import the other. The boundary is then kept by a check, a list of allowed cross-imports that may only shrink. Reason: a second chat platform built "beside the first, to be extracted later" ended with each importing the other, and nothing turned red while it happened.

**A SHORTCUT IS MARKED AND BOOKED** – Shipped a shape you know is wrong? `FIXME` it in the source, naming the right shape and why you didn't build it, and write in the task list which unit pays it back and what triggers that unit. Reason: unmarked, the next reader inherits a workaround as the design; marked but not booked, a "move it once the second use shows what is shared" stayed a comment for many units, because no unit's scope was the move.

**A MERGED PRECEDENT OUTRANKS A DOCUMENTED EXAMPLE** – Writing a rule down is not enough: either delete its counter-examples from the code or make the rule mechanical (lint, type, `satisfies`), because the next author copies the nearest merged code, never the doc. Reason: one merged counter-example of a documented idiom seeded a whole feature's worth of copies a year later; the doc lost every time until a lint rule replaced it.

**BORROWED IS NOT VERIFIED** – A type, example or doc section lifted from the nearest existing code is re-read for whether its name says what it holds and whether it belongs where it lands; the nearest thing is the laziest thing. Reason: a type lifted from one feature became the example in a shared kit, where its name still described the feature it came from and nobody could tell what it held.

**A PORT NAMES ITS OVERRIDES** – A unit that ports code lists, in its own task-file section, every place the port must differ from the reference. Reason: a ruling that lived in the design doc's analysis section, three sections away from the unit's spec, was ported as the reference had it; the agent read its section and the reference, as briefed, and both agreed.

**A PORT RE-CHECKS THE REFERENCE SINCE ITS PIN** – Before the MR goes up, diff the reference repo from the pinned commit to its tip and read every fix in the ported area. Reason: an auth module was ported from a pinned reference while the reference fixed a token-on-refresh bug in that same module; the copy did not carry the fix, and nothing in the run made the agent look.

**AN IMPORT REMOVED IS A LOAD ORDER CHANGED** *(pending rule)* – After a change that adds or removes an import between modules, load every entry point the project has, each in a process of its own, not only the one the tests start from. Reason: a refactor removed one import as planned and a command-line entry stopped loading; that import had kept an old cycle in a safe order, and the gate, which loaded one entry of seven, the review and the lead's checks all passed it.
