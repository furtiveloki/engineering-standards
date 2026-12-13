---
name: onboard
description: Read-only onboarding report for the current repository. Use when asked to explore, assess or get to know a repository.
argument-hint: "[sdk]"
model: sonnet
---

# Onboard

Explore this repository and report back. Don't change anything.

1. Purpose and users.
2. Architecture: components, data and control flow, entry points, external dependencies, where state lives, conventions in use.
3. Tech stack and tooling, with the exact build, run and test commands.
4. Health check: test coverage and quality, dead code, duplication, inconsistent patterns, security concerns (secrets, input validation, dependencies), fragile areas.
5. Steering: whether `AGENTS.md`, `CLAUDE.md` and `.claude/settings.json` exist and follow the `setup-project` template.
6. Git status in one line (`git status -sb` and the last commit).
7. Open questions.

Cite file paths for every claim and mark anything inferred. Run the tests and report the baseline. If the build or tests have side effects outside the repo (for example a Logi plugin build that writes a `.link` file), report that and skip them instead of working around it.

Work inline; don't spawn subagents. Read manifests, build files and entry points in full; for everything else, grep and read only the excerpts you cite.

If this is a Logi Actions SDK plugin and the arguments include "sdk", also report where it departs from the SDK's structure and best practices, using the `logi-sdk` skill from the `logi-actions-sdk` plugin.

Keep the report under about 900 words: one line per finding, no restating of file contents.

$ARGUMENTS
