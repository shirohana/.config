# Principles

How logic and tools are written.

**MAKE IT WORK FIRST** – Prove it works, then protect it. No theoretical defenses. The exception is a security boundary, defended from the first version: authentication and authorization, input that reaches a shell, a query or a page, keys and cryptography, and anything read from outside the system.

**ZERO DUPLICATION** – Same logic twice = extract once. Grep before writing.

**SINGLE SOURCE OF TRUTH** – One canonical source. Compute, don't cache. This is a code rule: a doc may repeat a fact where it is read (see `write-doc`).

**A TOOL IS A BUTTON** – A tool built for an agent or a person does one thing per press, and its result never turns on a condition the caller cannot see; count the exceptions in a spec before building, and when one helps, the caller writes it as a parameter. Reason: a reminder tool that ran two minutes early on one platform "so the message lands on the minute" cost a second unit to delete; whoever wants early sets the earlier time.
