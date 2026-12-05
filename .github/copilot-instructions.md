# GitHub Copilot instructions

- Read the repository-root `AGENTS.md` for the project-wide instructions before making changes.
- Load a skill from `.github/skills/` when its description matches the task; do not load unrelated skills.
- Prefer Microsoft Learn and other official Azure documentation for current service behavior.
- Treat Azure MCP and CLI operations that can change resources, permissions, subscriptions, or incur cost as gated actions. Do not run them without explicit user approval for the specific scope.
- Keep suggestions and generated changes small, optional, and consistent with the repository's language-neutral design.
