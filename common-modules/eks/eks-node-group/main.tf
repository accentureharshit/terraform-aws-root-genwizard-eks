resource "aws_eks_node_group" "eks-node-group" {
  cluster_name    = var.eks-cluster-name
  node_group_name = var.node-group-name
  node_role_arn   = var.node-group-role
  subnet_ids      = var.eks-subnets
  ami_type        = "AL2023_x86_64_STANDARD"
  instance_types  = [var.instance-type]
  disk_size       = var.disk-size

  scaling_config {
    desired_size = var.desired-size
    max_size     = var.max-size
    min_size     = var.min-size
  }

  tags = merge(
              tomap({
                Name = var.node-group-name
                Notes = var.node-group-notes
 } ),
            var.default-tags
            )

  lifecycle {
    ignore_changes = [scaling_config[0].desired_size]
  }
}
