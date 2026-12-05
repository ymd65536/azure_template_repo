---
name: azure-service-onboarding
description: Use when researching, selecting, adding, configuring, testing, or removing an Azure service in this repository.
---

# Azure Service Onboarding

Use this workflow when a task introduces or changes an Azure service.

1. Confirm the use case, expected data flow, runtime, region, and whether a real Azure resource is
   necessary. Search existing samples and modules before adding files.
2. Read current Microsoft Learn guidance and the official SDK documentation. Check service
   availability, stable SDK/API support, authentication, required permissions, pricing, and cleanup.
   The Microsoft Learn MCP server may be used for documentation search when configured.
3. Keep the service optional. Add one service-specific Bicep module only when infrastructure is
   requested; connect it conditionally from `infra/main.bicep` and keep default deployment
   resource-free. Prefer an appropriate Azure Verified Module.
4. Use the official SDK and `DefaultAzureCredential` unless the service's supported auth flow or
   explicit requirements dictate otherwise. Read endpoints and resource names from environment
   variables. Never commit keys, tokens, or connection strings.
5. Document the least-privilege data-plane and management-plane roles separately. Do not grant roles
   automatically.
6. Add a minimal, independently runnable sample and local tests that do not require Azure. Explain
   how to provision and verify the service, estimate cost, and remove resources.
7. Validate syntax, lint, build, and tests locally. Do not deploy or mutate Azure resources, grant
   roles, or register secrets without explicit user approval for the exact operation and scope.

MCP servers and Azure commands can have write capabilities. Use read-only documentation tools by
default, inspect the available tools, and obtain approval before any side-effecting call.
