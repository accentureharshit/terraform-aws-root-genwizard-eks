
#EKS NODE GROUP
output "eks-node-group-id"{
    value       = aws_eks_node_group.eks-node-group.id
    description = "The ID of EKS Cluster"
}

output "eks-node-group-arn"{
    value       = aws_eks_node_group.eks-node-group.arn
    description = "The ARN of EKS Cluster"
}

