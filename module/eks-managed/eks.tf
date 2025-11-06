module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 21.0"

  name               = local.eks_name
  kubernetes_version = "1.33"

  # EKS Addons
  addons = {
    coredns = {}
    eks-pod-identity-agent = {
      before_compute = true
    }
    kube-proxy = {}
    vpc-cni = {
      before_compute = true
    }
  }

  # network
  vpc_id     = var.vpc_id
  subnet_ids = var.subnet_ids

  # node group
  eks_managed_node_groups = var.eks_managed_node_groups
}
