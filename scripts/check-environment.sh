#!/usr/bin/env bash
set -euo pipefail

check_azure=false
check_regions=false

for argument in "$@"; do
  case "$argument" in
    --azure) check_azure=true ;;
    --regions) check_regions=true ;;
    *)
      printf 'Unknown option: %s\nUsage: %s [--azure] [--regions]\n' "$argument" "$0" >&2
      exit 2
      ;;
  esac
done

missing=0
for command_name in az azd bicep gh git python3 uv dotnet node; do
  if command -v "$command_name" >/dev/null 2>&1; then
    printf 'OK  %-8s %s\n' "$command_name" "$(command -v "$command_name")"
  else
    printf 'MISSING %s\n' "$command_name"
    missing=1
  fi
done

if (( missing != 0 )); then
  printf '\nInstall missing tools using the official setup instructions in README.md.\n' >&2
  exit 1
fi

printf '\n-- Versions --\n'
az version --output json
azd version
bicep --version
gh --version | head -n 1
git --version
python3 --version
uv --version
dotnet --version
node --version

if [[ "$check_azure" == true ]]; then
  printf '\n-- Azure account (read-only) --\n'
  az account show --query '{tenantId:tenantId, subscriptionId:id, name:name}' --output table
fi

if [[ "$check_regions" == true ]]; then
  printf '\n-- Available Azure regions (read-only) --\n'
  az account list-locations --query '[].name' --output tsv
fi
