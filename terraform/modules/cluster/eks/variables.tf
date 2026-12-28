variable "cluster_name" {
  type    = string
  default = "loja-veloz-eks"
}

variable "region" {
  type    = string
  default = "us-east-1"
}

variable "node_group_name" {
  type    = string
  default = "ng-default"
}

variable "node_count" {
  type    = number
  default = 2
}

variable "node_instance_type" {
  type    = string
  default = "t3.medium"
}
