module "eks_vpc" {
  source     = "../eks_module"
  aws_region = var.aws_region
  project    = var.project
  env        = var.env
  vpc_cidr   = var.vpc_cidr
  vpc_subnet = var.vpc_subnet
}
