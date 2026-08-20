output "cluster_id" {
  value = aws_eks_cluster.eks-cluster.cluster_id
}


output "cluster_name" {
  value = aws_eks_cluster.eks-cluster.name
}


output "eks_security_group_id" {
  value = aws_eks_cluster.eks-cluster.vpc_config[0].cluster_security_group_id
}

output "cluster_oidc_issuer_url" {
  value = aws_eks_cluster.eks-cluster.identity[0].oidc[0].issuer
}

output "cluster_certificate_auth" {
  value = aws_eks_cluster.eks-cluster.certificate_authority[0].data
}

output "cluster_endpoint" {
  value = aws_eks_cluster.eks-cluster.endpoint
}