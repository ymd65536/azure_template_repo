using Azure.Identity;
using Azure.Storage.Blobs;

var endpoint = RequiredEnvironmentVariable("AZURE_STORAGE_BLOB_ENDPOINT");
var containerName = RequiredEnvironmentVariable("AZURE_STORAGE_BLOB_CONTAINER");

var serviceClient = new BlobServiceClient(new Uri(endpoint), new DefaultAzureCredential());
var containerClient = serviceClient.GetBlobContainerClient(containerName);
var properties = await containerClient.GetPropertiesAsync();

Console.WriteLine(
    $"Container '{containerName}' is available (last modified: {properties.Value.LastModified}).");

static string RequiredEnvironmentVariable(string name)
{
    var value = Environment.GetEnvironmentVariable(name);
    return string.IsNullOrWhiteSpace(value)
        ? throw new InvalidOperationException($"Set the required environment variable {name}.")
        : value;
}
