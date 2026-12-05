# Azure技術検証テンプレート

Azureサービスの技術検証、PoC、サンプルアプリケーションを、GitHub Codespacesまたはローカル環境ですぐに始めるためのテンプレートです。Azure CLI、Azure Developer CLI（`azd`）、Bicep、Microsoft Entra IDを基礎とし、サービスや言語を必要に応じて選択します。

> **初期状態ではAzureリソースを作成しません。** Azureへのログイン、課金対象リソースの作成、変更、削除、RBAC付与、シークレット登録は自動実行されません。

## クイックスタート

### GitHub Codespaces

1. このテンプレートからリポジトリを作成し、**Code → Codespaces → Create codespace** を選択します。
2. `.devcontainer/` の環境にはAzure CLI、`azd`、Bicep、GitHub CLI、Python、`uv`、.NET SDK、Node.jsが含まれます。
3. Codespaceのターミナルで `./scripts/check-environment.sh` を実行します。
4. Azureサービスが必要な場合だけ、次節の手順で認証し、対象サービスのサンプルとドキュメントに従います。

コンテナー起動時にAzureへログインしたり、リソースを作成したりする処理はありません。ランタイムは `.devcontainer/devcontainer.json` のFeaturesで追加・変更・削除できます。

### ローカル環境

Azure CLI、Azure Developer CLI、Bicep CLI、GitHub CLI、Git、Python 3.12以降、`uv`、.NET 10 SDK、Node.jsを用意します。各ツールは公式の[Azure CLI](https://learn.microsoft.com/ja-jp/cli/azure/install-azure-cli-linux?pivots=apt)、[Azure Developer CLI](https://learn.microsoft.com/ja-jp/azure/developer/azure-developer-cli/install-azd)、[Python](https://www.python.org/downloads/)、[uv](https://docs.astral.sh/uv/getting-started/installation/)、[.NET](https://dotnet.microsoft.com/download)、[Node.js](https://nodejs.org/en/download)、[GitHub CLI](https://cli.github.com/)の手順を参照してください。

```sh
./scripts/check-environment.sh
```

Codespacesと同じ依存関係を使う場合は、VS Code Dev Containersでリポジトリを開きます。`./scripts/check-environment.sh --azure` はAzure CLIの認証済みアカウントを表示し、`--regions` は利用可能リージョンを照会します。いずれも読み取り操作で、認証自体は開始しません。

## Azure認証

Azureを利用するときにだけ、利用者自身が対話的にログインします。

```sh
az login
azd auth login
```

テナントを指定する場合は、`.env.example` の `AZURE_TENANT_ID` を設定し、`az login --tenant "$AZURE_TENANT_ID"` を実行します。対象サブスクリプションは、利用者が確認してから `az account set --subscription "$AZURE_SUBSCRIPTION_ID"` で選択します。`DefaultAzureCredential` はローカル開発ではAzure CLIなどの資格情報を利用できます。アプリケーションやCIでは、用途に応じてManaged IdentityまたはOIDCを優先してください。

`.env.example` を `.env` にコピーしてローカル設定の控えにできます。`.env` はGit管理対象外です。アプリケーションは `.env` を自動ロードしないため、実行シェルで必要な環境変数を設定してください。APIキーや接続文字列は不要な限り使わず、値をコマンド履歴やログに残さないでください。

## GitHub CopilotとAgent Skills

ルートの `AGENTS.md` が共通ルールです。`.github/copilot-instructions.md` はCopilot固有の短い指示を記載し、`.github/skills/` にはAzureサービス追加とBlob StorageのAgent Skillsを用意しています。作業内容に該当するSkillだけを参照してください。GitHub Copilot CLIでは、Microsoft公式の[Microsoft Learn MCP/Skillsプラグイン](https://github.com/MicrosoftDocs/mcp)も利用できます（例: `/plugin install microsoftdocs/mcp`）。独自Skillを増やす前に、公式SkillやMCPとの重複を確認してください。

## MCPと公式開発支援ツール

`.vscode/mcp.json` では、公式Microsoft Learn MCP Server（読み取り専用のドキュメント検索）のみを設定しています。このリモートサーバーは認証情報を設定ファイルに含めずに利用できます。VS Codeや利用クライアントがMCPに対応している場合に利用できます。MCPが使えない環境では、同じMicrosoft LearnのWebドキュメントを参照してください。

[Azure MCP Server](https://learn.microsoft.com/azure/developer/azure-mcp-server/)と[Azure Resource Manager MCP Server](https://learn.microsoft.com/azure/azure-resource-manager/management/azure-resource-manager-mcp-quickstart)は、読み取りと変更の両方を扱えるため既定では起動しません。必要な場合は公式の[VS Codeセットアップ手順](https://learn.microsoft.com/azure/developer/azure-mcp-server/get-started/tools/visual-studio-code)でクライアント、Microsoft Entra認証、操作に必要な既存の権限を確認し、利用者が任意に設定してください。GitHub MCP Serverも[公式セットアップ手順](https://docs.github.com/copilot/how-tos/provide-context/use-mcp-in-your-ide/set-up-the-github-mcp-server)に従い必要な場合だけ有効化します。GitHubのリモートサーバーはOAuthを利用でき、アクセスは承認したスコープと利用者の権限に制限されます。PATを設定ファイルに保存しないでください。MCPのツール実行でも、Azureリソース変更や権限付与は個別の承認が必要です。

Codespaces Secretsを使う場合は必要な値だけを登録し、`.env`全体を一括登録しないでください。`gh secret set --app codespaces SECRET_NAME` で登録し、`gh secret list --app codespaces` で名前を確認できます。削除は `gh secret delete --app codespaces SECRET_NAME` です。

## Azureサービスとインフラ

対応候補はMicrosoft Foundry、Azure OpenAI、Azure AI Search、Azure Functions、Azure Container Apps、Azure Container Registry、Blob/Queue/Table Storage、Azure Files、Cosmos DB、Azure Database for PostgreSQL、Azure SQL Database、Service Bus、Event Hubs、Event Grid、Microsoft Entra ID、Managed Identity、Key Vault、App Configuration、Azure Monitor、Application Insights、Log Analyticsです。全サービスを初期状態で展開せず、必要なものだけを追加します。

`azure.yaml` は`infra/main.bicep`を`azd`のエントリーポイントとして指定しています。Bicepの既定値では何も作成しません。現時点のオプションモジュールはBlob Storageのみで、Azure Verified Moduleを利用します。

まずローカルで構文を検証します。

```sh
./scripts/validate-infra.sh
```

Blob Storageを使う場合は、対象テナント、サブスクリプション、リソースグループ、リージョン、SKU、公開ネットワーク設定、概算費用を確認してください。ストレージ容量とトランザクションに応じて課金されるため、[Azure料金計算ツール](https://azure.microsoft.com/pricing/calculator/)で利用条件を見積もります。`azd`環境を作成・選択してから、明示的にモジュールを有効化します。

```sh
azd env new poc-dev
azd env set AZURE_LOCATION eastus
azd env config set infra.parameters.deployBlobStorage true
azd provision --preview
```

プレビューを確認し、課金・変更内容・対象を理解した利用者が明示的に承認した後に限り、`azd provision` を実行してください。デプロイ後は出力を環境変数に設定します。

```sh
export AZURE_STORAGE_BLOB_ENDPOINT="$(azd env get-value AZURE_STORAGE_BLOB_ENDPOINT)"
export AZURE_STORAGE_BLOB_CONTAINER="$(azd env get-value AZURE_STORAGE_BLOB_CONTAINER)"
```

`infra/README.md` と `docs/adding-services.md` に構成と拡張手順を記載しています。

リソース削除は破壊的操作です。対象リソースグループと含まれる全リソースを確認し、利用者の明示的な承認を得てから、必要な場合に限り `azd down` を実行します。承認なく削除やロールバックはしません。

## SDKサンプル

初期サンプルはPythonと.NETのBlob Storage読み取り例です。コンテナーのプロパティを取得し、書き込みやリソース作成は行いません。`Storage Blob Data Reader`を対象コンテナーに付与済みであることと、環境変数を確認してから実行してください。RBACの付与は自動化していません。

```sh
# Python
cd samples/python/blob-storage
uv sync
export AZURE_STORAGE_BLOB_ENDPOINT="https://<account>.blob.core.windows.net"
export AZURE_STORAGE_BLOB_CONTAINER="samples"
uv run python main.py
uv run pytest

# .NET
cd ../../..
cd samples/dotnet/BlobStorage
dotnet run
```

詳細は各サンプルのREADMEを参照してください。Blob Storage以外のSDK例は必要になったサービスから追加します。

## GitHub Actions

Pull Requestと`main`へのpushで、Bicepビルド、PythonのLint/テスト、.NETビルド、Markdown検証、シークレット検出を行います。Azureへのログイン・デプロイは含みません。Pythonと.NETの依存関係は各サンプルのロックファイルで管理し、更新時はCIで検証します。

## ディレクトリ構成

```text
.devcontainer/                   Codespaces / Dev Containers
.github/
  instructions/                  Bicep・Python・.NETのパス別指示
  skills/                         AzureサービスのAgent Skills
  workflows/                      品質チェック
.vscode/mcp.json                  Microsoft Learn MCP (optional)
docs/                             日本語の利用・拡張ガイド
infra/                            azd / Bicep共通基盤と任意サービスモジュール
samples/python/blob-storage/      Python Blob SDKサンプル
samples/dotnet/BlobStorage/       .NET Blob SDKサンプル
scripts/                          環境確認・Bicep検証
```
