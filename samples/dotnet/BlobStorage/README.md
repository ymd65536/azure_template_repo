# .NET Blob Storage sample

This read-only sample reads one Blob Storage container's properties with the official Azure SDK
and Microsoft Entra ID through `DefaultAzureCredential`.

## Requirements and permissions

- .NET 10 SDK
- An existing Storage Account and container
- `AZURE_STORAGE_BLOB_ENDPOINT` and `AZURE_STORAGE_BLOB_CONTAINER`
- **Storage Blob Data Reader** on the container (or a broader scope only when required)
- A valid local credential, for example `az login`

## Run

```sh
export AZURE_STORAGE_BLOB_ENDPOINT="https://<account>.blob.core.windows.net"
export AZURE_STORAGE_BLOB_CONTAINER="samples"
az login
dotnet run --project BlobStorage.csproj
```

The sample does not create resources or change data. For infrastructure setup, local builds, and
cleanup, see the root README.
