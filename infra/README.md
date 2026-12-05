# Infrastructure

`azure.yaml` points Azure Developer CLI (`azd`) at `infra/main.bicep`. The root template creates
no Azure resources by default. Its Blob Storage module uses the pinned Azure Verified Module
`br/public:avm/res/storage/storage-account:0.33.3` and is included only when
`deployBlobStorage` is explicitly set to `true`.

The optional sample uses Standard LRS and a private container, disables shared-key authorization
and anonymous blob access, and enables the public network endpoint so a local SDK sample can
connect. Data access still requires Microsoft Entra ID authorization. For production or restricted
network scenarios, configure firewall rules or private endpoints before deployment. Storage and
transaction usage can incur charges; estimate the intended usage with the
[Azure Pricing Calculator](https://azure.microsoft.com/pricing/calculator/).

Validate locally with `./scripts/validate-infra.sh`. This compiles the template and does not
authenticate to Azure or deploy resources. To preview or provision, follow the approval and
cost-check steps in the root README. Review the AVM's current documentation before upgrading its
version.
