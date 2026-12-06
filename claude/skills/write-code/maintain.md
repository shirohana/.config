# Maintain

What keeps a codebase workable after the unit that wrote it.

**MARK THE SHORTCUT** – Shipped a shape you know is wrong? `FIXME` it in the source, naming the right shape and why you didn't build it. Unmarked, the next reader inherits a workaround as the design.

**A SHORTCUT HAS A DUE UNIT** – A `FIXME` names the right shape; the task list names which unit pays it back and what triggers it. Reason: a "move it once the second use shows what is shared" stayed a comment for fifty units, because no unit's scope was the move.

**A MERGED PRECEDENT OUTRANKS A DOCUMENTED EXAMPLE** – Writing a rule down is not enough: either delete its counter-examples from the code or make the rule mechanical (lint, type, `satisfies`), because the next author copies the nearest merged code, never the doc. Reason: one merged counter-example of a documented idiom seeded a whole feature's worth of copies a year later; the doc lost every time until a lint rule replaced it.

**BORROWED IS NOT VERIFIED** – A type, example or doc section lifted from the nearest existing code is re-read for whether its name says what it holds and whether it belongs where it lands; the nearest thing is the laziest thing. Reason: a `ListColumns { hidden }` lifted from a feature became the example in a shared kit, where nobody could tell what it was.

**A NEW CONCEPT IS A DOC QUESTION** – Code that introduces a concept, layer or package the docs do not describe stops for my doc call before the unit is done. Reason: the docs describe what is in use, so every new use case is a doc change, and I judge that change myself rather than find it inside a code MR.
