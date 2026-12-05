# Python Blob Storage sample

This read-only sample reads the properties of one Blob Storage container. It uses the official
Azure Storage Blob SDK and Microsoft Entra ID through `DefaultAzureCredential`; no account key or
connection string is required.

## Requirements and permissions

- Python 3.12 or later and `uv`
- An existing Storage Account and container
- `AZURE_STORAGE_BLOB_ENDPOINT`, such as `https://<account>.blob.core.windows.net`
- `AZURE_STORAGE_BLOB_CONTAINER`, the container name
- **Storage Blob Data Reader** on the container (or a broader scope only when required)
- A valid local credential, for example `az login`

The sample only reads container properties. It does not create resources or change data.

## Run

From this directory:

```sh
uv sync
export AZURE_STORAGE_BLOB_ENDPOINT="https://<account>.blob.core.windows.net"
export AZURE_STORAGE_BLOB_CONTAINER="samples"
az login
uv run python main.py
uv run pytest
```

For CI and offline validation, run `uv run ruff check .` and `uv run pytest` without Azure
credentials. See the root README for optional infrastructure deployment and cleanup.
