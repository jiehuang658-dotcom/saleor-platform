module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "21.20.0"

  name               = "saleor-eks"
  kubernetes_version = "1.36"

  endpoint_private_access = true
  endpoint_public_access  = false

  enable_cluster_creator_admin_permissions = true

  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.vpc.private_subnets

  addons = {
    coredns    = {}
    kube-proxy = {}

    vpc-cni = {
      before_compute = true
    }

    eks-pod-identity-agent = {
      before_compute = true
    }
  }

  eks_managed_node_groups = {
    saleor = {
      ami_type       = "AL2023_x86_64_STANDARD"
      instance_types = ["t3.large"]

      vpc_security_group_ids = [aws_security_group.app.id]

      min_size     = 1
      max_size     = 3
      desired_size = 2
    }
  }

  tags = {
    Project     = "Saleor"
    Environment = "test"
  }
}