module "eks_vpc" {
  source     = "../../module/vpc"
  aws_region = var.aws_region
  project    = var.project
  env        = var.env
  vpc_cidr   = var.vpc_cidr
  vpc_subnet = var.vpc_subnet
}

module "eks_cluster" {
  source                  = "../../module/eks-managed"
  aws_region              = var.aws_region
  project                 = var.project
  env                     = var.env
  vpc_id                  = module.eks_vpc.vpc_id
  subnet_ids              = module.eks_vpc.subnet_id_list
  eks_managed_node_groups = var.eks_managed_node_groups
}
