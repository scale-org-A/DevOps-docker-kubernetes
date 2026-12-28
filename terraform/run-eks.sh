#!/usr/bin/env bash
set -euo pipefail

# Usage: ./run-eks.sh apply|plan
CMD=${1:-plan}
cd "$(dirname "$0")"

terraform init
if [ "$CMD" = "plan" ]; then
  terraform plan -var-file=terraform.tfvars
elif [ "$CMD" = "apply" ]; then
  terraform apply -var-file=terraform.tfvars -auto-approve
else
  echo "Unknown command $CMD"
  exit 1
fi
