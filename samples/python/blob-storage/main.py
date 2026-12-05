import os

from azure.identity import DefaultAzureCredential
from azure.storage.blob import BlobServiceClient


def required_environment_variable(name: str) -> str:
    value = os.environ.get(name)
    if not value:
        raise SystemExit(f"Set the required environment variable {name}.")
    return value


def main() -> None:
    endpoint = required_environment_variable("AZURE_STORAGE_BLOB_ENDPOINT")
    container_name = required_environment_variable("AZURE_STORAGE_BLOB_CONTAINER")

    with DefaultAzureCredential() as credential:
        service_client = BlobServiceClient(account_url=endpoint, credential=credential)
        try:
            container_client = service_client.get_container_client(container_name)
            properties = container_client.get_container_properties()
            print(
                f"Container '{container_name}' is available "
                f"(last modified: {properties.last_modified})."
            )
        finally:
            service_client.close()


if __name__ == "__main__":
    main()
