---
name: draw-diagram
description: Draw a diagram in a standard notation so that every mark says what is meant — UML (sequence, state machine for a lifecycle, activity, class, component, deployment, use case) and data flow diagrams — in Mermaid or hand-written SVG. Load before drawing or reviewing any diagram that uses a named notation, before choosing which kind of diagram a page of a plan or a deck needs, and when a reviewer says a diagram is hard to read. Not for charts of numbers (dataviz).
---

# Draw a diagram

A diagram in a named notation is a set of claims. A solid line, a dashed line, a filled
head and an open head each say something different, and a reader who knows the notation
reads the wrong mark as a wrong fact. The notation is looked up here, never remembered.

## Procedure

1. **Write the one sentence the figure must say.** A figure that needs two sentences is two figures.
2. **Pick the kind from that sentence**, with the table below. Not every figure is a flowchart.
3. **Read that kind's section in [notation.md](./references/notation.md)** and copy its checklist into your working notes before drawing.
4. **Draw it**: Mermaid when it can draw the marks, hand-written SVG when it cannot or when position matters.
5. **Render it and look at the picture.** Tick the checklist against the render, never against the source.
6. **Say what the marks mean** in a line under the figure when the readers are not all engineers.

## Pick the kind

| The sentence is about                                  | Kind                             |
| ------------------------------------------------------ | -------------------------------- |
| Who talks to whom, in what order                       | Sequence diagram                 |
| One thing's lifecycle: its states and what moves it    | State machine diagram            |
| The steps of a process, its branches and who does each | Activity diagram                 |
| What data goes where, and where it is kept             | Data flow diagram                |
| What the parts are and how they are wired              | Component diagram                |
| What runs on which machine or cluster                  | Deployment diagram               |
| What types exist and how they relate                   | Class diagram                    |
| Who uses the system for what                           | Use case diagram                 |
| A yes/no choice and where each answer leads            | Decision tree (flowchart)        |
| Two designs side by side                               | The same kind twice, on one grid |

A sequence diagram answers "in what order". A reader shown a flowchart of boxes and
numbered arrows for that question has to rebuild the order from the numbers.

## Rules

**A MARK YOU ARE NOT SURE OF IS LEFT OUT** – An optional mark is drawn only when its rule is in front of you and the render obeys it; otherwise the figure goes without. Reason: activation bars drawn from memory started and ended in the wrong places, and fixing two bars cost two review rounds. A sequence diagram without bars is still correct.

**ONE PART, ONE COLOUR, ONE NAME** – Across every figure of a doc, a part keeps its colour and its name, and the colours are defined in one place. Reason: a deck whose boxes were all one colour, and whose colours meant "danger" on one page and "the gate" on the next, was called hard to understand at review. Check the set with the `dataviz` palette validator: only three hues stay apart for colour-blind readers when any two may touch, so a fourth and fifth part get grey and a heavy outline, and every box carries its name.

**THE SAME PART SITS IN THE SAME PLACE** – When two designs are compared, both are drawn on one grid and a part keeps its column in both. Reason: two flowcharts laid out by Mermaid put the gate in a different place in each, and the difference between the designs could not be read.

**A NAME THE ROOM SAYS** – A box is named with the word the readers use out loud, short enough to read at a glance. Reason: 「沒登入的訪客」 became 「訪客」, and 「後端 API」 became 「API Server」, at the first review.

**COLOUR IS NOT THE ONLY CARRIER** – Whatever a colour says is also said by a label or a line style. A status colour (done, at risk) is never reused as a part's colour.

**MERMAID LAYS OUT, SVG PLACES** – Mermaid decides where boxes go, so use it when order and position do not carry meaning. Write the SVG by hand when columns must line up, when a mark must be exact, or when Mermaid draws the mark wrong. A hand-written SVG says in a comment at its top which notation it follows.

## Mermaid traps

Seen on mermaid-cli 11.17.1 with mermaid 11.17.2, on 2026-12-24, by rendering the files in `probes/`. Render them again when the version changes: `npx @mermaid-js/mermaid-cli -i probes/sequence.mmd -o sequence.png`.

| What you write                    | What Mermaid draws                                | What to do                                                     |
| --------------------------------- | ------------------------------------------------- | -------------------------------------------------------------- |
| `A->>B` in a sequence             | Solid line, filled head                           | The synchronous call                                           |
| `A-)B`                            | Solid line, thin notched head                     | The asynchronous message; write "async" in the label too       |
| `B--)A`, `B-->>A`                 | Dashed line, open head; dashed, filled head       | Either is a reply. Pick one per doc                            |
| `A->B`, `A-->B`                   | A line with no head at all                        | Never use for a message                                        |
| `loop`, `alt`, `opt`              | A dotted frame; UML's is solid                    | Accept it. Do not type the guard's brackets: Mermaid adds them |
| `create participant C` + `A->>C`  | A solid, filled arrow to the new box              | Write `A--)C`: create is dashed with an open head              |
| `destroy C`                       | The box again at the end, no X                    | Hand-written SVG if the X matters                              |
| Any sequence diagram              | The participant boxes repeated at the bottom      | Set `mirrorActors: false`                                      |
| `class X name` with no `classDef` | The node still gets the CSS class `name`          | Colour parts from the page's stylesheet, in one place          |
| A long label                      | It wraps at about 200 px, mid-phrase              | Break it yourself with `<br/>`                                 |
| An inlined SVG in an HTML page    | Page rules for `p` reach the labels and clip them | Scope page rules to the page's own children                    |
| Two flowcharts to compare         | Each is laid out on its own                       | Hand-written SVG on one grid                                   |
| A state diagram past four states  | Long names wrap and the arrows tangle             | Hand-written SVG                                               |

Mermaid's solid lifelines are fine: UML allows a solid or a dashed line.
The state and class diagrams rendered with the UML marks: filled initial dot, ringed final
state, open-headed transitions, hollow triangle for generalization, filled and hollow
diamonds, dashed dependency.
