module "eks_al2023" {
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

  vpc_id     = var.vpc_id
  subnet_ids = var.subnet_ids

  self_managed_node_groups = {
    default = {
      ami_type       = "AL2023_x86_64_STANDARD"
      instance_type = "m6i.large"

      min_size     = 1
      max_size     = 4
      desired_size = 1

      tags = {
        Name = "${local.eks_name}-default-node"
      }
    }

    # large = {
    #   instance_types = ["m6i.large"]
    #   ami_type       = "AL2023_x86_64_STANDARD"

    #   min_size     = 2
    #   max_size     = 5
    #   desired_size = 2
    #   tags = {
    #     Name = "${local.eks_name}-large-node"
    #   }
    # }
  }

  # tags = local.tags
}
