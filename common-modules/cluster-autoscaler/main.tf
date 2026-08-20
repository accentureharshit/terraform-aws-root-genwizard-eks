locals {
  oidc_issuer_url = replace(var.oidc_issuer_url, "https://", "")

  # Auto-discover the chart .tgz placed under ./charts/ by mirror step
  chart_files = fileset("${path.module}/charts", "cluster-autoscaler-*.tgz")
  chart_path  = length(local.chart_files) > 0 ? "${path.module}/charts/${tolist(local.chart_files)[0]}" : ""
}

resource "aws_iam_policy" "cluster_autoscaler" {
  name        = "${var.ca-name-prefix}-ClusterAutoscalerPolicy"
  description = "Policy for the Kubernetes Cluster Autoscaler to modify EKS-managed ASGs."
  policy      = file("${path.module}/cluster_autoscaler_iam_policy.json")
}

resource "aws_iam_role" "cluster_autoscaler" {
  name = "${var.ca-name-prefix}-ClusterAutoscalerRole"

  assume_role_policy = <<EOF
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Principal": {
        "Federated": "arn:aws:iam::${var.aws_account_id}:oidc-provider/${local.oidc_issuer_url}"
      },
      "Action": "sts:AssumeRoleWithWebIdentity",
      "Condition": {
        "StringEquals": {
          "${local.oidc_issuer_url}:aud": "sts.amazonaws.com",
          "${local.oidc_issuer_url}:sub": "system:serviceaccount:kube-system:cluster-autoscaler"
        }
      }
    }
  ]
}
EOF

  tags = merge(
    tomap({
      "Name"  = "${var.ca-name-prefix}-ClusterAutoscalerRole",
      "Notes" = var.ca-iam-role-notes
    }),
    var.default-tags
  )
}

resource "aws_iam_role_policy_attachment" "cluster_autoscaler" {
  role       = aws_iam_role.cluster_autoscaler.name
  policy_arn = aws_iam_policy.cluster_autoscaler.arn
}

resource "kubernetes_service_account" "cluster_autoscaler" {
  metadata {
    name      = "cluster-autoscaler"
    namespace = "kube-system"
    labels = {
      "app.kubernetes.io/name"      = "cluster-autoscaler"
      "app.kubernetes.io/component" = "cluster-autoscaler"
    }
    annotations = {
      "eks.amazonaws.com/role-arn" = aws_iam_role.cluster_autoscaler.arn
    }
  }
  automount_service_account_token = true
}

resource "helm_release" "cluster_autoscaler" {
  name      = "cluster-autoscaler"
  chart     = local.chart_path
  namespace = "kube-system"

  atomic            = true
  cleanup_on_fail   = true
  reset_values      = true
  dependency_update = false
  timeout           = 300

  values = [
    yamlencode({
      autoDiscovery = {
        clusterName = var.eks-cluster-name
      }
      awsRegion = var.aws_region_name
      rbac = {
        serviceAccount = {
          create = false
          name   = kubernetes_service_account.cluster_autoscaler.metadata[0].name
        }
      }
      extraArgs = {
        "balance-similar-node-groups"   = true
        "skip-nodes-with-system-pods"   = false
        "expander"                      = "least-waste"
      }
      image = {
        repository = var.image-repository
        tag        = var.image-tag
        pullPolicy = "IfNotPresent"
      }
    })
  ]

  depends_on = [
    aws_iam_role_policy_attachment.cluster_autoscaler,
    kubernetes_service_account.cluster_autoscaler
  ]
}
