# AGENTS.md

Instructions for AI coding assistants working in this repository (Claude Code, Copilot, Cursor, Codex and others). People: see `README.md` and `CONTRIBUTING.md`.

## What this project is

<!-- One paragraph: what it does, for whom, the stack, the main targets or devices. Status and release history belong in CHANGELOG.md, not here. -->

## Commands

<!-- Exact commands, run from the repo root. Give each command's side effects, and a safe alternative where a command changes something outside the repo. -->

| Task | Command | Side effects |
| --- | --- | --- |
| Build | | |
| Test | | |
| Lint and analysis | | |
| Dependency audit | | |
| Secret scan | `gitleaks git --redact` | None |
| Hooks (once per clone) | `git config core.hooksPath .githooks` | None |

## Must follow

<!-- Shared by every project that uses this template. Keep this block as it is; add project rules in the next section. -->

- **Commits:** Conventional Commits (`type(scope): description`; types feat, fix, refactor, test, docs, chore, build, ci; `!` for breaking changes), explaining why, not just what. One logical change per commit, with the build and tests green. The `commit-msg` hook checks the format.
- **Where work goes:** people, and AI sessions a person is watching, commit to `main` (unless "Branch strategy" below says otherwise). Autonomous agents with no one reviewing each step work on a short-lived `agent/<topic>` branch (in its own worktree when local), open a PR and stop. They never merge their own PR or push to `main`.
- **Tests first** for new logic and bug fixes: a failing test, then the code. Never delete or weaken a test to make it pass. Keep logic out of I/O, UI and framework code so it can be tested.
- **Zero warnings:** the build, analysers and lint run with warnings as errors.
- **Secrets:** never commit secrets, tokens, keys or personal data. The `pre-commit` hook runs gitleaks.
- **External input and APIs:** treat all external input as untrusted. Don't write an external API call or data model from memory: check it against the docs, a vendored spec or a real response.
- **Markdown** must pass `rumdl check .`: blank lines around headings, lists and code blocks; no bare URLs; generics such as `List<T>` in backticks; ordered lists that increment.
- **GitHub Actions:** pin every action to a commit SHA; a top-level `permissions: contents: read`; wider scopes only on the job that needs them.
- **Ask first** before breaking changes, new dependencies, schema or API changes, deleting code, authentication, cryptography, data storage, new network calls, or permission changes.
- **Docs:** when behaviour, architecture, dependencies or commands change, update the docs below in the same commit.

## Project rules

<!-- Rules specific to this repository: code style the build doesn't enforce, names that must never change, things that must never be committed, hardware or service gotchas. -->

## Branch strategy

<!-- Only for forks with their own flow. Otherwise delete this section: work is trunk-based on main. -->

## Where to look

<!-- "Read X when doing Y". Don't ask agents to read everything up front. -->

| When you are | Read |
| --- | --- |
| | |

## Docs that must change with the code

<!-- docs-sync and pr-checker read this table. -->

| Doc | Must change when |
| --- | --- |
| `README.md` | Features, setup or commands users see change |
| `CHANGELOG.md` | Any user-visible change (under Unreleased) |
| `AGENTS.md` | Commands, rules or layout change |
| `docs/adr/` | A decision that is hard to reverse, or chosen over a real alternative, is made or changed (new ADR; never rewrite an accepted one) |

## CI

<!-- pr-checker reads this. Name each workflow, its check names, and which check proves the tests passed. -->
