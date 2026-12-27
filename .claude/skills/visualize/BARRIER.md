# A barrier

The pilot asks to see a barrier: the observation of its NEEDs and, at the last barrier, the closing review. The page lays out the message the session put to them. It replaces nothing. The message stays whole in the conversation, and the pilot answers there.

## Read

Your prompt carries the session's message. Read the artifacts it cites at the epic head: the NEEDs that `plan.md` says the plan closes, their scenarios in the intent, the FACTs of the observation in the tree, and at the last barrier the entry that holds the closing items.

## Lay it out

The page is an explainer.

- **The conclusion.** How many NEEDs hold as observed by the session, how many wait on the pilot's observation, how many nobody can observe, and how many closing items wait on a decision.
- **One panel per NEED**, with the NEED's identifier as its panel ID, such as `{#NEED-003}`. It gives the scenario, given, when and then, what was observed, and each FACT it cites as a `@source` with the path of the tree and that FACT's lines, so that the pilot reads the FACT at its commit by hovering the citation. Copy the level as the message gives it: holds, observed by the session; for the pilot to observe; observable by nobody.
- **For a NEED the pilot must observe**, the steps of its scenario as `@steps`, each command to check out, install and start the epic head in its own fence, and what they should see as a task list.
- **At the last barrier**, the designed against delivered change of [CHANGE.md](CHANGE.md), then one panel per closing item, a draft or a proposal, with its identifier or a slug of its title as panel ID, what it is, and the session's recommendation. A proposal that changes the architecture gets its before and after.

A page holds up to four native diagrams. When the change and the proposals need more, give each further proposal a page of its own by CHANGE.md, linked from its panel.

## Done when

- Every NEED and every closing item of the message has its panel, with its identifier or slug as panel ID.
- Every FACT the page cites opens at the commit the observation names.
