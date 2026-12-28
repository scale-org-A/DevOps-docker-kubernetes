# Main Terraform scaffold para provisionar cluster gerenciado
# Implementar o módulo provider-specific em modules/cluster

module "cluster" {
  source = "./modules/cluster"

  # inputs do módulo (provider-specific)
  cluster_name = var.cluster_name
  region       = var.region
  node_count   = var.node_count
}

# Placeholder: aplicar manifests após criação do cluster
resource "null_resource" "apply_manifests" {
  provisioner "local-exec" {
    command = "kubectl apply -k ${var.manifests_path}"
  }

  depends_on = [module.cluster]
}
