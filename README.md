# engineering-standards (private)

A private Claude Code plugin holding the engineering standards for furtiveloki projects as procedures. It sits beside the public [claude-plugins](https://github.com/furtiveloki/claude-plugins) repository.

## Contents

| Part | Kind | What it does |
| --- | --- | --- |
| `task` | Skill | Plans, then implements a change test-first, finishing with the definition-of-done checks |
| `refactor` | Skill | Behaviour-preserving refactor, characterisation tests first |
| `onboard` | Skill | Read-only report on a repository |
| `setup-project` | Skill (invoked by name only) | Sets a repository up to the standards from `templates/`, or checks one with `check` |
| `house-rules` | Skill | Commits, branching, Markdown, GitHub Actions, secure development, testing scope, ask-first list |
| `docs-sync` | Agent (read-only) | Finds docs a diff should have changed, using the project's `AGENTS.md` table |
| `pr-checker` | Agent (read-only) | Triages open PRs against the project's `AGENTS.md` rules |

## Install

Enable it in your **user** settings only. Never reference this marketplace from a repository's `.claude/settings.json`: the repository is private, so contributors couldn't install it, and the setting would reveal its name.

```text
/plugin marketplace add furtiveloki/engineering-standards
/plugin install engineering-standards@furtiveloki-private
```

## Contributing

- Run `git config core.hooksPath .githooks` once after cloning.
- Check changes with `claude plugin validate plugins/engineering-standards --strict` and `rumdl check .`.
- Keep the "Must follow" block in `skills/setup-project/templates/AGENTS.md` in step with `house-rules`: repositories copy it, and `setup-project check` compares against it.
