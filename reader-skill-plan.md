# Plan: one skill for the reader rules

> **Type**: proposal. Nothing in it is done yet.
>
> **Reader**: Hana, and the agent of a new session started in this folder.
>
> **Question it answers**: should the rules about the reader, now written in three skills, move
> into one small skill, and in what steps?

1. **Proposal**: the shape to agree on. Read it first.
2. **Decisions for Hana**: six open points. Settle them before any edit.
3. **Steps**: the order of work once the decisions are made.
4. **Inventory**: where each rule is written today. Open it when checking a move.

## Proposal

Rules about what a reader needs are written three or four times, each in different words. An
agent that loads one skill gets one copy. None of them loads before a ticket or an MR description
is written.

- **New skill**: one small, language-neutral skill for any text a person outside the chat reads.
- **`write-doc`**: keeps doc shape, its gates and its traps.
- **`clear-zh-tw`**: keeps what is true only for Chinese.
- **`slack-reply`**: keeps procedure, approval, mentions, emoji and people.
- **Pending rule**: becomes the line that loads the new skill, or stays as posture.

The pending rule is `A MESSAGE HOLDS ONLY WHAT ITS READER ACTS ON` in
[CLAUDE.md](claude/CLAUDE.md). The working name of the new skill is `reader-first`.

The three skills are collections, not reviewed rules (Hana, 2026-12-30). Rules were gathered into
them first. Hana has not gone through them in detail and has confirmed none of them. The new skill
is the first one built on a finished collection. So a rule's wording, its place and whether it
survives are all open, in the three skills and in this plan.

The case behind the proposal is from 2026-12-08. A thread reply and two ticket descriptions were
drafted long and cut by half before sending. `slack-reply` was loaded only after the first draft
existed, and no skill covers a ticket description.

## Decisions for Hana

1. **Whether to do it.** The other option keeps the three copies and adds a pointer from each.
2. **Name.** `reader-first` is a placeholder.
3. **Home repo.** Three of the skills are in `claude-private`; `write-rule` is in this repo.
4. **Load moment.** The wording of the line in `CLAUDE.md`, and whether it replaces the pending rule.
5. **Which rules move.** The inventory marks some as related. A related rule may stay where it is.
6. **Tickets.** The ticket rules live in the memory of a work project. Decide whether they stay there.

## Steps

1. Audit the pending rule with the `write-rule` skill loaded.
2. Re-read the three skills and correct the inventory. Its line numbers are from 2026-12-08.
3. Write the new skill and link it into `~/.claude/skills/`, then add its load line in `CLAUDE.md`.
4. Move one reason at a time: copy it to the new skill in one commit, remove the old copy in the next.
5. Grep each moved rule's name in the rule files and in project memory, and fix every pointer.
6. Check the size: the new skill stays near forty lines, and each old skill ends up shorter.

Step 3 may be more than one commit (Hana, 2026-12-30). It was "in one commit" before. The skill
and the load line can sit in two repos, and the files under `claude/` are live, so a load line
saved before the skill is linked names a skill no session can load.

## Inventory

Each line is one reason and the places that state it. A number is a line in that skill's
`SKILL.md`, or in `CLAUDE.md`.

- **Only what the reader acts on**: `write-doc` 20; `slack-reply` 289, 308, 317, 356; `CLAUDE.md` 27.
- **The outcome comes first**: `slack-reply` 30, 35; `write-doc` 27.
- **Name it as the reader sees or searches it**: `write-doc` 28; `clear-zh-tw` 60; `slack-reply` 339, 344.
- **A place the reader can open is a link**: `write-doc` 29; `slack-reply` 99, 104.
- **Say what to do**: `write-doc` 21; related: `slack-reply` 393.
- **Say what was observed**: `clear-zh-tw` 70; related: `slack-reply` 152.
- **Write for the least technical reader**: `clear-zh-tw` 78.

Five notes on reading it:

- **Stays in `CLAUDE.md`**: `THE READER HOLDS NONE OF YOUR SOURCES` (Hana, 2026-12-30).
- **Added 2026-12-22**: one pending rule whose home is decided here.
  "Show what each claim rests on, with the draft" in `slack-reply` step 8 joins "Say what was observed".
- **Related**: a rule with a neighbouring reason. It may turn out to be a different rule.
- **Not written anywhere**: a label keeps one language through a message. One case so far.
- **How it was made**: from the rule leads, not from every sentence. Step 2 exists for that.

Why the pending rule stays: on 2026-12-22 it was to join "Name it as the reader sees or searches
it", as both are about names. It also covers a terminal reply to Hana, and the new skill is not
loaded for one.

The one case for the unwritten rule: 「創建帳號」 stood next to 「Change Password」 in a draft.

Sizes on 2026-12-08: `write-doc` has 113 lines, `slack-reply` 505 and `clear-zh-tw` 151.
