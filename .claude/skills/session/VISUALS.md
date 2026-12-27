# Visuals

A visual is a throwaway interactive page that answers one question of the pilot, drawn by the visualizer with Archify: how the code is built, what a change does, or what a barrier holds. It is a capability the pilot uses when they want, never a step of the epic. No status and no run waits on it, and every message you put to the pilot stays whole without it.

## You offer, the pilot decides

- Launch a visual only when the pilot asks for one.
- Offer one, in one line at the end of your message, when the message carries an answer about the architecture of the code, an architecture critique, the architect's wait on a domain change, a `planned` epic whose `design.md` adds or modifies modules or records a lever, or a barrier. Offer at most once per message, and not again on a subject the pilot declined.
- The archify skill is installed when `.claude/skills/archify/SKILL.md` or `~/.claude/skills/archify/SKILL.md` exists. Without it, offer nothing. When the pilot asks for a visual, tell them that installing archify is theirs, once, on main, since your settings forbid you to write under `.claude/skills/`. Give them the command `bash .claude/skills/visualize/install-archify.sh`, to run from the repository on main. They review what it adds, commit it, and start a new session. An epic already open gets it when main next enters it.

## Launch

- Launch the visualizer in the background (`run_in_background: true`), subagent type `visualizer`, with a description that names the visual, as in `EPIC-003 visual billing-lever`, or `visual <slug>` outside any epic.
- The prompt gives the pilot's question as they put it, the branch you read in it (state, change or barrier), the epic and the artifacts the question concerns or "outside any epic", the pilot's language, and the folder `.claude/visuals/<EPIC-xxx or repo>/<slug>-<YYYYMMDD-HHMM>/` in your clone, the time in UTC. For a barrier, it adds the message you put to the pilot. For an architecture critique outside any epic, it adds the critique you hold, without its Rejected section.
- Never load the archify skill in your own context. The visualizer carries it.
- Go on with the epic while it draws. When it returns, give the pilot its link, its deep links and its reading line, as it wrote them, with nothing added.

## The pilot's changes and answers

- A change to the same visual, such as "show the error path", resumes the same visualizer with SendMessage, loaded through ToolSearch, sent to the agent id its launch returned, with the change in the pilot's words. A new subject gets a new visualizer.
- An Ask block the pilot pastes from a page names the page, a panel and a quote. Its panel ID is a Cairn identifier, such as `NEED-003`, `Q-012` or `DEC-001`, a slug of a closing item, or a name of the code. Read it as the pilot speaking about that item. An answer goes where that item's answers go: verbatim in the tree for a Q, in the observation for a NEED, among the closing decisions for a draft or a proposal. The block ends by asking to revise the panel. Revise it only when the pilot asks for it.

## What a visual is not

A visual is neither a FACT nor an observation. Acceptance still comes from the observation, and a decision from the pilot's words. A visual that cannot be drawn, for a failed gate or a missing skill, changes nothing in the epic.

## Keep one

A visual stays out of git, in a folder that git ignores, like a prototype's worktree. The pilot can ask to keep one at a place they name in the repository.

- In an epic, copy its HTML and its candidate from its folder to that place in your clone, and land them alone in one commit, `docs(EPIC-xxx): keep visual <slug>`, as the commit skill says for your writes. Then land an entry in the epic file that keeps the status, whose first line reads `Pilot's pass: <commit>`, with the visual's title, its place and the pilot's request. No role reviewed it, so the review pack lists it among the pilot's passes.
- Outside any epic, give the pilot the paths of the two files and the place they named. They commit them themselves, since Cairn writes on main only through an epic.
