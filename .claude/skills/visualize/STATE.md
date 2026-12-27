# A state

The pilot asks how something is built or how it works: a module, a path through the code, the data model, or the whole repository for an audit.

## Freeze what you read

Run `git rev-parse HEAD` in the clone before you read anything. Every source of the page cites that commit, and your last message gives it. The session's clone moves as runs land. When `git rev-parse HEAD` no longer prints your commit, read each file at your commit with `git show <commit>:<path>`.

## Choose the form

- A structure the pilot wants to explore takes a native diagram, of the type the archify skill's router gives: `architecture` for modules and their contracts, `sequence` for a call path, `dataflow` for where data goes, `lifecycle` for states, `erd` for a schema, `class` for types, `tree` for a layout. Trace it from the code as the archify skill's repository-backed authoring says, and deliver it with `--repo-root`, so that each element opens its source lines.
- An audit question that asks for reasons, such as where a module is too shallow or which modules a rule crosses, takes an explainer. Its conclusion comes first, then one panel per finding, each with its diagram or its source excerpt.

In an epic, start from what the epic already knows: the FACTs of its tree, the Modules and the Impact of `design.md`, and the terms of `CONTEXT.md`, which name the nodes wherever a term exists. A FACT you reuse is checked at your commit, as facts would check it.

## An architecture critique

When your prompt hands you an architecture critique, from the session's entry or from the prompt itself, each proposal is a change. Draw each one by [CHANGE.md](CHANGE.md), with one panel per proposal and the proposal's title as its panel title. Leave out the candidates the critique rejected, as the session does.

## Done when

- Every element and every claim of the page cites a source at your commit, or a FACT that does.
- An unknown the code leaves open shows as unknown on the element it concerns.
