# data "aws_eks_cluster" "cluster" {
#   name = aws_eks_cluster.my_eks_cluster.name
# }

# data "external" "eks_token" {
#     program = ["bash", "-c", "aws eks get-token --cluster-name ${var.eks-cluster-name} --output json 2>&1 | jq -r '.status.token'"]
# }

# provider "kubernetes" {
#     host  = data.aws_eks_cluster.cluster.endpoint
#     token = data.external.eks_token.result
#     cluster_ca_certificate = base64decode(data.aws_eks_cluster.cluster.certificate_authority.0.data)
# }
