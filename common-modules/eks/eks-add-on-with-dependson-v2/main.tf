resource "aws_eks_addon" "addon" {
  cluster_name = var.eks-cluster-name
  addon_name   = var.addon-name
  depends_on = [var.depends-on]

  configuration_values = var.configuration-values

}