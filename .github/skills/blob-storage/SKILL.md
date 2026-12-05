---
name: blob-storage
description: Use when adding or running the Azure Blob Storage Bicep module or SDK samples in this repository.
---

# Azure Blob Storage

Use this skill only for the Blob Storage sample or a task explicitly involving Azure Blob Storage.
Check current Microsoft Learn guidance before changing service-specific behavior or package usage.

## Current sample

- Python: `samples/python/blob-storage/`
- .NET: `samples/dotnet/BlobStorage/`
- Optional Bicep module: `infra/modules/blob-storage/main.bicep`
- Required settings: `AZURE_STORAGE_BLOB_ENDPOINT` and `AZURE_STORAGE_BLOB_CONTAINER`
- Authentication: Microsoft Entra ID through `DefaultAzureCredential`
- Data-plane role for the read-only sample: **Storage Blob Data Reader**, scoped to the required
  container when practical

The sample reads container properties; it does not upload, change, or delete data. Use the current
Azure CLI login for local development or an explicitly configured workload identity in a hosted
environment. Never add account keys or connection strings.

## Infrastructure and verification

The module is opt-in. Confirm tenant, subscription, resource group, location, SKU, network exposure,
and estimated cost before requesting deployment approval. The Bicep module configures Entra ID
authorization, disallows public blob access and shared-key authorization, and makes the sample
container private. Review the current AVM module documentation before changing its pinned version
or parameters.

Validate Bicep and run language-specific tests/builds without Azure credentials. Real Azure
connectivity checks require an existing provisioned account and user-approved role assignment.
Remove provisioned resources only after explicit user approval; verify the target resource group
first because deletion is destructive.

## Official documentation

- [Azure Blob Storage documentation](https://learn.microsoft.com/azure/storage/blobs/)
- [Authorize access to blobs using Microsoft Entra ID](https://learn.microsoft.com/azure/storage/blobs/authorize-access-azure-active-directory)
- [Azure Verified Module: Storage Account](https://github.com/Azure/bicep-registry-modules/tree/main/avm/res/storage/storage-account)
