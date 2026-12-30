---
name: write-rule
description: How a rule of mine is proposed, placed, worded and changed — in the user CLAUDE.md, CLAUDE.work.md, a skill, or a project's CLAUDE.md. Load before proposing a new rule, and before adding, moving, merging, rewording, auditing or deleting one. Not for writing a whole new skill's procedure, and not for project docs.
---

# Write a rule

A rule is read by an agent that was not there when it was learned. It is worth its
place only if that agent would act wrongly without it.

## Before proposing

- **Is it durable and cross-project?** A correction that holds for one project goes in that project's `CLAUDE.md` or memory, never here.
- **Would a capable agent get this wrong without the rule?** If not, there is no rule to write.
- **Does a rule already cover it?** Grep the names and the key words in `CLAUDE.md`, `CLAUDE.work.md` and the skills. A case with the same reason changes the existing rule; it never becomes a second one.
- **Propose, never add.** Show the exact line and where it would go. It is written only on my word.

## Where it lives

| The rule is about | It lives in |
| :-- | :-- |
| every kind of work, or when to stop and wait for me | `claude/CLAUDE.md` |
| something that is wrong for the home laptop | `claude/CLAUDE.work.md` |
| one kind of work: code, docs, coordination, saving | that work's skill |

Three things follow from the table.

- A rule that says when to stop for me is never in a skill: a skill that was not loaded would drop the stop.
- A skill is loaded only if `CLAUDE.md` names it with a moment: "load X before Y". A new skill gets that line in the same change, and a skill of principles with no moment is never read.
- A skill is one file until a section is too long to read whole. Then the section moves to its own file and `SKILL.md` says when to read it.

A project's own rule goes in the project's `CLAUDE.md`. `claude/CLAUDE.md` is the home laptop's whole file by symlink; the work laptop imports it and then `CLAUDE.work.md`.

## How it is worded

- **Name, rule, reason.** `**THE NAME** – what to do. Reason: what it prevents.` The name is a sentence someone can quote.
- **The reason stays beside the rule.** It is what lets the reader judge an exception. It is one sentence about what went wrong, never a second file.
- **No number or name only the author knows.** "1 of 539" and a type's name make the reader ask what they are. Say what happened in plain words. A number stays only when it is a threshold the reader applies.
- **At most one example**, and the next case with the same reason replaces it.
- **Say what to do, not what is forbidden**, where both are possible.

## A pending rule

A pending rule is a candidate. An agent proposed it in the middle of other work, and I had it written down with `*(pending rule)*` after its name so it is not lost. Nobody has looked at it with a clear head yet.

- It is not a well-designed rule. Its wording, its place and whether it should exist are all open, and no other rule is built on it.
- It is settled by an audit: a fresh agent and I go through it in a talk that is about the rules and nothing else, with this skill loaded. It leaves the audit confirmed (the mark removed, often reworded, merged or moved) or deleted.
- An agent that meets one mid-work follows it where it plainly applies and says so; it never removes the mark itself.
- When I ask for a rule to be added as pending, add it as proposed, mark it, and leave the audit for later.

## Changing a rule

- **One change, one commit**, so any of them can be undone alone.
- **A wrong default is rewritten, never patched.** *(pending rule)* When a rule took the wrong case as the normal one, rewrite it from the right case; an exception added beside the old wording leaves the old case as the norm.
- **A move copies first, deletes second**: the new place in one commit, the removal in the next.
- **A reversal keeps its argument**: where the rule is, say why the old reading was right then and why it stopped being.
- **Fix what points at it.** Grep for the rule's name in the other rule files and in project memory, and update each pointer.
- **These files are live.** `~/.claude/` links into the repo, so a saved edit reaches every session on the machine before it is committed.
