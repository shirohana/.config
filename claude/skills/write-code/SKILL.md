---
name: write-code
description: The rules for code in my projects — how to write it, how a file and its comments are shaped, what keeps a codebase maintainable (boundaries, shortcuts and their payback, precedents), and how a check is written and trusted. Load before the first edit of a code file in a session, and before writing a spec for code, refactoring or reviewing it. Not for docs (write-doc) or prose.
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

**A SHORTCUT IS MARKED AND BOOKED** – A shortcut is code that works and leaves the codebase harder to change: behaviour a reader cannot see from the call, a module reaching into another's internals, a shared unit that learns one caller's case (a flag, an `if` for one feature), or a second copy of a rule. Judge it by the shape, never by how small, clean or tested the code is, and never by who approved the behaviour: a yes to what the user sees is not a yes to the mechanism. The test is whether the owner would build it this way when restructuring that module. `FIXME` it in the source, naming the right shape and why you didn't build it, and write in the task list which unit pays it back and what triggers that unit. Reason: unmarked, the next reader inherits a workaround as the design; a flag that let one request skip a shared error toast was tested, documented as a general option and recorded as the owner's decision, and the owner had to ask for the mark at review.

**A MERGED PRECEDENT OUTRANKS A DOCUMENTED EXAMPLE** – Writing a rule down is not enough: either delete its counter-examples from the code or make the rule mechanical (lint, type, `satisfies`), because the next author copies the nearest merged code, never the doc. Reason: one merged counter-example of a documented idiom seeded a whole feature's worth of copies a year later; the doc lost every time until a lint rule replaced it.

**BORROWED IS NOT VERIFIED** – A type, example or doc section lifted from the nearest existing code is re-read for whether its name says what it holds and whether it belongs where it lands; the nearest thing is the laziest thing. Reason: a type lifted from one feature became the example in a shared kit, where its name still described the feature it came from and nobody could tell what it held.

**A PORT NAMES ITS OVERRIDES** – A unit that ports code lists, in its own task-file section, every place the port must differ from the reference. Reason: a ruling that lived in the design doc's analysis section, three sections away from the unit's spec, was ported as the reference had it; the agent read its section and the reference, as briefed, and both agreed.

**A PORT RE-CHECKS THE REFERENCE SINCE ITS PIN** – Before the MR goes up, diff the reference repo from the pinned commit to its tip and read every fix in the ported area. Reason: an auth module was ported from a pinned reference while the reference fixed a token-on-refresh bug in that same module; the copy did not carry the fix, and nothing in the run made the agent look.

## Checks

How a check is written and when it is trusted: a test, a row of a gate, a lint rule.

**A CHECK IS TRUSTED AFTER IT HAS FAILED** – Before a check guards anything, make it fail once on the thing it is for, and keep that case in the suite as a row of its own, so the failure runs again on every later edit of the check. A check that has only failed on its writer's own mock, or on cases its writer made from the same definition it was built from, has not failed yet. Reason: a boundary check passed its writer, the lead's hand-made failures and the gate while a file holding one ordinary regex hid every import after it; a reviewer saw the case once, and only a row keeps it seen.

**A CHECK CLAIMS ONLY WHAT IT HOLDS** – A check's first lines say what it fails on and what it leaves open, and each thing it relies on (which files it reads, what its process has already loaded, how a name must be spelled) is a row or a line of what is left open. It guards against a mistake made while working, not against someone working round it: MAKE IT WORK FIRST applies, and an input nobody writes by accident gets no row. Reason: a load check was written to run in a process that had loaded nothing else, a mend of the check made that process import the code under test, and no row held the sentence; the same check had also grown a row against a dependency pointed at its own repository.

**A CHECK IS REVIEWED FOR WHAT A WRITER COULD MISS** *(pending rule)* – When the unit is itself a check, the reviewer is asked what a writer doing honest work could write that the check does not see, and reads what the code does, not what its first lines say. Reason: two checks passed their writers and the gate, and a review found in each an ordinary spelling of an import that went unseen; a review asked "which input passes that should not" returned attacks instead, and sorting them from mistakes cost a round.

**AN IMPORT REMOVED IS A LOAD ORDER CHANGED** *(pending rule)* – After a change that adds or removes an import between modules, load every entry point the project has, each in a process of its own, not only the one the tests start from. Reason: a refactor removed one import as planned and a command-line entry stopped loading; that import had kept an old cycle in a safe order, and the gate, which loaded one entry of seven, the review and the lead's checks all passed it.
