---
name: refactor
description: Behaviour-preserving refactor, with characterisation tests added first. Use when restructuring, renaming, extracting or simplifying code without changing what it does.
argument-hint: "[area or goal]"
---

# Refactor

Refactor: $ARGUMENTS

1. Don't change behaviour. Keep refactoring separate from feature work.
2. If the area lacks tests, add characterisation tests that pin down its current behaviour, including odd behaviour, and confirm they pass before changing anything.
3. Refactor in small steps, running the full suite after each and committing each green step (`refactor(scope): ...`).
4. Stop and ask if a step would change observable behaviour, a public API or a stored format.
5. Don't delete code that looks unused without asking: helper code without callers may be deliberate.
6. Finish with the definition-of-done checks from the `task` skill.
