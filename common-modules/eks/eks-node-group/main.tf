resource "aws_eks_node_group" "eks-node-group" {
  cluster_name    = var.eks-cluster-name
  node_group_name = var.node-group-name
  node_role_arn   = var.node-group-role
  subnet_ids      = var.eks-subnets
  
  scaling_config {
    desired_size = var.desired-size
    max_size     = var.max-size
    min_size     = var.min-size
  }
  launch_template {
    id = var.lt-id
    version = var.lt-version
  }

  tags = merge(
              tomap({
                Name = var.node-group-name
                Notes = var.node-group-notes
 } ), 
            var.default-tags
            )
  # Optional: Allow external changes without Terraform plan difference
  lifecycle {
    ignore_changes = [launch_template,scaling_config[0].desired_size] #scaling_config[0].desired_size
  }
}