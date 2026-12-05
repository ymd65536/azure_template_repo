---
applyTo: "samples/dotnet/**/*.cs"
---

- Prefer official Azure SDK packages and `DefaultAzureCredential`.
- Read service endpoints and resource names from environment variables; fail clearly when required
  configuration is missing.
- Keep samples independently runnable and avoid embedding credentials or connection strings.
- Update the sample README when dependencies, required roles, configuration, or behavior changes.
