---
name: house-rules
description: The detailed engineering house rules - commit messages, branching, Markdown, GitHub Actions workflows, secure development (OWASP and NCSC), testing scope and what to ask before doing. Use when writing a commit message, a Markdown file or a workflow, reviewing a diff, or checking whether something needs approval first.
---

# House rules

A project's `AGENTS.md` wins where it says something different.

## Commits

- Conventional Commits: `type(scope): description`, imperative mood. Types: `feat`, `fix`, `refactor`, `test`, `docs`, `chore`, `build`, `ci`. `!` after the scope, or a `BREAKING CHANGE:` footer, for breaking changes.
- A body whenever the why isn't obvious: the reason, the constraint or the alternative rejected. The diff already shows the what.
- One logical change per commit, with the build and tests green, so any commit can be reverted on its own. A failing test and its fix go in the same commit.
- Never leave work uncommitted at the end of a task. Never force-push or rewrite published history without asking.

## Branching

Where work goes depends on whether a person is reviewing it as it happens.

- **A person is present** (they write the code, or watch a Claude session step by step and can stop it): trunk-based. Commit to `main`. No branches or worktrees unless agreed first.
- **No one is reviewing each step** (background or cloud sessions, scheduled tasks, loops, the Claude GitHub app, subagents that edit code in parallel): isolate the work.
  - Create a short-lived branch named `agent/<topic>` from the latest `main`. When working locally, use a separate git worktree, so the person's working copy is never touched.
  - Commit there with the same rules as on `main`: small commits, tests green, Conventional Commits.
  - Push the branch and open a PR that says what changed, why, the test evidence and what still needs a manual check. Then stop.
  - Never merge your own PR, approve it, or push to `main`. A person reviews and merges, keeping history linear (squash or fast-forward).
  - Delete the branch and worktree once the PR is merged or closed.
- **Read-only agents** (reviewers, researchers, report writers) need no branch: they change nothing.
- **A fork with its own branch strategy** keeps it; its `AGENTS.md` describes it under "Branch strategy", and agents follow that instead.
- Committing is not pushing: each push to `main` needs its own go-ahead unless the project says otherwise.

## Markdown

Every Markdown file must pass `rumdl check .` (config `.markdownlint.json`, line length off). The rules that get hit:

- A blank line before and after every heading, list and fenced code block (MD022, MD031, MD032).
- No bare URLs: `[text](url)` or `<url>` (MD034).
- Generic types such as `List<T>` in backticks in prose, or they read as HTML (MD033).
- Ordered lists that increment: `1.`, `2.`, `3.` (MD029).
- No trailing spaces, except exactly two for a deliberate line break (MD009).
- One top-level heading, first (MD041); files ending in one newline (MD047).

## GitHub Actions

- Pin every action to a full commit SHA, with the version in a comment (`uses: actions/checkout@<sha> # v7.0.1`). Let Dependabot raise the bumps.
- Always a top-level `permissions:` block, defaulting to `contents: read`.
- Grant wider scopes (`contents: write`, `pull-requests: write`) only on the job that needs them. A job-level block replaces the top-level one for that job rather than adding to it.
- Check what an action needs before granting a scope. Inline PR annotations come from the job log and need none; only actions that comment, review, label or merge need `pull-requests: write`.
- `persist-credentials: false` on checkout unless a later step pushes.
- Pin tool versions the action installs, too: a new release can fail CI on files nobody changed.

## Secure development

Follow the OWASP Top 10 and the NCSC secure development principles, and cite the item when a change touches that area (for example "OWASP A03 Injection").

- No secrets, tokens, keys or personal data in code, history, logs or error messages. Found one? Stop and say so: it needs rotating.
- Treat all external input as untrusted: validate at the boundary, prefer allow-lists, use parameterised and safe APIs, never build commands, paths or queries from strings.
- Least privilege for code, tokens and CI.
- Fail safe, and don't leak internals in errors.
- Test abuse cases as well as the happy path: malformed input, boundary values, unauthorised access.
- Don't write your own cryptography or authentication.
- For a feature that handles data, authentication or external services, write a brief threat model (assets, entry points, what could go wrong), proportionate to the risk, and agree it before building.
- New dependencies: ask first, stating why it's needed, its licence, maintenance status and known vulnerabilities. Pin versions. Prefer the standard library or the SDK.

## Testing scope

- Test first for new logic and bug fixes.
- Test the code you write or substantially rewrite. Don't build fakes around old code you only call: that's a separate, agreed task.
- Before refactoring untested code, add characterisation tests.
- Never delete or weaken a test to make it pass.

## Code

- Follow existing patterns, and flag a deviation rather than introducing a new one silently.
- Small, single-purpose functions; no speculative abstraction.
- Helper code with no callers yet may be a deliberate toolkit: don't call it dead or delete it without asking.
- Update docs, README and ADRs when behaviour or architecture changes.

## Architecture decision records

- Write an ADR only for a decision that is hard to reverse, or that was chosen over a real alternative (a merge strategy, a dependency, a storage format, a design kept despite a proposal to change it). Routine choices need none.
- One page, in `docs/adr/NNNN-short-title.md`, numbered in order, from `setup-project/templates/adr-template.md`: context, options, decision, consequences.
- Propose it with status Proposed, and agree it before marking it Accepted.
- Never rewrite an accepted ADR. To change a decision, write a new ADR and mark the old one "Superseded by" it.
- When a decision is recorded only in a memory, a chat or a commit message, suggest moving it into an ADR.

## Ask first

Breaking changes, schema or API changes, deleting code, new dependencies, authentication, cryptography, data storage, new network calls, and permission or scope changes.
