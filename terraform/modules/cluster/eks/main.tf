# EKS module scaffold using terraform-aws-modules/eks/aws
# Provider: AWS
# Note: this module assumes AWS credentials are configured in the environment running Terraform.

module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 23.0"

  cluster_name    = var.cluster_name
  cluster_version = "1.26"

  # Use VPC created in this module
  vpc_id     = module.vpc.vpc_id
  subnet_ids = concat(module.vpc.private_subnets, module.vpc.public_subnets)

  node_groups = {
    node_group_1 = {
      desired_capacity = var.node_count
      max_capacity     = var.node_count + 1
      min_capacity     = 1
      instance_types   = [var.node_instance_type]
      iam_role_arn     = aws_iam_role.eks_node_group_role.arn
    }
  }

  tags = {
    Project = "loja-veloz"
  }
}

output "cluster_id" {
  value = module.eks.cluster_id
}

output "cluster_endpoint" {
  value = module.eks.cluster_endpoint
}

output "cluster_certificate_authority_data" {
  value = module.eks.cluster_certificate_authority_data
}

output "kubeconfig" {
  value = module.eks.kubeconfig
}
