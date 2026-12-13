## AI assistants

- `AGENTS.md` holds the instructions for AI coding assistants, and `CLAUDE.md` points Claude Code at it. Most other assistants read `AGENTS.md` directly.
- Claude Code offers to install this project's plugins (listed in `.claude/settings.json`) when you trust the folder. Accept to get the project's SDK knowledge and agents.
- Run `git config core.hooksPath .githooks` once after cloning. The hooks check commit messages and scan staged changes for secrets ([gitleaks](https://github.com/gitleaks/gitleaks) must be installed).
- CI runs the same checks, so a change that skips the hooks still has to pass them.
