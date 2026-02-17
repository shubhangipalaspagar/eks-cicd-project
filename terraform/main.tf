module "eks" {
  source          = "terraform-aws-modules/eks/aws"
  version         = "~> 20.0"

  cluster_name    = var.cluster_name
  cluster_version = "1.29"

  vpc_id     = "REPLACE_WITH_DEFAULT_VPC_ID"
  subnet_ids = ["REPLACE_WITH_SUBNET1", "REPLACE_WITH_SUBNET2"]

  enable_irsa = true

  eks_managed_node_groups = {
    default = {
      desired_size = 1
      max_size     = 2
      min_size     = 1

      instance_types = ["t3.medium"]
    }
  }
}
