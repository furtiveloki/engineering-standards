---
description: Set up git, hooks, analysis, deny rules and CLAUDE.md to my standards
model: sonnet
---

Set this project up to my standards, in this order. Confirm before installing anything.

1. Secrets first: before anything is committed, scan the working tree for secrets (e.g. gitleaks detect --no-git; if this is already a repo, scan its history too). If anything is found, stop and tell me. Don't commit.
2. Git: if this isn't a repo, run git init, add a suitable .gitignore and commit the existing state as "chore: initial commit".
3. Tooling: a pre-commit secret scan (e.g. gitleaks), a commit-msg hook enforcing Conventional Commits, a dependency vulnerability audit command, static analysis with warnings as errors, and Claude Code deny rules for .env and credential files. Prefer a plain git commit-msg hook script; use commitlint only if the project already has Node tooling.
4. Create a brief project CLAUDE.md: overview and architecture, the exact build, test, lint and audit commands, and the conventions found in the codebase. Don't repeat my user-level standards.
5. Propose a prioritised refactoring roadmap in small reviewable steps, highest risk and value first. Wait for my approval before starting.
Verify each change once (one build, one hook test). Don't repeat builds to collect extra detail; read the warnings from the first build output.
