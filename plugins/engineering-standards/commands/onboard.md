---
description: Read-only onboarding report for the current repository
argument-hint: [sdk]
model: sonnet
---

Explore this repository and report back. Do not modify anything.

1. Purpose and users
2. Architecture: components, data and control flow, entry points, external dependencies, where state lives, conventions in use
3. Tech stack and tooling, with the exact build, run and test commands
4. Health check: test coverage and quality, dead code, duplication, inconsistent patterns, security concerns (secrets, input validation, dependencies), fragile areas
5. Git status in one line (`git status -sb` and the last commit)
6. Open questions for me
Cite file paths for every claim and mark anything inferred. Run the tests and report the baseline. If the build or tests have side effects outside the repo, report that and skip them instead of working around it.
Work inline; do not spawn subagents. Read manifests, build files and entry points in full; for everything else, grep and read only the excerpts you cite.
If this is a Logi plugin and the arguments include "sdk", also report where it deviates from the SDK's structure and best practices: look up plugin-structure, plugin-status and marketplace-approval-guidelines in the logi-sdk skill's local copy (~/.claude/skills/logi-sdk/reference/llms-full.txt), and check API and enum names against the installed PluginApi.xml (Windows: C:\Program Files\Logi\LogiPluginService\PluginApi.xml; macOS: /Applications/Utilities/LogiPluginService.app/Contents/MonoBundle/PluginApi.xml).
Keep the report under ~900 words: one line per finding, no restating of file contents.

$ARGUMENTS
