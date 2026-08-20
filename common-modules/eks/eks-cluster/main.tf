#Adding kubernetes_network_config block
resource "aws_eks_cluster" "eks-cluster" {
    name     = var.eks-cluster-name
    version  = var.cluster-version
    role_arn = var.cluster-role


    access_config {
      authentication_mode = var.authentication-mode
      #  Indicates whether or not to add the cluster creator (the identity used by Terraform) as an administrator via access entry
      bootstrap_cluster_creator_admin_permissions = true
    }
  
    # encryption_config {
    #   provider {
    #     key_arn = var.eks-kms-arn
    #   }
    #   resources = ["secrets"]
    # }

    vpc_config {
        subnet_ids = var.eks-cluster-subnet 
        security_group_ids = var.eks-cluster-sg
        endpoint_private_access   = var.endpoint-private-access
        endpoint_public_access = var.endpoint-public-access
        public_access_cidrs = var.public-access-cidrs
    }

  
    enabled_cluster_log_types = var.cluster-log-types

    upgrade_policy {
      support_type = "STANDARD"
    }
    
    tags = merge(
              tomap({
                Notes = "EKS cluster for ${var.initiative}"
 } ), 
            var.default-tags
            )
}

