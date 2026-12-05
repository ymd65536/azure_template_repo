# Repository Guide for Coding Agents

## Purpose

This repository is a language- and service-neutral starter for Azure technical evaluations,
proofs of concept, and sample applications. Add only the tools, dependencies, and Azure
resources needed by the selected experiment.

## Repository layout

- `.devcontainer/` contains the optional Codespaces and VS Code development environment.
- `.github/` contains agent guidance, skills, CI, and GitHub templates.
- `docs/` contains Japanese user documentation and service-extension guidance.
- `infra/` contains the `azd` Bicep entry point and opt-in service modules.
- `samples/` contains independently runnable SDK examples, grouped by language and service.
- `scripts/` contains small, explicit local checks; scripts must not deploy or authenticate implicitly.
- `.vscode/` contains optional editor and MCP configuration.

## Azure service and SDK choices

- Add a service only when the task needs it. Do not turn on every supported service by default.
- Prefer the service's official Microsoft SDK and its supported stable package version. Verify current
  package guidance and service behavior in Microsoft Learn before implementation; do not guess API
  versions, CLI flags, RBAC role names, or SDK methods.
- Prefer Microsoft Entra ID authentication and `DefaultAzureCredential` for SDK samples. Use API
  keys or connection strings only when a service or explicit use case requires them, and never
  hard-code credentials.
- Keep each sample runnable independently, document its required environment variables and least
  privilege data-plane role, and avoid adding shared abstractions without a demonstrated need.

## Infrastructure and deployment

- Use Bicep through Azure Developer CLI (`azd`) for Azure resources. Keep each service in its own
  module, declare module dependencies explicitly, parameterize names, locations, and SKUs, and use
  Azure Verified Modules where suitable.
- The default Bicep deployment must create no Azure resources. Keep optional service modules behind
  explicit opt-in parameters.
- Before any deployment, show the tenant, subscription, resource group, location, SKU, expected cost,
  and a deployment preview. Never create, update, or delete Azure resources, grant RBAC, change a
  subscription, or register credentials/secrets without the user's explicit approval for that
  specific action and scope.
- Do not configure container startup, CI, MCP, or scripts to log in to Azure or mutate resources.
- Treat MCP tools as capable of side effects unless their official documentation clearly establishes
  otherwise. Prefer read-only documentation tools; require approval before invoking write operations.

## Identity, permissions, and configuration

- Apply least privilege separately to management-plane and data-plane operations. Do not assign
  roles as part of a sample or deployment unless the user explicitly approves the exact assignment.
- Keep local credentials outside the repository. Commit only `.env.example` with empty or
  non-sensitive placeholders; ignore `.env`, `.azure/`, build output, caches, and local state.
- Do not request or store secrets when Entra ID authentication can meet the need. Never print
  credentials, tokens, or secret values in logs or test output.

## Documentation and verification

- Prefer current Microsoft Learn documentation and official project repositories. Confirm the
  applicable client, authentication, required permissions, costs, and cleanup steps.
- Keep user-facing documentation in Japanese. Keep agent instructions, Agent Skills, and source
  comments in English unless a task requires otherwise.
- Update the relevant README or service documentation whenever setup, permissions, environment
  variables, deployment, tests, or cleanup behavior changes.
- Run the narrowest applicable static checks, builds, and tests. Tests must not require Azure
  credentials or create billable resources. Clearly state when a check requires a real Azure tenant
  and was not run.

## Agent Skills

Use the matching skill in `.github/skills/<skill-name>/SKILL.md` as task-specific guidance. Skills
supplement these rules; they do not override the safety, security, or approval requirements here.
Prefer Microsoft's maintained documentation skills or MCP tools when appropriate, and verify
current installation instructions from their official source.
