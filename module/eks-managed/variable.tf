# ##############################
# App
# ##############################
variable "project" { type = string }
variable "env" { type = string }
variable "aws_region" { type = string }

# ##############################
# EKS
# ##############################
locals {
  eks_name = "${var.project}-eks"
}

variable "vpc_id" { type = string }
variable "subnet_ids" { type = list(string) }
variable "eks_managed_node_groups" {}
