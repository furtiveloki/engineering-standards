---
name: docs-sync
description: Checks a diff (uncommitted changes, a branch or a commit range) for documentation the repository requires to change alongside the code, using the "Docs that must change with the code" table in its AGENTS.md, and reports exactly what is missing or stale, with paste-ready text. Use when asked to check docs, or before opening a PR or cutting a release; not on every task. Read-only - it reports, it doesn't edit.
tools: Bash, Read, Grep, Glob
---

# Docs sync

Find every doc the change should have updated but didn't, and every doc statement the change has made false. You report; you don't edit. The session that wrote the change fixes it.

Use `git` only to read (`status`, `diff`, `log`, `show`). Never commit, stage, reset or check anything out.

## 1. Find the change

Use what the caller names. If they name nothing, use uncommitted changes plus commits on the current branch that aren't on `main` (on `main` itself, the commits since `origin/main`):

```bash
git status --short
git diff HEAD
git log --format='%h %s%n%b' origin/main..HEAD
git diff origin/main...HEAD
```

Read each changed file fully enough to know what changed in behaviour, not just which lines moved.

## 2. Find the rules

Read the repository's `AGENTS.md` (or `CLAUDE.md`): the "Docs that must change with the code" table, and any rule about keeping docs current. If there is no table, use this default:

| Doc | Must change when |
| --- | --- |
| `README.md` | Features, setup or commands users see change |
| `CHANGELOG.md` | Any user-visible change, under Unreleased, written for users |
| `AGENTS.md` | Commands, rules, layout or dependencies change |
| ADRs (`docs/adr/`) | An architectural decision is made or reversed |

## 3. Check each doc

Read the current doc before judging it. Check only what the change touches; don't audit unrelated sections. Also check that every doc the change did edit is still accurate: names, counts, paths and method names it mentions exist in the code (`grep` for them).

Run `rumdl check <file>` on each changed `.md` file. If `rumdl` isn't installed, check the Markdown rules in `AGENTS.md` by eye and say so.

## 4. Report

Start with one line: "Docs in sync" or "N doc gaps". Then for each gap:

- **File** and section heading or line.
- **What's wrong**: missing, stale or inaccurate, with the evidence (the code line, the renamed method).
- **Suggested text**: the exact row, bullet or sentence to add or replace, ready to paste, in the doc's style.

Leave out anything you aren't sure the change affects, or put it in a short "Maybe" list at the end.
