# engineering-standards

A Claude Code plugin holding the engineering standards used across furtiveloki projects, as skills and agents. It sits beside [claude-plugins](https://github.com/furtiveloki/claude-plugins), which holds the Logi Actions SDK plugin.

## Contents

| Part | Kind | What it does |
| --- | --- | --- |
| `task` | Skill | Plans, then implements a change test-first, finishing with the definition-of-done checks |
| `refactor` | Skill | Behaviour-preserving refactor, characterisation tests first |
| `onboard` | Skill | Read-only report on a repository |
| `setup-project` | Skill (invoked by name only) | Sets a repository up to the standards from `templates/`, or checks one with `check` |
| `house-rules` | Skill | Commits, branching, Markdown, GitHub Actions, secure development, testing scope, ask-first list |
| `docs-sync` | Agent (read-only) | Finds docs a diff should have changed, using the project's `AGENTS.md` table |
| `pr-checker` | Agent (read-only) | Triages open PRs against the project's `AGENTS.md` rules; a plugin hook limits its shell to read-only `gh` commands |

## Install

Projects set up with `setup-project` offer it automatically: their `.claude/settings.json` lists this marketplace, and Claude Code offers to install it when you trust the folder. To install it yourself:

```text
/plugin marketplace add furtiveloki/engineering-standards
/plugin install engineering-standards@furtiveloki-standards
```

## Contributing

- Run `git config core.hooksPath .githooks` once after cloning.
- Check changes with `claude plugin validate plugins/engineering-standards --strict` and `rumdl check .`.
- Test the hook with `bash plugins/engineering-standards/hooks/pr-checker-guard.test.sh`.
- CI runs all of these, and scans the git history for secrets with gitleaks. Dependabot updates the pinned actions, but not the Claude Code, gitleaks or rumdl versions set in the workflows.
- Keep the "Must follow" block in `skills/setup-project/templates/AGENTS.md` in step with `house-rules`: repositories copy it, and `setup-project check` compares against it.

## Licence

[MIT](LICENSE).
