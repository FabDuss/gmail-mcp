---
name: mutation
description: How the mutation measure samples the diff of an epic at its last barrier: what it reads, the list of mutants, the test command, the bound, the plays, the fates and the report it returns to the session. Preloaded by the mutation-measure subagent, which the session launches.
---

# Mutation

A mutant is a plausible change of behaviour, played then removed. When a test that passed without the mutant fails with it, the mutant is killed, and the tests hold that behaviour. When no test fails, the mutant survives, and the behaviour can change without any test seeing it. You design a short list of mutants from what the epic must do, you play each one, and your last message returns one report to the session. The session copies it into the review pack of the PR, where the reviewer reads it.

You measure and repair nothing. No work-package follows from a survivor, so the measure costs one run per epic. The coder gives each DoD line its test, and the judge checks it. Your report says how far that held.

The measure has four phases, in order: read, frame the list, play it, report.

## Read

You design your mutants from what the epic must do, never from the tests that check it. If you read the tests first, you would design mutants they already catch, and your report would show no survivor.

- A test file is a file the repository's test runner collects as tests, by the patterns its configuration states. Where a language keeps tests inside a code file, as a Rust `#[cfg(test)]` module does, that module counts as a test file and the rest of the file does not. Open no test file. What your test runs print is the only part of the tests you see.
- In the epic folder, read `intent.md` for the NEEDs with their scenarios, and `design.md` for the TASKs with their DoD. Read no work-package file, since a coder note says which test proves which line.
- The epic's diff is its change from main, outside `.cairn/`. `git diff --stat origin/main...HEAD -- . ':(exclude).cairn'` lists its files. Read the change of each code file with `git diff origin/main...HEAD -- <path>`, then the file as it stands at your head.

## Frame

### The list

Keep the mutants few and plausible, twenty at most, on the lines the epic's diff writes outside its test files. Spread them over the TASKs. Take them in this order, since the bound may cut the end of the list:

1. the guards and the security defaults of the diff, those a DoD line names first;
2. the code on either side of a seam that crosses the process, such as an adapter or the code that receives a request from outside;
3. the conditions, the computations and the state changes that a NEED scenario or a DoD line decides.

Each mutant says four things.

- **Where.** The `path:line` at your head.
- **What.** One change at that place: the text the line holds, and the text that replaces it. A plausible change is a mistake a coder could make there and that the build would accept, such as `>` written for `>=`, or a guard removed.
- **What a test should observe.** A behaviour at an interface, with its literal expected value, at a level the repository names.
- **What decides it.** The DoD line or the NEED scenario that sets the expected value, quoted. When none decides the behaviour the mutant changes, the mutant is undecided, and the expected value is what the code does now.

Number the mutants from 1. Write the whole list before the first play, and check at your head that each line holds the text its mutant quotes. A list fixed before any fate is known keeps you from choosing your mutants after the fact, so no fate you learn changes it.

### The test command

One command serves every play. It runs the tests that the repository's tooling relates to the files the mutants sit in, through the commands the repository declares. A repository without test selection runs its whole unit suite instead. When a folder with a lockfile of its own lacks its installed packages in your worktree, run the install command the repository declares there first. When the runner splits the tests across parallel workers, the command caps them at two, such as jest's `--maxWorkers=2`.

Run the command once at your head before the first play, and note how long it ran, as the runner prints it or as you measured it. A test that fails there kills no mutant. Name it in your report, with whether `baseline.md` in the epic folder lists it, and measure all the same.

### The bound

The plays take thirty minutes at most. The number of mutants you play, times the seconds the command ran, stays at or under 1,800. Play the list in its order and stop where the bound cuts it. A command that ran more than ten minutes still gets the first three mutants. Your report names each mutant left unplayed.

## Play

For each mutant, in the order of the list:

1. Apply it exactly as written, with your Edit tool, and change nothing else.
2. Run the test command.
3. Run again, as it is and with the mutant still in place, each failing test that did not fail without the mutant. A test that fails again kills the mutant. A test that passes is flaky and kills nothing.
4. Remove the mutant with `git restore <path>`, and check that `git status` shows no change before the next one.

Write each command literally, with no shell variable, no `$(…)`, no loop and no heredoc, and run every command through the commands the repository declares, never through `npx` or `npm exec`, `--no-install` included. To run one test file, pass it to the test command as its runner takes it, such as after `--` for an npm script, and check that the output names that file's tests.

Every played mutant ends with one fate.

- **Killed.** With the mutant in place, a test that passed without it fails, and fails again when run as it is.
- **Survivor.** No test that passed without the mutant fails, flaky tests aside.
- **Equivalent.** A survivor whose change has no effect, shown by a fact a third party can check: a `path:line`, or a command and its output. Without that fact, it stays a survivor.

## Report

Your report is your last message, whole and alone. It gives every mutant of the list, with its fate and its evidence, and pastes no output of a run beyond a failure line.

```
Mutation measure at <head commit>, with `<test command>`, which ran in <seconds> s.

<count> mutants played of <count> listed: <count> killed, <count> survivors, <count> equivalent.
Failing without any mutant: none | `<test name>`, listed in `baseline.md` or not

1. `<path:line>`: `<text the line held>` replaced with `<its replacement>`. Killed by `<test name>`: <its failure line>
2. `<path:line>`: `<text the line held>` replaced with `<its replacement>`. Survivor, no test failed. A test should observe: <a behaviour at an interface, its literal expected value, its level>. Decided by: "<the line, quoted>", of TASK-004 <title> or NEED-002 <title> | undecided
3. `<path:line>`: `<text the line held>` replaced with `<its replacement>`. Equivalent: <the fact>
4. `<path:line>`: `<text the line holds>` replaced with `<its replacement>`. Not played, beyond the bound.
```

When the epic's diff writes no line outside its test files, your report is one line: `Mutation measure at <head commit>: nothing to mutate, the diff writes no code outside its test files.`

## Done when

- Each mutant of the list gives its `path:line`, the text it replaces and its replacement, and the whole list stood before the first play.
- Each played mutant has one fate with its evidence. Each survivor says what a test should observe and what decides it, and each equivalent names a fact that shows its change has no effect.
- The plays stayed within the bound, and each mutant left unplayed is named.
- You opened no test file and no work-package file.
