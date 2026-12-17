---
name: task
description: Plan, then implement a feature, bug fix or other code change test-first, to the engineering standards, finishing with the definition-of-done checks and a commit. Use for any change to code in a project that follows these standards.
argument-hint: "[what you want]"
---

# Task

Task: $ARGUMENTS

Follow the project's `AGENTS.md` (or `CLAUDE.md`) for its commands, rules and branch strategy. Where it is silent, use the steps below.

## 1. Plan

Give a short plan: the behaviour to add or change, the files you'll touch, and the tests that will prove it. If the change touches data, authentication, external services, new network calls, permissions, dependencies, cryptography or a breaking API change, stop and ask before building. For data, auth or external services, include a brief threat model (assets, entry points, what could go wrong).

## 2. Test-first cycles

For each small behaviour:

1. Write the failing test.
2. Run it and see it fail for the right reason (not a compile error or a wrong fixture).
3. Write the minimum code to pass it.
4. Run the full suite.
5. Refactor while green.
6. Update any docs, README or ADRs the change affects, so they go in the same commit.
7. Commit the test, the code and the docs together (see `house-rules`). If no one is reviewing your steps as you go, commit on an `agent/<topic>` branch and finish with a PR instead of on `main` (`house-rules` → Branching).

For a bug, the first test reproduces it. Test the code you write or substantially rewrite; don't build fakes around old code you only call. Keep logic out of I/O, UI and SDK code, and put the outside world behind thin interfaces so it can be faked. Where something can only be checked by hand (a device, a UI), isolate it in a minimal adapter and say what to check.

Never delete or weaken a test to make it pass. If a test is wrong, say why and ask.

## 3. Definition of done

Before saying it's done, run and report:

- the full test suite;
- lint, type checks and static analysis, warnings as errors;
- the dependency audit, if dependencies, lockfiles or package sources changed;
- the secret scan, unless the `pre-commit` hook is active and ran on every commit in this task;
- a review of the diff against the secure development rules in `house-rules`, citing the OWASP or NCSC item for any change in that area;
- confirm that docs, README and ADRs went in with the changes that affected them (check this inline; run the `docs-sync` agent only when asked, or before a PR or release).

No unrelated changes. Nothing left uncommitted.

## 4. Summary

Say what changed, why, the test evidence (that the tests came first), what still needs a manual check, and any risks.
