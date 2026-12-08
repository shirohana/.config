---
name: coordinate
description: Run a multi-unit fan-out — brief subagents by the task file, gate and review each unit before the next starts, commit so every checkpoint builds alone. Load before the first Agent call of any run that splits work across subagents (an openspec apply, an overnight queue, a refactor in parallel units).
allowed-tools: Bash, Read, Agent
---

# Coordinate a Fan-Out

The lead coordinates; subagents implement; only outcomes stay in the lead's context
(FAN OUT, HAND OFF THROUGH FILES). These rules are what one ten-hour run taught, each with
the failure it prevents. Model choice per unit is SONNET BUILDS, OPUS JUDGES, FABLE WRITES,
with Haiku on trial for sweeps and Fable on trial as a build writer (see the watches at the
end). A Fable docs unit (nine files plus the write-doc gates, 2026-10-14) cost ~210k tokens, the
largest single spend of its run — not wrong, but the number to weigh before handing a docs unit
to Fable whole instead of splitting it or writing it as the lead.

## Rules

**A CHECKPOINT IS REVIEWED BEFORE THE NEXT UNIT STARTS** – After a unit lands, an Opus
reviewer (the lead, for a diff under ~300 lines) reads the committed diff against its spec and
the findings are fixed in the same pass. Reason: the gate proves the code runs, not that it
does what the spec says; three reviews found five wrong writes green tests could not see
(a first click that opened the viewer, a range selection shifting under a capture, a second
click unrating a bulk selection, focus lost after a write, a selection reset before its
confirmation). The review also reads the spec against itself across units, not only each
diff against its section: two requirements on one path can each pass their own unit's tests and
contradict — "an envelope failure reads as no saved data" and "never write over an unknown base"
together let a save erase the stored document, and only the range review saw both. Budget: ~130k
Opus tokens per review of a change-sized diff.

**A GATE THE AGENT WROTE IS NOT A GATE** – When a unit's correctness is a wire format or an
external contract, the brief supplies the matcher (documented request shape, recorded fixture)
or the unit goes to Opus with the reference in hand. Reason: an API client came back green
from Sonnet with every request body wrong, because its mocked server matched method and path
only. The gate was the agent's own mocks.

**A CHECK IS REVIEWED AS AN ATTACKER** *(pending rule)* – When the unit is itself a check, the
reviewer is asked which input passes that should not, and each thing the spec's definition takes
for granted becomes a row of the check. Reason: a boundary check was trusted on failures its lead
made from the same definition the writer built from; two reviews in a row each found a spelling
of an import that passed, and the writer, the lead's failures and the lead's own scan all missed
both.

**EVERY COMMIT BUILDS ALONE** – A fix for unit A never rides in unit B's commit, and review
fixes wait until every in-flight agent has landed. Reason: review fixes committed while
another agent held a shared file produced a commit that imports a constant only its successor
defines; it breaks bisect and cannot be folded on its own. Concurrent agents commit by file
set; run review fixes after the last in-flight agent lands, or fold both units in one pass.

**BRIEF BY THE TASK FILE'S OWN SPLIT** – The brief points at the task file's agent assignment
and never restates the scope. Reason: restating "groups 1–4" dropped a task the file had
assigned to the same agent. The task file is the single source of truth for who does what.

**A HAND CHECK STAYS OPEN** – An agent that cannot run the app never ticks a "verify by hand"
task; it writes a `Hand check:` line under it and leaves `[ ]` for the owner. The lead's own
smoke test does not close it either: a two-click test could not tell "first click opens" from
"second click opens".

**VERIFY THE REPORT AGAINST THE DIFF** – Before a commit, the lead greps the diff for every
test and fix the report names, and reproduces a claimed bug from the reference before it reaches
a commit message. Reason: a unit's report claimed a bug fix that was not a bug (the reference
behaved the same) and three tests it never wrote; the gate was green because nothing asserted
them. A report is the agent's belief about its diff, not the diff.

**THE FINISH RULES ARE THE REVIEW CHECKLIST** – The lead's diff review checks the shape rules
the brief restated — most important symbol on top, a test beside its subject, an example type
whose name says what it holds, the exported surface — not only whether the behaviour matches
the spec. Reason: a kit unit came back green and behaviourally right, and the owner's review
found the private helper on top of the only export, `toString()` tests in the `declare` test
file because that unit added them, and a borrowed `ListColumns { hidden }` example; every one
was in the brief's finish rules and the lead read the diff for behaviour only.

**PREPARE THE WORKTREE BEFORE THE BRIEF** – In a fresh worktree the lead runs the project's own
setup step, installs, and gets one gate green before launching anyone, so an agent's first
failure is its own. Reason: a per-worktree setup step the agent had not run made its command
chains abort before the edit, so its early edits silently did not apply and the report
described a tree that did not exist.

**A PORT NAMES ITS OVERRIDES** – A unit that ports code lists, in its own task-file section,
every place the port must differ from the reference. Reason: a ruling that lived in the design
doc's analysis section, three sections away from the unit's spec, was ported as the reference
had it; the agent read its section and the reference, as briefed, and both agreed.

**A PORT RE-CHECKS THE REFERENCE SINCE ITS PIN** – Before the MR goes up, diff the reference
repo from the pinned commit to its tip and read every fix in the ported area. Reason: an auth
module was ported from a pinned reference while the reference fixed a token-on-refresh bug in
that same module; the copy did not carry the fix, and nothing in the run made the agent look.

**A REVIEW FINDING IS CHECKED AGAINST THE LINT CONFIG BEFORE IT IS APPLIED** – A reviewer's
"revert to X" or "use Y" is grepped against the project's lint rules and their comments before
the lead applies it. Reason: an Opus review of a provider said "revert to `extends WithChildren`";
the house rule `no-extends-with-children` forbids exactly that when a Props interface has its own
members, the implementer had it right, and applying the review cost a second force-push of a
four-MR stack. The check is `eslint --print-config <file>` run from the package that owns the
file (the root config ignores `apps/`; add `--no-warn-ignored`), never the rule's source: the
rule file states the intent, the resolved config says whether it applies here. Reason: the lead
read `no-interleaved-exports.mjs`, concluded the owner's order was a lint breach, and only the
probe showed the rule is `src/core/**`-only and the file was in `features/`.

**A BASE CHANGE RE-CONFLICTS THE STACK** – A review note on a stacked MR is fixed in the MR that
was reviewed, even when the file also exists in its base, unless the base itself is wrong. Reason:
one amend to the base MR re-conflicted the module MR above it in three files and cost the owner a
hand resolution; the alphabetical-members note was therefore done in the top MR. When the
reviewed MR *is* the base, the fix goes there, and the thread reply names the files that will
conflict above it and the resolved shape of each, before anyone rebases. Reason: the owner
rebases the stack by hand; a reply that only says "fixed" leaves them to rediscover the shape.

**A PATTERN FLAGGED TWICE GOES INTO THE NEXT BRIEF** – When two reviews flag the same
mistake, put it in the next brief's "state of the repo" paragraph and in the project
CLAUDE.md, instead of letting a third review find it.

## The brief

A brief that produced clean reports and unasked-for handoff notes had this shape, in order:

1. **Reading list, ordered**: tasks → proposal → design → specs → the named source files.
2. **State of the repo since the plan was written**: schema/migration number, which other
   changes have landed, renamed helpers, patterns already flagged by review.
3. **File ownership**: which files this agent owns, who else is editing what, right now.
4. **The gate**: the exact commands that must pass before the agent reports.
5. **Boundaries**: do not commit, never `git stash`, `checkout --`, `restore` or `reset` (modified files
   you did not edit are someone else's and stay as they are), do not run the dev server, do not tick hand checks,
   never `run_in_background` (foreground with a long timeout).
   *(pending rule)* When the run has a review: start no subagent and call no advisor. Reason: the
   advisor calls a run's writers made by themselves were over half of what those writers cost, and
   they missed the hole the review found.
6. **Finish rules**: delete what your change makes dead; a line that would look redundant
   gets its why; a FIXME names the right shape in at most 3 lines.
   A doc task in a brief names **where** the content joins the existing doc and what it
   displaces, never **what** to add: "README: the two members and why" produced an appended
   section; "fold `declare` into the recipe beside `schema()`, drop what is not worth a line"
   is the sentence that would not have. When a formatter will touch the file, the brief also
   names a **shape the formatter is known to keep**: a brief that said `> …<br>` got a
   `prettier-ignore` comment back, because Prettier re-joins `<br>` lines; the blank-`>`-line
   blockquote survives it.
7. **Report format**, capped at N lines: what landed, deviations from the plan, open items
   written into the task file's handoff section.

**A SUBAGENT NEVER BACKGROUNDS A COMMAND** – Every brief carries the foreground line from
Boundaries. Reason: two Sonnet units ended their turn waiting on a backgrounded gate, and the
work was simply unfinished; no recurrence once the line was in every brief.

**THE BRIEF RESTATES THE FINISH RULES** – A subagent does not read CLAUDE.md as the lead does,
so the brief carries them. Reason: briefs without them got back a dead export, an 8-line FIXME
and a workaround with no comment.

Agents given this shape report deviations (a changed type shape, a shifted migration number)
and write handoff notes into the task file without being asked.

**Plans pin numbers in queue order.** A plan that names a migration or version number assumed
its place in the queue; applied out of order, the real number is whatever the repo computes.
Tell the agent to amend the plan's sentence to the real number, never to pin the planned one.

## Running beside each other

- Reviews are read-only agents on a commit range, so they run safely beside implementers.
- Keep only reports in the lead's context. Never read a subagent's transcript. Read a diff
  yourself only for a small unit (~300 lines was fine; a change-sized diff goes to a reviewer).
- Sonnet on a Rust unit with the tests the tasks named came back green every time; Opus on a
  webview unit with no gate still needed the review. The split holds; the review is not
  optional for the gateless side.

**A WALK BRIEF FENCES ITS NEIGHBOURS** – A brief that runs the app kills by PID (never
`pkill -f`), picks its own port range, and names any single-session account it logs into.
Reason: one walk's `pkill -f` killed another worktree's dev server, and a single-session admin
account gets bounced by parallel walks.

**A TIMING RUNS ALONE** – A task that measures time runs with nothing else building, or labels
its number an upper bound. Reason: a cold build was timed beside four other builds.

## Watch: Opus 5.5 (the `opus` alias since Claude Code 2.1.280, 2026-09-23)

The rules above were earned on Opus 5 / Sonnet 5. The Opus 5.5 launch claims ~40% fewer
tokens per task, stronger honesty, fewer hard-to-reverse actions, clearer reports. Each is a
hypothesis; a rule relaxes only on evidence from a real run, recorded here with the run:
- Review budget (~130k): log actual Opus tokens per change-sized review.
  Run 2026-10-14 (UserPreference, six Sonnet units, ~1,300 lines): 137k — the budget holds.
  Run 2026-12-08 (twelve commits of moves, about 70 files): the reviewer's context peaked at
  155k and it wrote 21k, a fifth over the budget on context alone. It found a must fix by
  reading a check's code, and passed a load order the range had changed.
- Gateless unit: did an Opus 5.5 implementer's unit pass review clean? Count findings.
  Run 2026-10-14: not tested, no implementer ran on Opus.
- Hand check: did any agent tick a hand-check box or claim a check it could not run?
  Run 2026-10-14: nine briefs, zero ticked, two `Hand check:` lines written unasked.
- Reports: did the capped report format hold without a reminder?
  Run 2026-10-14: held in nine of nine, with deviations and handoff lines unprompted.
Sonnet-side failures (the mock gate) stay as written until Sonnet 5.5 lands; repeat then. The
2026-10-14 ⛔ had the mock-gate shape but came from the brief and the spec, which both stated the
wrong rule; the agent built what it was told (see the spec-against-itself reason above).
Run 2026-12-08: five Sonnet 5.5 build steps backgrounded no command and claimed no check they had
not run. All five were moves with no wire format in them, so the mock gate is not yet repeated.

## Watch: Haiku 5.5 (the `haiku` alias since Claude Code 2.1.293, 2026-10)

Haiku 5.5 lists at $0.10 / $0.50 per MTok for prompts under 100K tokens ($0.50 / $2.50 above),
1M context, and is the first Haiku with effort levels, default `medium`. That is one twentieth
of Sonnet 5.5 per token below 100K and one quarter above it, so a brief that reads a large repo
loses most of the discount. Anthropic's own framing: a subagent model for narrowly scoped work
(compaction, summaries, sweeps); Sonnet and Opus "remain better choices for complex agentic
coding" (Terminal-Bench 4.0: 39% vs 71%). Its prompting guide names two failure modes this
skill already guards against: at `low`/`medium` effort it reports a code change done without
running a check, and in a long agent prompt at `low` effort it stops early and hands the task
back. How the subscription quota weights Haiku tokens is unverified.

Until a run says otherwise, Haiku takes the **sweep tier** only: a unit whose brief fits one
screen, whose edit is a mapping (a rename, a re-tag by table, a data table built from JSON, a
grep-verify of another agent's sweep, a count), and whose gate is a command the lead reruns.
Brief it at effort `high`, require the gate's output quoted in the report, and never hand it a
spec-level unit. Each is a hypothesis; promote only on evidence recorded here with the run. Token spend per
agent and model comes from `scripts/model-watch.sh` (reads the session's transcripts, the lead's
and each subagent's, with an agent's own advisor calls in a column of their own; run it from the
project dir after the run, or pass the session dir); the qualitative rows below
are the lead's own counts, written into the run's tasks.md as units land:
- Sweep: did the lead's own grep-verify after the unit find misses? Count them.
- Report: did it claim a check it did not run? The prompting guide says this is the known failure.
- Prompt size: did reading the repo push the brief past 100K and into the upper price tier?
- Trial: one of N parallel Sonnet build units on `haiku`; the Opus review counts findings per
  unit. Promote Haiku to build units only when its count matches Sonnet's across two runs.

## Watch: Fable as the build writer (runs 2026-12-07 and 2026-12-08)

The question: does a Fable writer leave less for the review and fewer rounds of rework than
Sonnet, at a cost worth it? Each line is a hypothesis; SONNET BUILDS stays as written until a run
with judgment in it says otherwise. Costs are list price (Fable 4× Sonnet per token, Opus 2×);
how the subscription weighs them is not known.

- Spec'd moves behind a gate: no difference a review can price.
  Run 2026-12-08 (eleven steps of one spec, a fresh writer a step, Fable and Sonnet in turn on
  neighbours of a size): no must fix and no behaviour finding on either side; Fable's six steps
  drew 1 should fix and 2 notes, Sonnet's five 3 and 5; no step was redone. A Fable step cost 4.5
  to 6.2 times its neighbour, about a dollar more.
- What Fable bought: its reports named every finding the review later made on its steps;
  Sonnet's named one and a half of eight. A lead that reads reports and no diff gets more from
  such a report. Not yet shown to change an outcome.
- Sonnet's slips were of the hand, not of the reading: an edit command that did not apply (its
  own gate caught it and it mended it), one `git add` not by path, one report without its SHA.
  Five of five reports held against their commits.
- A check a Fable writer wrote is no more a gate than any other writer's.
  Run 2026-12-07: the check it wrote had a hole, the mend a Sonnet writer made left a second of
  the same kind, and the review found both.
- Judgment work: not tested. Both runs were moves, and the one step with judgment in it had no
  control. Next (the owner, 2026-12-08): Sonnet keeps the moves, and the next feature unit goes
  to a Fable writer; its review findings and rework are read beside those of the Sonnet-built
  feature units before it, which is a weaker ruler than a pair.
- A subagent's own advisor calls go off when the run has a review.
  Run 2026-12-07: they were over half of what the Fable writers cost, the step written without
  them came out as clean, and they missed the hole the review found. Run 2026-12-08: none called,
  with the line in every brief.
- The lead is the largest row: two fifths of the first run, as much as the eleven writers
  together in the second, on a context of 150k tokens after its cold start. `model-watch.sh`
  prints it as a session's first row.
- A comparison of writers is reviewed blind: the reviewer gets the spec with the split cut out
  and is told that more than one author wrote the range; no commit message names a model.
