# Notation, kind by kind

Read the section of the kind you are drawing. Copy its checklist into your working notes
and tick it against the rendered picture.

1. [Sources and their limits](#sources-and-their-limits): how far to trust this file.
2. [Sequence diagram](#sequence-diagram)
3. [State machine diagram](#state-machine-diagram): the one to use for a lifecycle.
4. [Activity diagram](#activity-diagram)
5. [Data flow diagram](#data-flow-diagram): not UML.
6. [Class diagram](#class-diagram)
7. [Component and deployment diagrams](#component-and-deployment-diagrams)
8. [Use case diagram](#use-case-diagram)

## Sources and their limits

Looked up on 2026-12-24. The OMG site refused the UML 2.5.1 PDF, so the specification was
read through copies, and the pages were fetched through a tool that summarises. Check a
sentence at its source before quoting it as the specification's words.

| Tag     | Source                                                                                                                         | Limit                                         |
| ------- | ------------------------------------------------------------------------------------------------------------------------------ | --------------------------------------------- |
| `[S n]` | HTML copy of a UML 2.x specification, section n, under `site.uottawa.ca/~tcl/gradtheses/mnojoumian/ThesisFiles/FinalSpec/UML/` | Older than 2.5; version not stated            |
| `[W n]` | `webel.com.au/node/n`, quotes of the Message notation                                                                          | Credits SysML 1.6, numbers it as UML 17.4.4.1 |
| `[U p]` | `uml-diagrams.org/p.html`                                                                                                      | Read as search extracts only                  |
| `[M p]` | `mermaid.js.org/syntax/p.html`                                                                                                 | Describes the newest Mermaid, not 11          |
| `[C]`   | Mermaid source at the tag `mermaid@11.17.2`                                                                                    | Code read, not run                            |
| `[R]`   | Rendered here with mermaid-cli 11.17.1 and looked at                                                                           | That version only                             |

A row marked `[R]` was seen. A Mermaid row without it was read from docs or code.

## Sequence diagram

It answers: who sends what to whom, in what order. Time runs down the page.

| Element              | UML mark                                                                                         | Mermaid                                                                     |
| -------------------- | ------------------------------------------------------------------------------------------------ | --------------------------------------------------------------------------- |
| Lifeline             | Box with the name, then a vertical line that may be dashed `[S 14.3.19]`                         | `participant A`; the line is solid `[R]`                                    |
| Synchronous call     | Solid line, filled head `[W 857]`                                                                | `A->>B` `[R]`                                                               |
| Asynchronous message | Solid line, open head `[W 856]`                                                                  | `A-)B`: a thin notched head `[R]`                                           |
| Reply                | Dashed line; head open or filled `[W 858]`                                                       | `B--)A` open, `B-->>A` filled `[R]`                                         |
| Create               | Dashed line, open head, ending at the new box `[W 859]`                                          | `create participant C`, then `A--)C`                                        |
| Delete               | The lifeline ends in an X `[W 860]`                                                              | `destroy C`; no X is drawn `[R]`                                            |
| Self message         | Sent and received on one lifeline `[S 14.3.20]`                                                  | `A->>A` `[R]`                                                               |
| Lost, found          | A small black circle at the far end, at the near end `[W 861]`                                   | None                                                                        |
| Execution (the bar)  | Thin rectangle on the lifeline, from where the work starts to where it ends `[S 14.3.10]`        | `+` and `-`, or `activate`                                                  |
| Combined fragment    | Solid frame, operator in a pentagon at the top left, operands split by dashed lines `[S 14.3.3]` | `loop`, `alt`, `opt`, `par`, `break`, `critical`; the frame is dotted `[R]` |
| Guard                | `[condition]` above the operand's first event `[S 14.3.14]`                                      | Text after the keyword; Mermaid adds the brackets `[R]`                     |
| Reference            | A frame with `ref` and the other interaction's name `[S 14.3.18]`                                | None; use `Note over A,B: ref Name`                                         |

- **Reply heads**: the specification text allows open or filled; uml-diagrams.org draws open. Pick one for the doc and keep it. The dashed line is what says "reply".
- **`-)` against `->>`**: at normal size the two heads look alike. Write "async" in the label when the difference matters.
- **Never `->` or `-->`**: they draw a line with no head, which is no message at all.
- **Operators**: `alt` runs at most one operand; `opt` one operand or none; `loop` repeats; `par` interleaves; `break` runs instead of the rest of the enclosing fragment.

The bar, in Mermaid:

- `A->>+B` starts a bar on B, the receiver. `B-->>-A` ends the bar of B, the sender.
- `activate B` and `deactivate B` act at the last message drawn. Write `activate B` on the line after the call.
- Bars nest as a stack: each `+` opens one further right, each `-` closes the newest `[R]`.
- A caller that waits has a bar of its own, and `A->>+B` does not give A one.

Checklist:

1. Every arrow that waits for an answer is solid with a filled head.
2. Every answer is dashed and runs from the callee back to the caller.
3. No arrow has a headless line, and no arrow slopes upward.
4. Each bar starts at the call that causes the work and ends at its reply; if unsure, there are no bars.
5. `opt`, `loop` and `break` hold one operand; every `alt` operand has a guard.
6. A message drawn between two parts really goes between those two, or the figure says what it skips.

## State machine diagram

It answers: which states one thing can be in, and what moves it from one to the next.

| Element           | UML mark                                                         | Mermaid `stateDiagram-v2`                   |
| ----------------- | ---------------------------------------------------------------- | ------------------------------------------- |
| Initial           | Small filled circle `[S 15.3.8]`                                 | `[*] --> S` `[R]`                           |
| Final             | A circle around a small filled circle `[S 15.3.2]`               | `S --> [*]` `[R]`                           |
| State             | Rounded rectangle holding the name `[S 15.3.11]`                 | `S`, or `state "Long name" as S` `[R]`      |
| Transition        | Arrow labelled `trigger [guard] / effect` `[S 15.3.14]`          | `A --> B: trigger [guard] / effect` `[R]`   |
| Choice            | Diamond; guards are checked on arrival `[S 15.3.8]`              | `state c <<choice>>` `[R]`                  |
| Fork, join        | Short heavy bar `[S 15.3.8]`                                     | `state f <<fork>>`, `state j <<join>>`      |
| Composite state   | A state that holds states; regions split by dashed lines         | `state X { … }`, `--` between regions `[R]` |
| Entry, do, exit   | `entry / x`, `do / y`, `exit / z` in a compartment `[S 15.3.11]` | None; `S : entry / x` is plain text         |
| Self transition   | Source and target are the same state `[S 15.3.14]`               | `S --> S: e` `[R]`                          |
| Junction, history | Small black circle; a circle with H `[S 15.3.8]`                 | None                                        |

- **Arrow heads**: Mermaid draws open heads on transitions `[R]`. The specification's sentence on the transition head was not found.
- **Long names** wrap badly in Mermaid and the layout tangles past four states. Draw the SVG by hand then.

Checklist:

1. One filled dot, and its arrow carries no trigger and no guard.
2. A final state has no arrow leaving it. A thing that never ends has no final state.
3. Each label reads trigger first, then `[guard]`, then `/ effect`. A condition without brackets is read as a trigger.
4. Every choice has an `[else]` way out.
5. Each state is a condition the thing stays in, named as a noun or adjective, never an action.
6. Each state can be reached, and each state that should end can be left.

## Activity diagram

It answers: which steps happen, in what order, with which branches and which parallel work.
Mermaid has no activity diagram; use `flowchart`. The named shapes need Mermaid 11.3 or later.

| Element          | UML mark                                                       | Mermaid flowchart               |
| ---------------- | -------------------------------------------------------------- | ------------------------------- |
| Initial node     | Small filled circle `[U activity-diagrams-controls]`           | `i@{ shape: sm-circ }`          |
| Activity final   | Ringed filled circle: everything stops                         | `e@{ shape: fr-circ }`          |
| Flow final       | Circle with an X: this one flow stops                          | `x@{ shape: cross-circ }`       |
| Action           | Rectangle with round corners                                   | `a(Text)`                       |
| Decision         | Diamond: one flow in, guarded flows out `[S 12.3.22]`          | `d{ }` with `-->\|"[guard]"\|`  |
| Merge            | Diamond: many in, one out, no waiting `[S 12.3.36]`            | A second `{ }` node             |
| Fork, join       | Bar: one in and many out; many in and one out, waiting for all | `f@{ shape: fork }`             |
| Flow             | Line with an open head `[S 12.3.5]`                            | `-->`, drawn with a filled head |
| Partition (lane) | Parallel lines with a name at one end                          | `subgraph`: a box, not a lane   |

Checklist:

1. Every way out of a decision has a `[guard]`, and at most one is `[else]`.
2. Branches of a decision come back at a merge; parallel flows come back at a join.
3. One parallel branch that stops early ends in a flow final, never an activity final.
4. A diamond that is a plain yes/no choice in a plan is a decision tree; say so and do not call it UML.

## Data flow diagram

It answers: where data comes from, what transforms it and where it is kept. It is not UML.
The two notations were read from secondary pages (`chartcraft.dev/dfd-symbols` and the
Visual Paradigm guide on data flow diagrams), not from the original books.

| Element         | Yourdon/DeMarco    | Gane-Sarson                            |
| --------------- | ------------------ | -------------------------------------- |
| Process         | Circle, numbered   | Rounded rectangle with a numbered band |
| Data store      | Two parallel lines | Open-ended rectangle with a code       |
| External entity | Rectangle          | Rectangle                              |
| Data flow       | Labelled arrow     | Labelled arrow                         |

In Mermaid flowchart: `p((1 Take order))` for a process, `e[Customer]` for an entity,
`s@{ shape: datastore, label: "Orders" }` for a store (two lines, Mermaid 11.17), and
`e -->|order| p` for a flow. The Gane-Sarson shapes cannot be drawn.

Checklist:

1. Every arrow is labelled with the data it carries, as a noun.
2. Every arrow touches a process: none runs store to store, entity to entity or entity to store.
3. Every process has something coming in and something going out.
4. No arrow is a question or a decision; that belongs in an activity diagram.

## Class diagram

It answers: which types exist, what they hold and how they relate.

| Relation       | UML mark                                      | Mermaid, mark at the left class |
| -------------- | --------------------------------------------- | ------------------------------- |
| Association    | Solid line `[S 7.3.3]`                        | `A -- B` `[R]`                  |
| Navigable      | Open head at the end you can reach            | `A --> B` `[R]`                 |
| Aggregation    | Hollow diamond at the whole                   | `Whole o-- Part` `[R]`          |
| Composition    | Filled diamond at the whole                   | `Whole *-- Part` `[R]`          |
| Generalization | Solid line, hollow triangle at the parent     | `Parent <\|-- Child` `[R]`      |
| Realization    | Dashed line, hollow triangle at the interface | `Impl ..\|> Interface` `[R]`    |
| Dependency     | Dashed line, open head at what is needed      | `Client ..> Supplier` `[R]`     |
| Multiplicity   | Text at the end of the line it counts         | `A "1" --> "0..*" B` `[R]`      |

A class box has three compartments: name, attributes, operations. Visibility is `+`
public, `-` private, `#` protected, `~` package.

Checklist:

1. The diamond is at the whole, never at the part.
2. The triangle points at the parent or the interface.
3. A dependency points from the one that needs to the one needed.
4. Solid for generalization, dashed for realization.

## Component and deployment diagrams

Component: which replaceable parts exist, and what each offers and needs. Deployment:
what runs where. Mermaid 11 has neither; `C4Component` and `architecture-beta` are other
notations. Draw the SVG by hand, or draw boxes and say the figure is not UML.

| Element            | UML mark                                                    |
| ------------------ | ----------------------------------------------------------- |
| Component          | Rectangle marked `«component»`                              |
| Provided interface | A ball on a line, at the part that offers it                |
| Required interface | A socket (half circle) on a line, at the part that needs it |
| Node               | A box drawn as a cube                                       |
| Artifact           | Rectangle marked `«artifact»`                               |
| Deployment         | Dashed arrow marked `«deploy»`, from artifact to node       |
| Communication path | Plain line between two nodes                                |

Read from `[U component-diagrams-reference]` and `[U deployment-diagrams-reference]`. The
`«component»` rectangle was not on the pages read; it is from memory.

## Use case diagram

It answers: who uses the system, and for which goals. Mermaid has a type for it only from
version 12.

| Element         | UML mark                                                                   |
| --------------- | -------------------------------------------------------------------------- |
| Actor           | Stick figure with its name, outside the boundary                           |
| Use case        | Ellipse (from memory; not on the pages read)                               |
| System boundary | Rectangle with the system's name                                           |
| Include         | Dashed, open head, `«include»`, from the base to the included `[S 16.3.5]` |
| Extend          | Dashed, open head, `«extend»`, from the extending to the base `[S 16.3.3]` |

Include and extend point in opposite directions, and both join two use cases, never an actor.
