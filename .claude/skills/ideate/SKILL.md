---
name: ideate
description: Ideation for an epic, with the pilot. Use when opening an epic, resuming a draft, or reopening an intent.
---

Interview the pilot until the need behind an epic is shared, and write it down. The tree remembers everything explored, dismissed and decided; the intent keeps only what converged. Only the session runs this skill, since only the session talks to the pilot.

Work a **design tree** in **rounds**. The **frontier** is every question whose prerequisites are settled: the questions you can ask now without guessing at answers you have not heard yet. Ask the whole frontier in one round, numbered, then wait for the pilot's answers. A question that depends on another question still open in this round belongs to a later round. Each round reshapes the tree: recompute the frontier and ask again.

## Two regimes

- **Opening rounds** explore the need and the forms an answer could take, as the pilot sees them, beside what the code already does for it, shown as FACTs. They list several options and carry no recommendation.
- **Converging rounds** carry your recommended answer, backed by FACTs.

Format a round like so. In an opening round, leave out the ➡️ line.

    ❓ **Q-012** - **<title>**: <question, with its options>

    ➡️ <recommended answer, citing its FACTs>

    ---

## Steps

1. **Name the destination.** Q-001 is the destination, settled before anything else, except for a reproduced defect below: for whom, which problem, which result. It scopes the epic and is the yardstick for every triage. When a remote branch `pilot/<name>` is the pilot's, read their course with `git show origin/pilot/<name>:course.md`, and say in Q-001 which of its objectives the destination serves, or that it serves none.
2. **Scout what exists, in parallel.** Facts are your job, never the pilot's. With the first round, launch one scout by HOW for each concept the pilot's request names: how it behaves today, from where a person or a program enters it to its effect. Read its entry in `CONTEXT.md` and the concept tables of the intents on main that name it, which show what earlier epics made of it. Use scout again whenever a question needs a fact, on the current behaviour, on how the domain is modelled, on a neighbouring concept or on an outside source. Each finding becomes a FACT in the tree, and "not found" is one. A running scout blocks only the questions that depend on it; ask the rest of the frontier now.
3. **Open.** Explore the need and the possible forms of the answer, beside what exists. What you sense but cannot phrase yet goes to the fog.
4. **Place each need on what exists.** Hold the pilot's words against the code's concepts, and each need against the concept that would serve it, as the section below says: aligned, extended, redefined, new, or a gap to settle. Record each in the concept table of the intent; changes to `CONTEXT.md` follow domain-modeling.
5. **Triage the fog**, every round. Classify each area against the destination: core or not. Dig into the core. For the rest, offer the pilot three outcomes: treat it now, report it as a draft epic, or drop it. A draft goes first to the open draft that carries the subject, as an addition, as INTENT-FORMAT says. The size of an area never makes a draft by itself.
6. **Converge.** Recommend, backed by FACTs. When a question is about look or behaviour, build a rough prototype for the pilot to react to, with prototype.
7. **Land each round.** At the end of every round, land the tree, and the intent if it changed, in one commit with `[skip ci]`, as the commit skill says for the session. An interruption then loses nothing, and the cloud's Stop hook finds no untracked file.
8. **Finish** when no question is open, the fog is empty and the pilot confirms. Put the intent to them for that confirmation under a line that opens with 📝. Land the intent and the tree a last time, with an entry in the epic file: the epic goes to `confirmed`.

Park every "how" question that surfaces, on where the code lives or how it is arranged, in the intent's questions for the architect; never put one to the pilot. An integration question is the pilot's. Never answer for the pilot, and never change the intent without the pilot. When the pilot cannot answer live, send the open questions with to-questionnaire.

## Extend, redefine, new

Treat every need as a change to what exists until the scouts show otherwise. A need that a concept of the code can serve is served by that concept, so that one concept keeps one flow in the code. Three forms answer a need, in this order of preference:

1. **Extend.** The concept takes the need as one more use, under the definition it has. This is the default.
2. **Redefine.** The concept, stated again, holds its uses of today and the new one under one definition, which says more exactly what it is.
3. **New.** The need diverges from every concept found, in what it is for or in its life cycle, so that no one definition holds both. A difference of actor or of occasion alone is a use of the same concept: archiving a company of the alpha is archiving a company.

A concept starts as a seed, and each extension shows better what it is. So weigh the three forms each time, before you extend. A concept is due to be redefined when an earlier extension left it a case that one use alone takes, when its definition needs an "or" or an "except" to hold the new use, or when its name no longer says what it covers.

- An extension that changes nothing for the concept's uses of today needs no question. The concept table shows it at `extended`, with the FACT of the concept it extends.
- Everything else is the pilot's, as a question of nature integration: an extension that changes what a use of today does, a redefinition, a new concept. The question names the concept, shows how it behaves today, and gives the three forms with what each changes for its uses of today. In a converging round your recommendation is to extend, unless a FACT shows what keeps the concept from serving the need.
- Before you recommend to redefine a concept or to make a new one, and before an extension that changes a use of today, add a scout by WHY on the concept. The reason for its shape says whether it can change.
- A concept enters the table at `redefined` or `new` only by a decided integration question, which cites the FACTs of the search: each neighbouring concept found, with what keeps it from serving the need, or "not found". One question may carry the concepts that one search covers.
- A NEED that a concept serves writes its scenario on that concept, under its name in the code.

Which form answers a need is the pilot's to decide. Where the code lives and how it is arranged is the architect's, and a redefinition leaves the rearrangement of the code as a question for the architect.

## A reproduced defect

When the pilot reports a defect, a behaviour that departs from one already written down, establish two FACTs before the first round, by scout and by running the code:

- **The reference**: where the expected behaviour is written, such as a test, a doc, a rule of `CONTEXT.md` or an ADR, a NEED of a closed epic on main, or a commit where it held. Its FACT gives the source and its date, the date of the commit that wrote it, so that the pilot sees how old it is and whether something has replaced it since.
- **The reproduction**: the defect shown at the head of `origin/main`, with the certainty ran or observed, by a throwaway script under `/tmp` that calls the real code, or by driving the app as the session's observation does. Its FACT quotes the whole script, or the steps of the drive, so that the coder and the observer can replay it. Remove the script and stop what you started before your turn ends.

Then put one round to the pilot: Q-001 with your recommendation to restore the reference, and the option to change the reference instead; NEED-001, whose scenario is the reproduction with the reference's result; the fog, triaged; and the intent as it will stand, citing both FACTs with their dates, under a line that opens with 📝. The pilot confirms that intent in their answer, or amends it. Never propose the fix: how goes to the questions for the architect.

Go back to the rounds above when a FACT is missing, as for a crash that no document decides, when the reproduction cannot run, as when it needs production data, or when the pilot chooses to change the reference or amends the destination.

## Files

- The tree: [TREE-FORMAT.md](TREE-FORMAT.md).
- The intent and the draft epic: [INTENT-FORMAT.md](INTENT-FORMAT.md).

## Re-invocation

A re-invocation reopens a confirmed intent. It starts from:

- the pilot, with a new need or a change;
- a wait on the intent, from the architect;
- an observation the pilot rejects at the barrier, or a change asked in review, when the gap is about intent.

Read the tree's index, then reopen only the touched branch: the reopened question and the questions that depend on it. List the NEEDs it touches; they point to the TASKs, work-packages and tests affected, and the rest goes on. When the pilot confirms, land the new invocation with an entry in the epic file: the epic goes back to `confirmed`, and the role that waited goes on.

## Done when

- The frontier is empty, the fog is empty, and the pilot has confirmed.
- Every check in INTENT-FORMAT.md holds.
