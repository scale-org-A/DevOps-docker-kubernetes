#!/usr/bin/env bash
set -euo pipefail
cd terraform
# init without backend for CI/static validation
terraform init -backend=false
terraform validate
