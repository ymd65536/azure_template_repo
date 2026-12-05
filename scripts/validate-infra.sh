#!/usr/bin/env bash
set -euo pipefail

if ! command -v bicep >/dev/null 2>&1; then
  printf 'Bicep CLI is required; install it using the instructions in README.md.\n' >&2
  exit 1
fi

bicep build --file infra/main.bicep --stdout >/dev/null
printf 'Bicep build succeeded. No Azure resources were deployed.\n'
