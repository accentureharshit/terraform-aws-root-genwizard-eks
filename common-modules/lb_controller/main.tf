terraform {
  required_providers {
    kustomization = {
      source  = "kbst/kustomization"
      version = "0.9.6"
    }
  }
}

# Extract OIDC issuer URL and remove https://
locals {
  # EKS OIDC issuer comes as: https://oidc.eks.us-west-2.amazonaws.com/id/ABC123DEF456
  # We need to remove the https:// part for the trust policy
  oidc_issuer_url = replace(var.oidc_issuer_url, "https://", "")
  # Result: oidc.eks.us-west-2.amazonaws.com/id/ABC123DEF456
}
data "aws_caller_identity" "current" {}
# https://docs.aws.amazon.com/eks/latest/userguide/aws-load-balancer-controller.html
resource "aws_iam_policy" "lb_controller" {
  name        = "${var.lb-controller-pol-name-prefix}-lbControllerPolicy"
  description = "Policy for the AWS Load Balancer Controller that allows it to make calls to AWS APIs on your behalf."
  # https://raw.githubusercontent.com/kubernetes-sigs/aws-load-balancer-controller/v2.1.0/docs/install/iam_policy.json
  policy = file("${path.module}/lb_controller_iam_policy.json")
}


resource "aws_iam_role" "lb_controller" {
  name = "${var.lb-controller-pol-name-prefix}-AWSLoadBalancerControllerRole"

  assume_role_policy = <<EOF
{
  "Version": "2012-10-17",
  "Statement": [
      {
          "Effect": "Allow",
          "Principal": {
              "Federated": "arn:aws:iam::${data.aws_caller_identity.current.account_id}:oidc-provider/${local.oidc_issuer_url}"
          },
          "Action": "sts:AssumeRoleWithWebIdentity",
          "Condition": {
              "StringEquals": {
                  "${local.oidc_issuer_url}:aud": "sts.amazonaws.com",
                  "${local.oidc_issuer_url}:sub": "system:serviceaccount:kube-system:aws-load-balancer-controller"
              }
          }
      }
  ]
}
EOF

  tags = merge(
              tomap({
                "Name"= "${var.lb-controller-pol-name-prefix}-AWSLoadBalancerControllerRole",
                "Notes"= var.lb-controller-iam-role-notes                
}), 
            var.default-tags
            )
}

resource "aws_iam_role_policy_attachment" "lb_controller" {
  role       = aws_iam_role.lb_controller.name
  policy_arn = aws_iam_policy.lb_controller.arn
}


resource "kubernetes_service_account" "lb_controller" {
  metadata {
    name = "aws-load-balancer-controller"
    labels = {
      "app.kubernetes.io/component" = "controller"
      "app.kubernetes.io/name" : "aws-load-balancer-controller"
    }
    namespace = "kube-system"
    annotations = {
      "eks.amazonaws.com/role-arn" = "arn:aws:iam::${data.aws_caller_identity.current.account_id}:role/${aws_iam_role.lb_controller.name}"
    }
  }
  automount_service_account_token = true
}

# This is equivalent to: kubectl apply -k "path = "github.com/aws/eks-charts//stable/aws-load-balancer-controller/crds?ref=master""
data "kustomization_build" "target_group_binding" {
  #path = "github.com/aws/eks-charts//stable/aws-load-balancer-controller/crds?ref=master"
  path = "${path.module}/kustomize/alb_crds"
}

# resource "kustomization_resource" "target_group_binding" {
#   for_each = data.kustomization_build.target_group_binding.ids
#   manifest = data.kustomization_build.target_group_binding.manifests[each.value]
# }

# Exclude AGA CRD manifests
resource "kustomization_resource" "target_group_binding" {
  for_each = {
    for id, manifest in data.kustomization_build.target_group_binding.manifests :
    id => manifest
    # Keep only items that DO NOT match `.aga.k8s.aws`
    if length(regexall("(^|\\.)aga\\.k8s\\.aws($|)", id)) == 0
  }

  manifest = each.value
}

resource "helm_release" "lb_controller" {
  name       = "aws-load-balancer-controller"
  chart      = "${path.module}/charts/aws-load-balancer-controller-1.14.1.tgz"   # ✅ local chart
  namespace  = "kube-system"
  version    = "1.14.1"

  atomic            = true
  cleanup_on_fail   = true
  reset_values      = true
  dependency_update = false
  timeout           = 300

  values = [
    yamlencode({
      clusterName = var.eks-cluster-name
      serviceAccount = {
        create = false
        name   = kubernetes_service_account.lb_controller.metadata[0].name
      }
      replicaCount = 2
      image = {
        repository = "public.ecr.aws/eks/aws-load-balancer-controller"
        tag        = "v2.14.1"
        pullPolicy = "IfNotPresent"
      }
    })
  ]

  depends_on = [kustomization_resource.target_group_binding]
}

