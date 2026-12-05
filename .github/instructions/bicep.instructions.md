---
applyTo: "infra/**/*.bicep"
---

- Keep all service deployments opt-in; the root template must create no Azure resources by default.
- Prefer a suitable Azure Verified Module and use explicit, reviewed module versions.
- Verify resource types, API versions, parameter schemas, and deployment behavior in current official
  documentation before using them.
- Parameterize location, SKU, and names; apply consistent tags and derive names safely.
- Do not add role assignments, secrets, or broad network access without explicit requirements.
- Run `./scripts/validate-infra.sh`; never deploy as part of validation.
