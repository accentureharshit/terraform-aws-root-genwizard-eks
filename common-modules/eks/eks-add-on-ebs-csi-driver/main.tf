
# Extract OIDC issuer URL and remove https://
locals {
  # EKS OIDC issuer comes as: https://oidc.eks.us-west-2.amazonaws.com/id/ABC123DEF456
  # We need to remove the https:// part for the trust policy
  oidc_issuer_url = replace(var.oidc_issuer_url, "https://", "")
  # Result: oidc.eks.us-west-2.amazonaws.com/id/ABC123DEF456
}
data "aws_caller_identity" "current" {}
# https://docs.aws.amazon.com/eks/latest/userguide/aws-load-balancer-controller.html


resource "aws_iam_role" "ebs_csi_driver_role" {
  name = "AmazonEKS_EBS_CSI_DriverRole_GenWizard4-${var.clientname}-${var.environment}"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Federated = "arn:aws:iam::${data.aws_caller_identity.current.account_id}:oidc-provider/${local.oidc_issuer_url}"
        }
        Action = "sts:AssumeRoleWithWebIdentity"
        Condition = {
          StringEquals = {
             "${local.oidc_issuer_url}:aud": "sts.amazonaws.com",
            # Service account name and namespace for EBS CSI driver
            "${local.oidc_issuer_url}:sub": "system:serviceaccount:kube-system:ebs-csi-controller-sa"
          }
        }
      }
    ]
  })
    tags =  var.default-tags
}


# Attach required IAM policy
resource "aws_iam_role_policy_attachment" "ebs_csi_driver_policy" {
  role       = aws_iam_role.ebs_csi_driver_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonEBSCSIDriverPolicy"
}


resource "aws_eks_addon" "addon" {
  cluster_name = var.eks-cluster-name
  addon_name   = var.addon-name
  addon_version           = "v1.44.0-eksbuild.1"  # Specify version
  depends_on = [var.depends-on]
  service_account_role_arn = aws_iam_role.ebs_csi_driver_role.arn
}


module "get-iam-policy-json" {
  source = "../../iam/create-iam-custom-policy-eks-ebs-csi-driver"

  iam-pol-name = "custom-policy-genwizard4-ebs-csi-driver-${var.clientname}-${var.environment}"
  iam-pol-notes = "Custom policy for EKS Add-on EBS CSI Driver"
}

# Attach custome IAM policy
resource "aws_iam_role_policy_attachment" "ebs_csi_driver_policy_custom" {
  role       = aws_iam_role.ebs_csi_driver_role.name
  policy_arn = module.get-iam-policy-json.iam-policy-arn
}