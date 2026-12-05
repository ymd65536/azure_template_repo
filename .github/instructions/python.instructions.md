---
applyTo: "samples/python/**/*.py"
---

- Prefer official Azure SDK packages and `DefaultAzureCredential`.
- Read service endpoints and resource names from environment variables; fail with a useful message
  when required configuration is missing.
- Keep examples small and independently runnable. Keep unit tests offline and free of Azure side
  effects.
- Update the sample README when dependencies, required roles, configuration, or behavior changes.
