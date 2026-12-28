variable "cluster_name" {
  type    = string
  default = "loja-veloz-cluster"
}

variable "region" {
  type    = string
  default = "us-central1"
}

variable "node_count" {
  type    = number
  default = 3
}

# Path para os manifests k8s (usado pelo module de deploy)
variable "manifests_path" {
  type    = string
  default = "../k8s"
}
