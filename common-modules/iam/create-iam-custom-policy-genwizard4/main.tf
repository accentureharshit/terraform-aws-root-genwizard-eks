data "aws_caller_identity" "current" {}

resource "aws_iam_policy" "policy" {
  name        = var.iam-pol-name
  description = var.iam-pol-notes

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "SecretsManagerAccess"
        Effect = "Allow"
        Action = [
          "secretsmanager:GetSecretValue",
          "secretsmanager:DescribeSecret"
        ]
        Resource = var.secrets-manager-arn
      },
      {
        Effect   = "Allow"
        Action   = "kms:Decrypt"
        Resource = "*"
      },
      {
        Sid    = "EKSAccess"
        Effect = "Allow"
        Action = [
          "eks:DescribeCluster",
          "eks:ListClusters",
          "eks:AccessKubernetesApi",
          "eks:ListNodegroups",
          "eks:DescribeNodegroup",
          "eks:ListFargateProfiles",
          "eks:DescribeFargateProfile",
          "eks:ListAddons",
          "eks:ListUpdates",
          "eks:DescribeAddonVersions",
          "eks:ListIdentityProviderConfigs",
          "eks:TagResource",
          "eks:DescribeClusterVersions"
        ]
        Resource = "*"
      },
      {
        Sid      = "ECRAcess"
        Effect   = "Allow"
        Action   = ["ecr:GetAuthorizationToken"]
        Resource = "*"
      },
      {
        Sid    = "IAMAccess"
        Effect = "Allow"
        Action = [
          "iam:CreateRole",
          "iam:GetRole",
          "iam:AttachRolePolicy",
          "iam:PassRole",
          "iam:CreatePolicy",
          "iam:ListRoles",
          "iam:GetOpenIDConnectProvider",
          "iam:CreateOpenIDConnectProvider",
          "iam:TagOpenIDConnectProvider"
        ]
        Resource = "*"
      },
      {
        Sid    = "ECRPushAccess"
        Effect = "Allow"
        Action = [
          "ecr:BatchCheckLayerAvailability",
          "ecr:PutImage",
          "ecr:InitiateLayerUpload",
          "ecr:UploadLayerPart",
          "ecr:CompleteLayerUpload",
          "ecr:GetAuthorizationToken",
          "ecr:BatchGetImage",
          "ecr:GetDownloadUrlForLayer",
          "ecr:CreateRepository",
          "ecr:TagResource"
        ]
        Resource = [
          "arn:aws:ecr:${terraform.workspace}:${data.aws_caller_identity.current.account_id}:repository/atr-platform-filebeat",
          "arn:aws:ecr:${terraform.workspace}:${data.aws_caller_identity.current.account_id}:repository/atr-platform-fluent-bit",
          "arn:aws:ecr:${terraform.workspace}:${data.aws_caller_identity.current.account_id}:repository/atr-platform-kube-scheduler",
          "arn:aws:ecr:${terraform.workspace}:${data.aws_caller_identity.current.account_id}:repository/atr-platform-metricbeat",
          "arn:aws:ecr:${terraform.workspace}:${data.aws_caller_identity.current.account_id}:repository/docker.io/calico/apiserver",
          "arn:aws:ecr:${terraform.workspace}:${data.aws_caller_identity.current.account_id}:repository/docker.io/calico/csi",
          "arn:aws:ecr:${terraform.workspace}:${data.aws_caller_identity.current.account_id}:repository/docker.io/calico/ctl",
          "arn:aws:ecr:${terraform.workspace}:${data.aws_caller_identity.current.account_id}:repository/docker.io/calico/kube-controllers",
          "arn:aws:ecr:${terraform.workspace}:${data.aws_caller_identity.current.account_id}:repository/docker.io/calico/node",
          "arn:aws:ecr:${terraform.workspace}:${data.aws_caller_identity.current.account_id}:repository/docker.io/calico/node-driver-registrar",
          "arn:aws:ecr:${terraform.workspace}:${data.aws_caller_identity.current.account_id}:repository/docker.io/calico/pod2daemon-flexvol",
          "arn:aws:ecr:${terraform.workspace}:${data.aws_caller_identity.current.account_id}:repository/docker.io/calico/typha",
          "arn:aws:ecr:${terraform.workspace}:${data.aws_caller_identity.current.account_id}:repository/kubernetesui/dashboard",
          "arn:aws:ecr:${terraform.workspace}:${data.aws_caller_identity.current.account_id}:repository/quasar-backend",
          "arn:aws:ecr:${terraform.workspace}:${data.aws_caller_identity.current.account_id}:repository/quasar-embeddings-model",
          "arn:aws:ecr:${terraform.workspace}:${data.aws_caller_identity.current.account_id}:repository/quasar-identity-management-client",
          "arn:aws:ecr:${terraform.workspace}:${data.aws_caller_identity.current.account_id}:repository/quasar-identity-management",
          "arn:aws:ecr:${terraform.workspace}:${data.aws_caller_identity.current.account_id}:repository/quasar-mongo",
          "arn:aws:ecr:${terraform.workspace}:${data.aws_caller_identity.current.account_id}:repository/quasar-redis",
          "arn:aws:ecr:${terraform.workspace}:${data.aws_caller_identity.current.account_id}:repository/quasar-vault",
          "arn:aws:ecr:${terraform.workspace}:${data.aws_caller_identity.current.account_id}:repository/quasar-gateway",
          "arn:aws:ecr:${terraform.workspace}:${data.aws_caller_identity.current.account_id}:repository/quasar-client",
          "arn:aws:ecr:${terraform.workspace}:${data.aws_caller_identity.current.account_id}:repository/quasar-nginx",
          "arn:aws:ecr:${terraform.workspace}:${data.aws_caller_identity.current.account_id}:repository/quasar-consul",
          "arn:aws:ecr:${terraform.workspace}:${data.aws_caller_identity.current.account_id}:repository/quasar-falkordb",
          "arn:aws:ecr:${terraform.workspace}:${data.aws_caller_identity.current.account_id}:repository/quasar-mcp-server",
          "arn:aws:ecr:${terraform.workspace}:${data.aws_caller_identity.current.account_id}:repository/genwizard-atr-bot-genai",
          "arn:aws:ecr:${terraform.workspace}:${data.aws_caller_identity.current.account_id}:repository/genwizard-atr-es",
          "arn:aws:ecr:${terraform.workspace}:${data.aws_caller_identity.current.account_id}:repository/genwizard-atr-gateway",
          "arn:aws:ecr:${terraform.workspace}:${data.aws_caller_identity.current.account_id}:repository/genwizard-atr-hazel",
          "arn:aws:ecr:${terraform.workspace}:${data.aws_caller_identity.current.account_id}:repository/genwizard-atr-im",
          "arn:aws:ecr:${terraform.workspace}:${data.aws_caller_identity.current.account_id}:repository/genwizard-atr-im-client",
          "arn:aws:ecr:${terraform.workspace}:${data.aws_caller_identity.current.account_id}:repository/genwizard-atr-mongo",
          "arn:aws:ecr:${terraform.workspace}:${data.aws_caller_identity.current.account_id}:repository/genwizard-atr-nginx",
          "arn:aws:ecr:${terraform.workspace}:${data.aws_caller_identity.current.account_id}:repository/genwizard-atr-notif",
          "arn:aws:ecr:${terraform.workspace}:${data.aws_caller_identity.current.account_id}:repository/genwizard-atr-bot",
          "arn:aws:ecr:${terraform.workspace}:${data.aws_caller_identity.current.account_id}:repository/genwizard-atr-bot-client",
          "arn:aws:ecr:${terraform.workspace}:${data.aws_caller_identity.current.account_id}:repository/genwizard-atr-consul",
          "arn:aws:ecr:${terraform.workspace}:${data.aws_caller_identity.current.account_id}:repository/genwizard-atr-busybox",
          "arn:aws:ecr:${terraform.workspace}:${data.aws_caller_identity.current.account_id}:repository/bot-teams-relay",
          "arn:aws:ecr:${terraform.workspace}:${data.aws_caller_identity.current.account_id}:repository/genwizard-agents",
          "arn:aws:ecr:${terraform.workspace}:${data.aws_caller_identity.current.account_id}:repository/docker/library/redis",
          "arn:aws:ecr:${terraform.workspace}:${data.aws_caller_identity.current.account_id}:repository/wait_for_service",
          "arn:aws:ecr:${terraform.workspace}:${data.aws_caller_identity.current.account_id}:repository/atr-platform-utility",
          "arn:aws:ecr:${terraform.workspace}:${data.aws_caller_identity.current.account_id}:repository/amazon/aws-cli",
          "arn:aws:ecr:${terraform.workspace}:${data.aws_caller_identity.current.account_id}:repository/busybox",
          "arn:aws:ecr:${terraform.workspace}:${data.aws_caller_identity.current.account_id}:repository/eks_onprem_bot_plugins"
        ]
      }
    ]
  })

  tags = merge(
    tomap({
      "Name"        = var.iam-pol-name
      "Notes"       = var.iam-pol-notes
      "CreatedDate" = var.created-date
      "CreatedBy"   = var.created-by
    }),
    var.default-tags
  )

  lifecycle {
    ignore_changes = [tags["CreatedDate"], tags["CreatedBy"]]
  }
}