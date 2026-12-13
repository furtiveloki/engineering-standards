---
name: setup-project
description: Set a repository up to the engineering standards (git, hooks, analysis, deny rules, AGENTS.md and CLAUDE.md, contributor setup), or check an existing one against the template. Use only when asked to set up, bootstrap or check a project's setup.
argument-hint: "[check]"
disable-model-invocation: true
model: sonnet
---

# Set up a project

If the arguments include "check", don't change anything: compare the repository with steps 3 to 6 and the template, and report each difference with the fix.

Otherwise do these in order. Confirm before installing anything.

1. **Secrets first.** Before anything is committed, scan the working tree for secrets (`gitleaks dir . --redact`; if it's already a repo, scan its history too with `gitleaks git --redact`). If anything is found, stop and say so: it needs rotating. Don't commit.
2. **Git.** If this isn't a repo, run `git init`, add a suitable `.gitignore` (no secrets, build output or local config) and commit the existing state as `chore: initial commit`.
3. **Tooling.**
   - `.githooks/commit-msg` enforcing Conventional Commits and `.githooks/pre-commit` running `gitleaks git --pre-commit --staged --redact`; set `git config core.hooksPath .githooks`. Prefer these plain scripts; use commitlint only if the project already has Node tooling.
   - A dependency vulnerability audit command, static analysis with warnings as errors, and `rumdl` with a `.markdownlint.json` (`{"MD013": false}`).
4. **Steering files**, from `templates/` in this skill's folder:
   - `AGENTS.md` from `templates/AGENTS.md`. Fill every section from the codebase: exact commands with their side effects, conventions found, project facts. Keep the "Must follow" block as the template has it, adding project-specific rules below it. Add "Branch strategy" only for a fork with its own flow.
   - `CLAUDE.md` from `templates/CLAUDE.md`: a heading, then `@AGENTS.md` (Claude Code loads the file through that import; the heading keeps rumdl's MD041 happy).
   - `.claude/settings.json` from `templates/settings.json`. Keep the `logi-actions-sdk` entries only for Logi Actions SDK plugins.
   - In `CONTRIBUTING.md` (create it if missing), an "AI assistants" section from `templates/contributing-ai.md`.
   - `docs/adr/0000-template.md` from `templates/adr-template.md`, for decision records (see `house-rules`). Offer to turn decisions found only in memories or commit messages into the first ADRs.
   - The template enables `engineering-standards` for everyone who trusts the folder, so contributors get the same house rules, `task` loop and review agents.
5. **CI.** For GitHub, workflows follow `house-rules`: SHA-pinned actions, top-level `permissions: contents: read`, wider scopes per job only.
6. **Roadmap.** Propose a prioritised refactoring roadmap in small reviewable steps, highest risk and value first. Wait for approval before starting.

Verify each change once (one build, one hook test). Don't repeat builds to collect extra detail; read the warnings from the first build output. Commit each step separately with Conventional Commits.
