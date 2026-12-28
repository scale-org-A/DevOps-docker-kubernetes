terraform {
  required_version = ">= 1.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 4.0"
    }
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.13"
    }
  }
}

provider "aws" {
  region = var.region
  # Configure AWS creds in environment (AWS_ACCESS_KEY_ID / AWS_SECRET_ACCESS_KEY)
}

# Kubernetes provider will be configured after EKS module creates the cluster.
# In root module you can configure kubernetes provider with the generated kubeconfig.
provider "kubernetes" {
  # placeholder
}
