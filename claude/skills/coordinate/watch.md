# What the runs measured

Read this before picking a model that SONNET BUILDS, OPUS JUDGES, FABLE WRITES does not give, and after a
run, to add its row. Nothing here is a rule: a rule changes in `SKILL.md`, on evidence recorded here with its run.

## Watch: Opus 5.5 (the `opus` alias since Claude Code 2.1.280, 2026-09-23)

The rules of `SKILL.md` were earned on Opus 5 / Sonnet 5. The Opus 5.5 launch claims ~40% fewer
tokens per task, stronger honesty, fewer hard-to-reverse actions, clearer reports. Each is a
hypothesis; a rule relaxes only on evidence from a real run, recorded here with the run:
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
Run 2026-12-21 (API usage audit, read-only, no repo): 13 Sonnet 5.5 inventory units all passed a
coverage gate the lead wrote, and three Opus reviews overturned none of their 26 not-in-use verdicts.
Five Sonnet writers then copied payload files into a Google Sheet by hand: 9 of about 2,000 cells came
out wrong (a null-padded array sent one row short on three tabs, one typo), every one caught by the
lead's re-read of the sheet. Two writers reported the slip themselves. A copy step has no gate of its
own, so the re-read is the gate; send sparse cells as explicit small ranges, never a padded array.
Run 2026-12-21 (keepalive CLI, one Sonnet 5.5 unit: 183 lines and its test file, 67k tokens): the
unit reads hook JSON, a wire format, and the brief carried two recorded Stop inputs as the fixture.
The gate was green at the first report, the lead's read of the diff found no behaviour to fix and one
comment that told the run's story, and the report listed four spec gaps unasked. The brief asked for
two mutation runs and each turned rows red. One unit with a recorded fixture: a row, not yet a repeat
of the mock gate.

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

## Fable as the build writer: closed 2026-12-12 (runs 2026-12-07, 2026-12-08 and 2026-12-12)

Closed on the owner's audit of the third run: a build unit keeps its Sonnet writer, as SONNET BUILDS
says, and no unit goes to a Fable writer as a trial. The question was: does a Fable writer leave
less for the review and fewer rounds of rework than Sonnet, at a cost worth it? It was worth
asking when Fable 5.2 came down to 4× Sonnet a token: a writer that reads a spec better could have
paid for itself in findings and redone steps. Three runs did not show it. Each writer drew a must
fix of its own, no step was redone for either, and a Fable step cost 4.5 to 6.2 times its
neighbour on moves and about twice a spec item on a feature. Open it again on a new model of either
tier, or when reviews keep finding a Sonnet writer's misreading of a spec. Costs are list price
(Fable 4× Sonnet per token and 2× per cache-read token, Opus 2×); how the subscription weighs them
is not known.

- Spec'd moves behind a gate: no difference a review can price.
  Run 2026-12-08 (eleven steps of one spec, a fresh writer a step, Fable and Sonnet in turn on
  neighbours of a size): no must fix and no behaviour finding on either side; Fable's six steps
  drew 1 should fix and 2 notes, Sonnet's five 3 and 5; no step was redone. A Fable step cost 4.5
  to 6.2 times its neighbour, about a dollar more.
- What Fable bought: its reports named every finding the review later made on its steps;
  Sonnet's named one and a half of eight. A lead that reads reports and no diff gets more from
  such a report. Not yet shown to change an outcome.
  Run 2026-12-12: the same of its report, and the lead read the diff and ran the review all the same.
- Sonnet's slips were of the hand, not of the reading: an edit command that did not apply (its
  own gate caught it and it mended it), one `git add` not by path, one report without its SHA.
  Five of five reports held against their commits.
- A check a Fable writer wrote is no more a gate than any other writer's.
  Run 2026-12-07: the check it wrote had a hole, the mend a Sonnet writer made left a second of
  the same kind, and the review found both.
- The first two runs were moves, and their one step with judgment in it had no control; the owner
  (2026-12-08) gave the next feature unit to a Fable writer, which is the run below.
- A feature with judgment in it: about twice the cost a spec item, and no less left for the review.
  Run 2026-12-12 (one spec in three steps, a writer a step: the first and third Sonnet, the second
  Fable; the owner moved the third to Sonnet while it ran). At list price, with cache reads and
  writes priced apart: the Fable step $12.47 for 6 items, the Sonnet steps $9.65 for 10 and $1.40
  for 5. The gap is narrower than on moves because the Sonnet writer of the large step took 159
  responses to the Fable writer's 61. Every writer's first full gate failed. The review found 1 must
  fix on the Fable step (the spec's own sentence, built as written) and the lead 1 more (the
  writer's reading against the spec's letter, which its report named as a choice); on the large
  Sonnet step 5 must fix, one of them the writer's and four the spec's or the lead's, and the lead
  2 more; on the small one none. Three steps of unlike size, one writer each: rows, not a pair.
- A subagent's own advisor calls go off when the run has a review.
  Run 2026-12-07: they were over half of what the Fable writers cost, the step written without
  them came out as clean, and they missed the hole the review found. Run 2026-12-08: none called,
  with the line in every brief.
- The lead is the largest row: two fifths of the first run, as much as the eleven writers
  together in the second, on a context of 150k tokens after its cold start. `model-watch.sh`
  prints it as a session's first row. Run 2026-12-12: $24 of $53, half of it cache writes at the
  one-hour price.
- A comparison of writers is reviewed blind: the reviewer gets the spec with the split cut out
  and is told that more than one author wrote the range; no commit message names a model.

## Fable on a docs unit

A Fable docs unit (nine files plus the write-doc gates, 2026-10-14) cost ~210k tokens, the largest
single spend of its run. Not wrong, but weigh it before handing a docs unit to Fable whole instead of
splitting it or writing it as the lead.
