# A change

The pilot asks what a change does to the architecture, what it gains and what it loses: a lever or a wide change of `design.md`, the domain change of the architect's wait, a proposal of an architecture critique, or what the epic delivered against what was designed.

The page is an explainer. Its conclusion says in one sentence what moves and what it costs. Its panels hold the before and the after, then the gains and losses.

## The before

The before is the code where the change starts, traced as [STATE.md](STATE.md) says, with its sources. In an epic, it is the epic's base, `git merge-base origin/main HEAD`. Outside any epic, it is your frozen commit.

## The after

The after comes from where the change is written:

- **A design not yet built.** The Modules of `design.md`, reused, modified and new, with what a caller can ask of each. This after is a projection: the scope line says so, and the page cites `design.md` at your commit.
- **Code the epic landed.** The code at the epic head, traced as the before, with its sources.
- **A domain change.** The concepts and scenarios of the architect's wait, against the terms of `CONTEXT.md`, drawn as `erd` or `class`.
- **A critique proposal.** Its Modules line and its evidence.

Draw the after as the same diagram as the before, with the same IDs for what stays. Mark each element added, modified or removed with the `changes` argument of the explainer's diagram, such as `changes="billing:modified,ledger:added"`. When the pilot wants to explore the whole difference, deliver the before and the after as native `architecture` diagrams, run the archify skill's `compare architecture` on them, and link its page from the explainer.

## Designed against delivered

At the last barrier, or when the pilot asks, draw two afters: the projection from `design.md`, and the code at the epic head. Mark what the code adds, changes or leaves out against the projection. The pilot sees where the delivered code departs from the design.

## Gains and losses

Give one table, with a row per criterion and a column per option, copied from where the comparison is written:

- **A lever.** The DEC that records it, which compares the integrated form and the lever on the TASKs spared, the impact, the size of the interfaces, the time before the first observable plan and the reversibility, as codebase-design asks of the architect.
- **Another DEC.** The choice, and each rejected candidate with the reason it lost.
- **A critique proposal.** What it would make deeper, and its evidence.

Mark only the cells that decide, with `{good:…}`, `{caution:…}` or `{bad:…}`. A cell that no artifact fills reads "not written", so the pilot sees that no artifact gives that cost.

## Done when

- The before and the after share the IDs of what stays, and each element added, modified or removed is marked.
- A projection says so in the scope line.
- Every gain and every loss is copied from an artifact, and a missing one reads "not written".
