locals {
  common_tags = var.accenture ? {
    CustomerEnterpriseID  = var.CustomerEnterpriseID
    LaunchSource          = "terraform"
    ClientName            = var.ClientName
    WBSECode              = var.WBSEcode
    Environment           = var.environment
    Initiative            = var.initiative
    ServiceEndDate        = var.service_end_date
    SecondaryPOC          = var.secondary_poc
    AIRID                 = var.AIRID
  } : var.tag_map

  re_tags = merge(local.common_tags, {
    ApplicationName = "GenWizard4 RE"
  })

  timestamp = "${timestamp()}"
}

data "aws_availability_zones" "available_az" {
  state = "available"
}

data "aws_caller_identity" "current" {}
data "aws_region" "current" {}

# ---------------------------------------------------------------------------
# LOCAL ALIASES — for cleaner references throughout this file
# ---------------------------------------------------------------------------
locals {
  # Networking
  # If client-vpc-subnets-info.env was detected by main.sh, var.existing_* will be
  # populated and used directly. Otherwise falls back to stg1 remote state outputs.
  vpc_id       = var.existing_vpc_id != ""          ? var.existing_vpc_id          : data.terraform_remote_state.cloudshell.outputs.vpc_id
  subnet_app_a = var.existing_subnet_app_a_id != "" ? var.existing_subnet_app_a_id : data.terraform_remote_state.cloudshell.outputs.subnet_app_a_id
  subnet_app_b = var.existing_subnet_app_b_id != "" ? var.existing_subnet_app_b_id : data.terraform_remote_state.cloudshell.outputs.subnet_app_b_id
  subnet_db_a  = var.existing_subnet_db_a_id != ""  ? var.existing_subnet_db_a_id  : data.terraform_remote_state.cloudshell.outputs.subnet_db_a_id
  subnet_db_b  = var.existing_subnet_db_b_id != ""  ? var.existing_subnet_db_b_id  : data.terraform_remote_state.cloudshell.outputs.subnet_db_b_id

  # KMS
  kms_ebs_arn         = data.terraform_remote_state.cloudshell.outputs.kms_ebs_arn
  kms_eks_arn         = data.terraform_remote_state.cloudshell.outputs.kms_eks_arn
  kms_efs_arn         = data.terraform_remote_state.cloudshell.outputs.kms_efs_arn
  kms_rds_arn         = data.terraform_remote_state.cloudshell.outputs.kms_rds_arn
  kms_elasticache_arn = data.terraform_remote_state.cloudshell.outputs.kms_elasticache_arn
  kms_secmgr_arn      = data.terraform_remote_state.cloudshell.outputs.kms_secmgr_arn

  # Security Groups
  secgrp_eks_id         = data.terraform_remote_state.cloudshell.outputs.secgrp_eks_id
  secgrp_assets_node_id = data.terraform_remote_state.cloudshell.outputs.secgrp_assets_node_id
  secgrp_agents_node_id = data.terraform_remote_state.cloudshell.outputs.secgrp_agents_node_id
  secgrp_km_node_id     = data.terraform_remote_state.cloudshell.outputs.secgrp_km_node_id
  secgrp_sw_node_id     = data.terraform_remote_state.cloudshell.outputs.secgrp_sw_node_id
  secgrp_re_node_id     = data.terraform_remote_state.cloudshell.outputs.secgrp_re_node_id
  secgrp_am_node_id     = data.terraform_remote_state.cloudshell.outputs.secgrp_am_node_id
  secgrp_efs_id         = data.terraform_remote_state.cloudshell.outputs.secgrp_efs_id
  secgrp_rds_id         = data.terraform_remote_state.cloudshell.outputs.secgrp_rds_id
  secgrp_redis_id       = data.terraform_remote_state.cloudshell.outputs.secgrp_redis_id

  # Misc
  secrets_manager_arn = data.terraform_remote_state.cloudshell.outputs.secrets_manager_arn
  secrets_manager_id  = data.terraform_remote_state.cloudshell.outputs.secrets_manager_id
  keypair_name        = data.terraform_remote_state.cloudshell.outputs.keypair_name

  # ---------------------------------------------------------------------------
  # Reverse Engineering (RE) — auto-derived from stg1.
  # ---------------------------------------------------------------------------
  create_re = local.secgrp_re_node_id != ""

  # ---------------------------------------------------------------------------
  # Agent Manager (AM) — auto-derived from stg1.
  # ---------------------------------------------------------------------------
  create_am_node = local.secgrp_am_node_id != ""

  # ---------------------------------------------------------------------------
  # Knowledge Manager (KM) — auto-derived from stg1.
  # ---------------------------------------------------------------------------
  create_km = local.secgrp_km_node_id != ""

  # ---------------------------------------------------------------------------
  # CODEV (Agents) — auto-derived from stg1.
  # When empty, stg2 also skips RDS, ElastiCache, and all dependent resources.
  # ---------------------------------------------------------------------------
  create_codev = local.secgrp_agents_node_id != ""
}

# ---------------------------------------------------------------------------
# EKS IAM ROLE
# ---------------------------------------------------------------------------
module "eks-iam-role" {
  source = "./common-modules/iam/create-iam-role-eks"

  iam-role-name       = "genwizard4-role-eks-${var.ClientName}-${var.environment}"
  iam-role-notes      = "EKS IAM Role for EKS"
  iam-role-version    = "2012-10-17"
  iam-role-policy-arn = "arn:aws:iam::aws:policy/AmazonEKSClusterPolicy"

  default-tags = local.common_tags
}

# ---------------------------------------------------------------------------
# EKS CUSTOM POLICY FOR NODE GROUP
# ---------------------------------------------------------------------------
module "eks-custom-policy" {
  source = "./common-modules/iam/create-iam-custom-policy-eks"

  iam-pol-name        = "custom-policy-genwizard4-eks-node-${var.ClientName}-${var.environment}"
  iam-pol-notes       = "Custom policy permissions for genwizard4 EKS Role ${var.ClientName}-${var.environment}"
  secrets-manager-arn = local.secrets_manager_arn

  default-tags = local.common_tags
}

# ---------------------------------------------------------------------------
# EKS NODE IAM ROLE
# ---------------------------------------------------------------------------
module "eks-node-iam-role" {
  source = "./common-modules/iam/create-iam-role-eks-node"

  iam-role-name    = "role-genwizard4-eks-node-${var.ClientName}-${var.environment}"
  iam-role-notes   = "EKS Node Group IAM Role"
  iam-role-version = "2012-10-17"

  default-tags = local.common_tags
}

module "eks-node-iam-role-policy-attachment" {
  source = "./common-modules/iam/create-iam-role-policy-attachment"

  iam-policy-arn = module.eks-custom-policy.iam-policy-arn
  iam-role-name  = module.eks-node-iam-role.iam-role-name
}

module "genwizard4-kc-custom-policy" {
  source = "./common-modules/iam/create-iam-custom-policy-genwizard4-kc-policy"

  iam-pol-name        = "custom-policy-genwizard4-kc-policy-${var.ClientName}-${var.environment}"
  iam-pol-notes       = "Custom policy permissions for genwizard4-kc Role ${var.ClientName}-${var.environment}"
  secrets-manager-arn = local.secrets_manager_arn
  kms_secmgr_arn      = local.kms_secmgr_arn
  default-tags        = local.common_tags
}

module "genwizard4-kc-iam-role" {
  source = "./common-modules/iam/create-iam-role-genwizard4-kc-role"

  iam-role-name       = "role-genwizard4-kc-${var.ClientName}-${var.environment}"
  iam-role-notes      = "IAM Role for Keycloak to access Secrets Manager"
  iam-role-version    = "2012-10-17"
  oidc_issuer_url     = module.eks-cluster.cluster_oidc_issuer_url
  iam-role-policy-arn = [module.genwizard4-kc-custom-policy.iam-policy-arn]

  default-tags = local.common_tags
}

# ---------------------------------------------------------------------------
# EKS CLUSTER
# ---------------------------------------------------------------------------
module "eks-cluster" {
  source = "./common-modules/eks/eks-cluster"

  eks-cluster-name    = "genwizard4-eks-${var.ClientName}-${var.environment}"
  cluster-version     = "1.34"
  cluster-role        = module.eks-iam-role.iam-role-arn
  eks-cluster-subnet  = [local.subnet_app_a, local.subnet_app_b]
  eks-cluster-sg      = [local.secgrp_eks_id]
  authentication-mode = "API_AND_CONFIG_MAP"
  initiative          = "genwizard4"

  default-tags = local.common_tags
}

# ---------------------------------------------------------------------------
# EKS LAUNCH TEMPLATES
# ---------------------------------------------------------------------------

# Assets
module "eks-lt-genwizard4-assets" {
  source = "./common-modules/eks/eks-launch-template"

  launch-template-name   = "lt-genwizard4-${var.ClientName}-${var.environment}-assets"
  ami-id                 = var.eks_ami
  instance-type          = var.node_instance_type
  eks-cluster-name       = module.eks-cluster.cluster_name
  eks-cluster-ca         = module.eks-cluster.cluster_certificate_auth
  eks-cluster-endpoint   = module.eks-cluster.cluster_endpoint
  vpc-security-group-ids = [local.secgrp_assets_node_id]
  keypair                = local.keypair_name
  description            = "Launch template for EKS Cluster"
  kms-ebs-arn            = local.kms_ebs_arn
  volume-type            = "gp3"
  ebs-root-size          = var.eks_lt_node_volume_size
  instance-name          = "lt-genwizard4-assets-${var.ClientName}-${var.environment}"

  default-tags = local.common_tags
}

# Agents (CODEV)
module "eks-lt-genwizard4-agents" {
  source = "./common-modules/eks/eks-launch-template"
  count  = local.create_codev ? 1 : 0

  launch-template-name   = "lt-genwizard4-${var.ClientName}-${var.environment}-agents"
  ami-id                 = var.eks_ami
  instance-type          = var.node_instance_type
  eks-cluster-name       = module.eks-cluster.cluster_name
  eks-cluster-ca         = module.eks-cluster.cluster_certificate_auth
  eks-cluster-endpoint   = module.eks-cluster.cluster_endpoint
  vpc-security-group-ids = [local.secgrp_agents_node_id]
  keypair                = local.keypair_name
  description            = "Launch template for EKS Cluster"
  kms-ebs-arn            = local.kms_ebs_arn
  volume-type            = "gp3"
  ebs-root-size          = var.eks_lt_node_volume_size
  instance-name          = "lt-genwizard4-agents-${var.ClientName}-${var.environment}"

  default-tags = local.common_tags
}

# KM
module "eks-lt-genwizard4-km" {
  source = "./common-modules/eks/eks-launch-template"
  count  = local.create_km ? 1 : 0

  launch-template-name   = "lt-genwizard4-${var.ClientName}-${var.environment}-km"
  ami-id                 = var.eks_ami
  instance-type          = var.node_instance_type
  eks-cluster-name       = module.eks-cluster.cluster_name
  eks-cluster-ca         = module.eks-cluster.cluster_certificate_auth
  eks-cluster-endpoint   = module.eks-cluster.cluster_endpoint
  vpc-security-group-ids = [local.secgrp_km_node_id]
  keypair                = local.keypair_name
  description            = "Launch template for EKS Cluster"
  kms-ebs-arn            = local.kms_ebs_arn
  volume-type            = "gp3"
  ebs-root-size          = var.eks_lt_node_volume_size
  instance-name          = "lt-genwizard-km-${var.ClientName}-${var.environment}"

  default-tags = local.common_tags
}

# System Workload
module "eks-lt-genwizard4-system-workload" {
  source = "./common-modules/eks/eks-launch-template"

  launch-template-name   = "lt-genwizard4-${var.ClientName}-${var.environment}-system-workload"
  ami-id                 = var.eks_ami
  instance-type          = var.node_instance_type
  eks-cluster-name       = module.eks-cluster.cluster_name
  eks-cluster-ca         = module.eks-cluster.cluster_certificate_auth
  eks-cluster-endpoint   = module.eks-cluster.cluster_endpoint
  vpc-security-group-ids = [local.secgrp_sw_node_id]
  keypair                = local.keypair_name
  description            = "Launch template for EKS Cluster"
  kms-ebs-arn            = local.kms_ebs_arn
  volume-type            = "gp3"
  ebs-root-size          = var.eks_lt_node_volume_size
  instance-name          = "lt-genwizard4-system-workload-${var.ClientName}-${var.environment}"

  default-tags = local.common_tags
}

# RE (genwizard4-re)
module "eks-lt-genwizard4-re" {
  source = "./common-modules/eks/eks-launch-template"
  count  = local.create_re ? 1 : 0

  launch-template-name   = "lt-genwizard4-re-${var.ClientName}-${var.environment}"
  ami-id                 = var.eks_ami
  instance-type          = "m5.2xlarge"
  eks-cluster-name       = module.eks-cluster.cluster_name
  eks-cluster-ca         = module.eks-cluster.cluster_certificate_auth
  eks-cluster-endpoint   = module.eks-cluster.cluster_endpoint
  vpc-security-group-ids = [local.secgrp_re_node_id]
  keypair                = local.keypair_name
  description            = "Launch template for EKS Cluster"
  kms-ebs-arn            = local.kms_ebs_arn
  volume-type            = "gp3"
  ebs-root-size          = 250
  instance-name          = "lt-genwizard4-re-${var.ClientName}-${var.environment}"

  default-tags = local.re_tags
}

# Agent Manager
module "eks-lt-genwizard4-agent-manager" {
  source = "./common-modules/eks/eks-launch-template"
  count  = local.create_am_node ? 1 : 0

  launch-template-name   = "lt-genwizard4-${var.ClientName}-${var.environment}-agent-manager"
  ami-id                 = var.eks_ami
  instance-type          = "m5.2xlarge"
  eks-cluster-name       = module.eks-cluster.cluster_name
  eks-cluster-ca         = module.eks-cluster.cluster_certificate_auth
  eks-cluster-endpoint   = module.eks-cluster.cluster_endpoint
  vpc-security-group-ids = [local.secgrp_am_node_id]
  keypair                = local.keypair_name
  description            = "Launch template for EKS Agent Manager node group"
  kms-ebs-arn            = local.kms_ebs_arn
  volume-type            = "gp3"
  ebs-root-size          = 100
  instance-name          = "lt-genwizard4-agent-manager-${var.ClientName}-${var.environment}"

  default-tags = local.common_tags
}

# ---------------------------------------------------------------------------
# EKS ADD-ONS (before node groups)
# ---------------------------------------------------------------------------
module "eks-addon-vpccni" {
  source           = "./common-modules/eks/eks-add-on"
  eks-cluster-name = module.eks-cluster.cluster_name
  addon-name       = "vpc-cni"
}

module "eks-addon-kubeproxy" {
  source           = "./common-modules/eks/eks-add-on"
  eks-cluster-name = module.eks-cluster.cluster_name
  addon-name       = "kube-proxy"
}

# ---------------------------------------------------------------------------
# EKS NODE GROUPS
# ---------------------------------------------------------------------------

# Assets
module "eks-node-group-assets" {
  source = "./common-modules/eks/eks-node-group"

  eks-cluster-name = module.eks-cluster.cluster_name
  node-group-name  = "genwizard4-${var.ClientName}-${var.environment}-assets-nodegroup"
  node-group-role  = module.eks-node-iam-role.iam-role-arn
  eks-subnets      = [local.subnet_app_a, local.subnet_app_b]
  desired-size     = "2"
  max-size         = "8"
  min-size         = "2"
  lt-id            = module.eks-lt-genwizard4-assets.id
  lt-version       = "$Latest"
  node-group-notes = "genwizard4-${var.ClientName}-${var.environment} Assets node group"

  default-tags = local.common_tags
  depends_on = [
    module.eks-cluster,
    module.eks-node-iam-role-policy-attachment,
    module.eks-lt-genwizard4-assets
  ]
}

# Agents (CODEV)
module "eks-node-group-agents" {
  source = "./common-modules/eks/eks-node-group"
  count  = local.create_codev ? 1 : 0

  eks-cluster-name = module.eks-cluster.cluster_name
  node-group-name  = "genwizard4-${var.ClientName}-${var.environment}-agents-nodegroup"
  node-group-role  = module.eks-node-iam-role.iam-role-arn
  eks-subnets      = [local.subnet_app_a, local.subnet_app_b]
  desired-size     = "5"
  max-size         = "8"
  min-size         = "3"
  lt-id            = module.eks-lt-genwizard4-agents[0].id
  lt-version       = "$Latest"
  node-group-notes = "genwizard4 Agents node group"

  default-tags = local.common_tags
  depends_on = [
    module.eks-cluster,
    module.eks-node-iam-role-policy-attachment,
    module.eks-lt-genwizard4-agents
  ]
}

# KM
module "eks-node-group-km" {
  source = "./common-modules/eks/eks-node-group"
  count  = local.create_km ? 1 : 0

  eks-cluster-name = module.eks-cluster.cluster_name
  node-group-name  = "genwizard4-${var.ClientName}-${var.environment}-km-nodegroup"
  node-group-role  = module.eks-node-iam-role.iam-role-arn
  eks-subnets      = [local.subnet_app_a, local.subnet_app_b]
  desired-size     = "2"
  max-size         = "8"
  min-size         = "2"
  lt-id            = module.eks-lt-genwizard4-km[0].id
  lt-version       = "$Latest"
  node-group-notes = "genwizard4 KM node group"

  default-tags = local.common_tags
  depends_on = [
    module.eks-cluster,
    module.eks-node-iam-role-policy-attachment,
    module.eks-lt-genwizard4-km
  ]
}

# System Workload
module "eks-node-group-system-workload" {
  source = "./common-modules/eks/eks-node-group"

  eks-cluster-name = module.eks-cluster.cluster_name
  node-group-name  = "genwizard4-${var.ClientName}-${var.environment}-system-workload-nodegroup"
  node-group-role  = module.eks-node-iam-role.iam-role-arn
  eks-subnets      = [local.subnet_app_a, local.subnet_app_b]
  desired-size     = "2"
  max-size         = "8"
  min-size         = "2"
  lt-id            = module.eks-lt-genwizard4-system-workload.id
  lt-version       = "$Latest"
  node-group-notes = "genwizard4 System Workload node group"

  default-tags = local.common_tags
  depends_on = [
    module.eks-cluster,
    module.eks-node-iam-role-policy-attachment,
    module.eks-lt-genwizard4-system-workload
  ]
}

# RE (genwizard4-re)
module "eks-node-group-re" {
  source = "./common-modules/eks/eks-node-group"
  count  = local.create_re ? 1 : 0

  eks-cluster-name = module.eks-cluster.cluster_name
  node-group-name  = "genwizard4-re-${var.ClientName}-${var.environment}-nodegroup"
  node-group-role  = module.eks-node-iam-role.iam-role-arn
  eks-subnets      = [local.subnet_app_a, local.subnet_app_b]
  desired-size     = "2"
  max-size         = "4"
  min-size         = "2"
  lt-id            = module.eks-lt-genwizard4-re[0].id
  lt-version       = "$Latest"
  node-group-notes = "genwizard4 RE node group"

  default-tags = local.re_tags
  depends_on = [
    module.eks-cluster,
    module.eks-node-iam-role-policy-attachment,
    module.eks-lt-genwizard4-re
  ]
}

# Agent Manager
module "eks-node-group-agent-manager" {
  source = "./common-modules/eks/eks-node-group"
  count  = local.create_am_node ? 1 : 0

  eks-cluster-name = module.eks-cluster.cluster_name
  node-group-name  = "genwizard4-${var.ClientName}-${var.environment}-agent-manager-nodegroup"
  node-group-role  = module.eks-node-iam-role.iam-role-arn
  eks-subnets      = [local.subnet_app_a, local.subnet_app_b]
  desired-size     = "2"
  max-size         = "4"
  min-size         = "2"
  lt-id            = module.eks-lt-genwizard4-agent-manager[0].id
  lt-version       = "$Latest"
  node-group-notes = "genwizard4 Agent Manager node group"

  default-tags = local.common_tags
  depends_on = [
    module.eks-cluster,
    module.eks-node-iam-role-policy-attachment,
    module.eks-lt-genwizard4-agent-manager
  ]
}

# ---------------------------------------------------------------------------
# EKS ADD-ONS (after node groups)
# ---------------------------------------------------------------------------
module "eks-addon-coredns" {
  source           = "./common-modules/eks/eks-add-on-with-dependson"
  eks-cluster-name = module.eks-cluster.cluster_name
  addon-name       = "coredns"
  depends-on       = [module.eks-node-group-assets, module.eks-node-group-agents, module.eks-node-group-km, module.eks-node-group-system-workload, module.eks-node-group-re]
}

module "eks-addon-node-monitoring-agent" {
  source           = "./common-modules/eks/eks-add-on-with-dependson"
  eks-cluster-name = module.eks-cluster.cluster_name
  addon-name       = "eks-node-monitoring-agent"
  depends-on       = [module.eks-node-group-assets, module.eks-node-group-agents, module.eks-node-group-km, module.eks-node-group-system-workload, module.eks-node-group-re]
}

module "eks-addon-pod-identity-agent" {
  source           = "./common-modules/eks/eks-add-on-with-dependson"
  eks-cluster-name = module.eks-cluster.cluster_name
  addon-name       = "eks-pod-identity-agent"
  depends-on       = [module.eks-node-group-assets, module.eks-node-group-agents, module.eks-node-group-km, module.eks-node-group-system-workload, module.eks-node-group-re]
}

module "eks-addon-efs-csi-driver" {
  source           = "./common-modules/eks/eks-add-on-with-dependson"
  eks-cluster-name = module.eks-cluster.cluster_name
  addon-name       = "aws-efs-csi-driver"
  depends-on       = [module.eks-node-group-assets, module.eks-node-group-agents, module.eks-node-group-km, module.eks-node-group-system-workload, module.eks-node-group-re]
}

module "eks-addon-metric-server" {
  source           = "./common-modules/eks/eks-add-on-with-dependson-v2"
  eks-cluster-name = module.eks-cluster.cluster_name
  addon-name       = "metrics-server"
  depends-on       = [module.eks-node-group-assets, module.eks-node-group-agents, module.eks-node-group-km, module.eks-node-group-system-workload, module.eks-node-group-re]
  configuration-values = jsonencode({
    tolerations = [
      {
        key      = "CriticalAddonsOnly"
        operator = "Equal"
        value    = "true"
        effect   = "NoSchedule"
      }
    ]
  })
}

# ---------------------------------------------------------------------------
# EKS IAM ACCESS ENTRIES
# ---------------------------------------------------------------------------

module "eks-access-entries" {
  source       = "./common-modules/eks/eks-access-entries"
  cluster_name = module.eks-cluster.cluster_name

  access_entries = [
    {
      name              = "TechArch"
      principal_arn     = "arn:aws:iam::${data.aws_caller_identity.current.account_id}:role/TechArch"
      policy_arn        = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSClusterAdminPolicy"
      kubernetes_groups = []
      eks_access_type   = "STANDARD"
    },
    {
      name              = "SecurityRemediation"
      principal_arn     = "arn:aws:iam::${data.aws_caller_identity.current.account_id}:role/SecurityRemediation"
      policy_arn        = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSClusterAdminPolicy"
      kubernetes_groups = []
      eks_access_type   = "STANDARD"
    }
  ]
}

# ---------------------------------------------------------------------------
# EKS OIDC + EBS CSI DRIVER
# ---------------------------------------------------------------------------
module "eks-oidc-provider" {
  source         = "./common-modules/iam/create-iam-openid-connect-provider"
  client-id-list = ["sts.amazonaws.com"]
  url            = module.eks-cluster.cluster_oidc_issuer_url

  default-tags = local.common_tags
}

module "eks-addon-ebs-csi-driver" {
  source           = "./common-modules/eks/eks-add-on-ebs-csi-driver"
  eks-cluster-name = module.eks-cluster.cluster_name
  addon-name       = "aws-ebs-csi-driver"
  depends-on       = [module.eks-node-group-assets, module.eks-node-group-agents, module.eks-node-group-km, module.eks-node-group-system-workload, module.eks-node-group-re, module.eks-oidc-provider]
  oidc_issuer_url  = module.eks-cluster.cluster_oidc_issuer_url
  environment      = var.environment
  clientname       = var.ClientName
  default-tags     = local.common_tags
}

# ---------------------------------------------------------------------------
# EKS LOAD BALANCER CONTROLLER
# ---------------------------------------------------------------------------
module "eks-cluster-lb-controller" {
  source = "./common-modules/lb_controller"

  providers = {
    kustomization = kustomization
  }

  eks-cluster-name              = module.eks-cluster.cluster_name
  oidc_issuer_url               = module.eks-cluster.cluster_oidc_issuer_url
  lb-controller-pol-name-prefix = "genwizard4-${var.ClientName}-${var.environment}"
  lb-controller-iam-role-notes  = "Policy for the AWS Load Balancer Controller that allows it to make calls to AWS APIs on your behalf."

  default-tags = local.common_tags
}

# ---------------------------------------------------------------------------
# EKS CLUSTER AUTOSCALER
# ---------------------------------------------------------------------------
module "eks-cluster-autoscaler" {
  source = "./common-modules/cluster-autoscaler"

  eks-cluster-name  = module.eks-cluster.cluster_name
  oidc_issuer_url   = module.eks-cluster.cluster_oidc_issuer_url
  ca-name-prefix    = "genwizard4-${var.ClientName}-${var.environment}"
  ca-iam-role-notes = "IRSA role for Kubernetes Cluster Autoscaler to manage EKS-managed ASGs."
  aws_account_id    = data.aws_caller_identity.current.account_id
  aws_region_name   = data.aws_region.current.name

  default-tags = local.common_tags

  depends_on = [
    module.eks-node-group-assets,
    module.eks-node-group-agents,
    module.eks-node-group-km,
    module.eks-node-group-system-workload,
    module.eks-node-group-re,
    module.eks-node-group-agent-manager,
    module.eks-oidc-provider,
  ]
}

# ---------------------------------------------------------------------------
# EFS (genwizard4-re)
# ---------------------------------------------------------------------------
module "genwizard4-re-efs" {
  source = "./common-modules/efs/create-efs-elastic"
  count  = local.create_re ? 1 : 0

  efs_name         = "genwizard4-re-efs-${var.ClientName}-${var.environment}"
  efs_notes        = "EFS for GenWizard4 RE"
  kms_arn          = local.kms_efs_arn
  throughput_mode  = "elastic"
  performance_mode = "generalPurpose"
  transition_to_ia = "AFTER_30_DAYS"
  subnet_ids = {
    lu1 = local.subnet_app_a
    le2 = local.subnet_app_b
  }
  security_group_ids = [local.secgrp_efs_id]
  eks-node-role      = module.eks-node-iam-role.iam-role-name

  default-tags = local.re_tags
  created-date = "${local.timestamp}"
  created-by   = var.created_by
}

# ---------------------------------------------------------------------------
# EBS Volumes (genwizard4-re)
# ---------------------------------------------------------------------------
module "genwizard4-re-ebs-datadir-mongodb-0" {
  source = "./common-modules/ebs/create-ebs"
  count  = local.create_re ? 1 : 0

  cluster_name    = module.eks-cluster.cluster_name
  ebs-name        = "genwizard4-re-ebs-${var.ClientName}-datadir-mongodb-0"
  create_ebs      = true
  kms_arn         = local.kms_ebs_arn
  ebs_az          = data.aws_availability_zones.available_az.names[0]
  ebs_size        = 15
  ebs_snapshot_id = null

  default-tags = local.re_tags
  depends_on   = [module.eks-cluster]
}

module "genwizard4-re-ebs-datadir-mongodb-1" {
  source = "./common-modules/ebs/create-ebs"
  count  = local.create_re ? 1 : 0

  cluster_name    = module.eks-cluster.cluster_name
  ebs-name        = "genwizard4-re-ebs-${var.ClientName}-datadir-mongodb-1"
  create_ebs      = true
  kms_arn         = local.kms_ebs_arn
  ebs_az          = data.aws_availability_zones.available_az.names[0]
  ebs_size        = 15
  ebs_snapshot_id = null

  default-tags = local.re_tags
  depends_on   = [module.eks-cluster]
}

module "genwizard4-re-ebs-genwiz-redis-stack" {
  source = "./common-modules/ebs/create-ebs"
  count  = local.create_re ? 1 : 0

  cluster_name    = module.eks-cluster.cluster_name
  ebs-name        = "genwizard4-re-ebs-${var.ClientName}-genwiz-redis-stack"
  create_ebs      = true
  kms_arn         = local.kms_ebs_arn
  ebs_az          = data.aws_availability_zones.available_az.names[0]
  ebs_size        = 20
  ebs_snapshot_id = null

  default-tags = local.re_tags
  depends_on   = [module.eks-cluster]
}

module "genwizard4-re-ebs-keycloak-postgres-pvc" {
  source = "./common-modules/ebs/create-ebs"
  count  = local.create_re ? 1 : 0

  cluster_name    = module.eks-cluster.cluster_name
  ebs-name        = "genwizard4-re-ebs-${var.ClientName}-keycloak-postgres-pvc"
  create_ebs      = true
  kms_arn         = local.kms_ebs_arn
  ebs_az          = data.aws_availability_zones.available_az.names[0]
  ebs_size        = 1
  ebs_snapshot_id = null

  default-tags = local.re_tags
  depends_on   = [module.eks-cluster]
}

module "genwizard4-re-ebs-prometheus-keda-server" {
  source = "./common-modules/ebs/create-ebs"
  count  = local.create_re ? 1 : 0

  cluster_name    = module.eks-cluster.cluster_name
  ebs-name        = "genwizard4-re-ebs-${var.ClientName}-prometheus-keda-server"
  create_ebs      = true
  kms_arn         = local.kms_ebs_arn
  ebs_az          = data.aws_availability_zones.available_az.names[0]
  ebs_size        = 16
  ebs_snapshot_id = null

  default-tags = local.re_tags
  depends_on   = [module.eks-cluster]
}

module "genwizard4-re-ebs-redis-falkor-master-0" {
  source = "./common-modules/ebs/create-ebs"
  count  = local.create_re ? 1 : 0

  cluster_name    = module.eks-cluster.cluster_name
  ebs-name        = "genwizard4-re-ebs-${var.ClientName}-redis-data-falkor-database-redis-master-0"
  create_ebs      = true
  kms_arn         = local.kms_ebs_arn
  ebs_az          = data.aws_availability_zones.available_az.names[0]
  ebs_size        = 8
  ebs_snapshot_id = null

  default-tags = local.re_tags
  depends_on   = [module.eks-cluster]
}

module "genwizard4-re-ebs-redis-falkor-replicas-0" {
  source = "./common-modules/ebs/create-ebs"
  count  = local.create_re ? 1 : 0

  cluster_name    = module.eks-cluster.cluster_name
  ebs-name        = "genwizard4-re-ebs-${var.ClientName}-redis-data-falkor-database-redis-replicas-0"
  create_ebs      = true
  kms_arn         = local.kms_ebs_arn
  ebs_az          = data.aws_availability_zones.available_az.names[0]
  ebs_size        = 8
  ebs_snapshot_id = null

  default-tags = local.re_tags
  depends_on   = [module.eks-cluster]
}

module "genwizard4-re-ebs-redis-falkor-replicas-1" {
  source = "./common-modules/ebs/create-ebs"
  count  = local.create_re ? 1 : 0

  cluster_name    = module.eks-cluster.cluster_name
  ebs-name        = "genwizard4-re-ebs-${var.ClientName}-redis-data-falkor-database-redis-replicas-1"
  create_ebs      = true
  kms_arn         = local.kms_ebs_arn
  ebs_az          = data.aws_availability_zones.available_az.names[0]
  ebs_size        = 8
  ebs_snapshot_id = null

  default-tags = local.re_tags
  depends_on   = [module.eks-cluster]
}

module "genwizard4-re-ebs-redis-falkor-replicas-2" {
  source = "./common-modules/ebs/create-ebs"
  count  = local.create_re ? 1 : 0

  cluster_name    = module.eks-cluster.cluster_name
  ebs-name        = "genwizard4-re-ebs-${var.ClientName}-redis-data-falkor-database-redis-replicas-2"
  create_ebs      = true
  kms_arn         = local.kms_ebs_arn
  ebs_az          = data.aws_availability_zones.available_az.names[0]
  ebs_size        = 8
  ebs_snapshot_id = null

  default-tags = local.re_tags
  depends_on   = [module.eks-cluster]
}

module "genwizard4-re-ebs-vaultdata" {
  source = "./common-modules/ebs/create-ebs"
  count  = local.create_re ? 1 : 0

  cluster_name    = module.eks-cluster.cluster_name
  ebs-name        = "genwizard4-re-ebs-${var.ClientName}-vaultdata"
  create_ebs      = true
  kms_arn         = local.kms_ebs_arn
  ebs_az          = data.aws_availability_zones.available_az.names[0]
  ebs_size        = 2
  ebs_snapshot_id = null

  default-tags = local.re_tags
  depends_on   = [module.eks-cluster]
}

# ---------------------------------------------------------------------------
# RDS
# ---------------------------------------------------------------------------
module "genwizard-password4" {
  source           = "./common-modules/random-pw-generator"
  count            = local.create_codev ? 1 : 0
  password-length  = 16
  min-special-char = 3
}

module "redis-token" {
  source           = "./common-modules/random-pw-generator-redis"
  count            = local.create_codev ? 1 : 0
  password-length  = 16
  min-special-char = 3
}

module "rds-secrets-mgr-value-genwizard4" {
  source     = "./common-modules/secrets-manager/secmgr-combined"
  count      = local.create_codev ? 1 : 0
  secrets-id = local.secrets_manager_id
  username   = "postgres_${replace(var.ClientName, "-", "_")}_${var.environment}_admin"
  password   = module.genwizard-password4[0].result
  token      = module.redis-token[0].result
}

data "aws_secretsmanager_secret_version" "creds-genwizard4" {
  count     = local.create_codev ? 1 : 0
  secret_id = local.secrets_manager_arn
  depends_on = [
    module.rds-secrets-mgr-value-genwizard4
  ]
}

locals {
  db_creds_genwizard4 = try(
    jsondecode(data.aws_secretsmanager_secret_version.creds-genwizard4[0].secret_string),
    { Username = "", Password = "", Token = "" }
  )
}

module "postgres-rds-db-subnet-genwizard4" {
  source             = "./common-modules/rds/create-rds-db-subnets"
  count              = local.create_codev ? 1 : 0
  db-subnet-grp-name = "db-subnet-genwizard4-${var.ClientName}-${var.environment}"
  subnet-a           = local.subnet_app_a
  subnet-b           = local.subnet_app_b
  env-type           = "${var.ClientName}-${var.environment}"
}

module "postgres-pg-genwizard4" {
  source             = "./common-modules/rds/create-rds-parameter-grp"
  count              = local.create_codev ? 1 : 0
  db-param-grp-name  = "rds-pg-genwizard4-${var.ClientName}-${var.environment}"
  param-group-family = "postgres17"
  initiative         = "genwizard4"
  env-type           = "${var.ClientName}-${var.environment}"
}

module "rds-postgres-genwizard4" {
  source = "./common-modules/rds/create-rds-db-instance"
  count  = local.create_codev ? 1 : 0

  rds-db-engine          = "postgres"
  rds-db-engine-version  = "17.5"
  license-model          = "postgresql-license"
  db-instance-identifier = "rds-pg-genwizard4-${var.ClientName}-${var.environment}"
  db-instance-name       = "rds_pg_genwizard4_${replace(var.ClientName, "-", "_")}_${var.environment}"
  masterdb-username      = local.db_creds_genwizard4.Username
  masterdb-password      = local.db_creds_genwizard4.Password
  db-instance-class      = var.rds_instance_class_type
  db-storage-type        = "gp2"
  db-storage-size        = var.db_storage_size
  max-allocated-storage  = 1000
  db-subnet-grp-name     = module.postgres-rds-db-subnet-genwizard4[0].id
  param-grp-name         = module.postgres-pg-genwizard4[0].id
  multi_az               = true
  rds-db-sg              = [local.secgrp_rds_id]
  rds-port               = 5432
  rds-kms-id             = local.kms_rds_arn
  rds-cw-logexports      = ["postgresql", "upgrade"]
  final-snapshot-name    = "snap-final-rds-pg-genwizard4-${var.ClientName}-${var.environment}"
  env-type               = var.environment

  default-tags = local.common_tags
  created-date = "${local.timestamp}"
  created-by   = var.created_by
}

# ---------------------------------------------------------------------------
# ELASTICACHE REDIS
# ---------------------------------------------------------------------------
module "cw-log-elasticache-genwizard4-redis" {
  source                 = "./common-modules/cloudwatch/cloudwatch_log_group"
  count                  = local.create_codev ? 1 : 0
  cw-log-group-name      = "aws-redis-logs-genwizard4-${var.ClientName}-${var.environment}"
  cw-log-group-retention = 180
  cw-log-group-notes     = "Logs for genwizard4 ElastiCache Redis"

  default-tags = local.common_tags
  created-date = "${local.timestamp}"
  created-by   = var.created_by
}

module "genwizard4-subnet-group" {
  source             = "./common-modules/elasticache/elasticache-subnet-grp"
  count              = local.create_codev ? 1 : 0
  subnet-group-name  = "genwizard4-${var.ClientName}-${var.environment}-redis-subnet-grp"
  subnet-group-notes = "Subnet Group for genwizard4-${var.ClientName}-${var.environment} ElastiCache Redis"
  subnet-ids         = [local.subnet_app_a, local.subnet_app_b]

  default-tags = local.common_tags
  created-date = "${local.timestamp}"
  created-by   = var.created_by
}

module "genwizard4-param-group" {
  source                = "./common-modules/elasticache/elasticache-pg"
  count                 = local.create_codev ? 1 : 0
  parameter-group-name  = "genwizard4-${var.ClientName}-${var.environment}-redis-param-group"
  parameter-group-notes = "Parameter Group for genwizard4-${var.ClientName}-${var.environment} ElastiCache Redis"
  elasticache-family    = "redis7"

  default-tags = local.common_tags
  created-date = "${local.timestamp}"
  created-by   = var.created_by
}

module "genwizard4-elasticache-redis" {
  source = "./common-modules/elasticache/elasticache-cluster"
  count  = local.create_codev ? 1 : 0

  replication-group-id       = "genwizard4-${var.ClientName}-${var.environment}-redis"
  description                = "ElastiCache Redis for genwizard4-${var.ClientName}-${var.environment}"
  preferred-cluster-az       = var.preferred_cluster_az
  automatic-failover-enabled = false
  multi-az                   = false
  engine                     = "redis"
  engine-version             = "7.1"
  port                       = 6379
  parameter-group-name       = module.genwizard4-param-group[0].id
  node-type                  = var.redis_node_type
  num-cache-clusters         = var.redis_num_node
  subnet-group-name          = module.genwizard4-subnet-group[0].id
  security-group-ids         = [local.secgrp_redis_id]
  at-rest-encryption-enabled = true
  transit-encryption-enabled = true
  kms-key-id                 = local.kms_elasticache_arn
  auth-token                 = local.db_creds_genwizard4.Token
  apply-immediately          = true
  auto-minor-version-upgrade = true
  maintenance-window         = "sun:01:00-sun:02:00"
  snapshot-window            = "00:00-01:00"
  snapshot-retention-limit   = 7
  log-destination            = module.cw-log-elasticache-genwizard4-redis[0].log-group-name
  log-destination-type       = "cloudwatch-logs"
  log-format                 = "json"

  default-tags = local.common_tags
  created-date = "${local.timestamp}"
  created-by   = var.created_by
}

# ---------------------------------------------------------------------------
# WAF
# ---------------------------------------------------------------------------
module "ip-reputation-list-v4" {
  source       = "./common-modules/waf/ip-sets-address-ignored"
  ip-set-name  = "genwizard4-${var.ClientName}-${var.environment}-IPReputationListsSetIPV4"
  scope        = "REGIONAL"
  ip-version   = "IPV4"
  description  = "Block blacklist for IPV4 addresses"
  ip-addresses = []
  created-by   = var.created_by
  created-date = "${local.timestamp}"
  default-tags = local.common_tags
}

module "ip-reputation-list-v6" {
  source       = "./common-modules/waf/ip-sets-address-ignored"
  ip-set-name  = "genwizard4-${var.ClientName}-${var.environment}-IPReputationListsSetIPV6"
  scope        = "REGIONAL"
  ip-version   = "IPV6"
  description  = "Block blacklist for IPV6 addresses"
  ip-addresses = []
  created-by   = var.created_by
  created-date = "${local.timestamp}"
  default-tags = local.common_tags
}

module "ip-blacklist-v6" {
  source       = "./common-modules/waf/ip-sets"
  ip-set-name  = "genwizard4-${var.ClientName}-${var.environment}-BlacklistSetSetIPV6"
  scope        = "REGIONAL"
  ip-version   = "IPV6"
  description  = "IP Set for Blacklist - IPV6 addresses"
  ip-addresses = []
  created-by   = var.created_by
  created-date = "${local.timestamp}"
  default-tags = local.common_tags
}

module "ip-whitelist-v4" {
  source       = "./common-modules/waf/ip-sets"
  ip-set-name  = "genwizard4-${var.ClientName}-${var.environment}-WhitelistSetIPV4"
  scope        = "REGIONAL"
  ip-version   = "IPV4"
  description  = "IP Set for Whitelist - IPV4 addresses"
  ip-addresses = []
  created-by   = var.created_by
  created-date = "${local.timestamp}"
  default-tags = local.common_tags
}

module "ip-whitelist-v6" {
  source       = "./common-modules/waf/ip-sets"
  ip-set-name  = "genwizard4-${var.ClientName}-${var.environment}-WhitelistSetIPV6"
  scope        = "REGIONAL"
  ip-version   = "IPV6"
  description  = "IP Set for Whitelist - IPV6 addresses"
  ip-addresses = []
  created-by   = var.created_by
  created-date = "${local.timestamp}"
  default-tags = local.common_tags
}

module "genwizard4-waf" {
  source          = "./common-modules/waf/waf-automation"
  web-acl-name    = "genwizard4-${var.ClientName}-${var.environment}-waf"
  waf-description = "Custom WEB ACL for GenWizard4 Client"
  scope           = "REGIONAL"

  WAFWhitelistSetV4-arn       = module.ip-whitelist-v4.ip-set-arn
  WAFWhitelistSetV6-arn       = module.ip-whitelist-v6.ip-set-arn
  WAFBlacklistSetV6-arn       = module.ip-blacklist-v6.ip-set-arn
  WAFReputationListsSetV4-arn = module.ip-reputation-list-v4.ip-set-arn
  WAFReputationListsSetV6-arn = module.ip-reputation-list-v6.ip-set-arn

  aggregate-key-type        = "IP"
  http-flood-limit          = 19999999
  whitelist-priority        = 0
  managedcommon-priority    = 1
  managedawsiprep-priority  = 2
  managedbadinputs-priority = 3
  blacklist-priority        = 4
  httpflood-priority        = 5
  iprep-priority            = 6
  managedwindows-priority   = 7
  managedlinux-priority     = 8
  managedadmin-priority     = 9
  managedanonip-priority    = 10
  managedsql-priority       = 11
  managedphp-priority       = 12

  created-by   = var.created_by
  created-date = "${local.timestamp}"
  default-tags = local.common_tags
}

module "cw-log-genwizard4-waf-nvi" {
  source                 = "./common-modules/cloudwatch/cloudwatch_log_group"
  cw-log-group-name      = "aws-waf-logs-genwizard4-${var.ClientName}-${var.environment}-waf"
  cw-log-group-retention = 180
  cw-log-group-notes     = "Enable logging for AWS WAF WEB ACL"

  default-tags = local.common_tags
  created-date = "${local.timestamp}"
  created-by   = var.created_by
}

module "waf-log-config" {
  source                  = "./common-modules/waf/waf-logging-config"
  waf-log-destination-arn = module.cw-log-genwizard4-waf-nvi.log-group-arn
  waf-web-acl-arn         = module.genwizard4-waf.web-acl-arn
}

# ---------------------------------------------------------------------------
# ECR
# ---------------------------------------------------------------------------
module "ecr-genwizard-agents" {
  source               = "./common-modules/ecr"
  ecr-repository-name  = "genwizard-agents"
  image-tag-mutability = "MUTABLE"
  encryption-type      = "AES256"

  default-tags = local.common_tags
}

module "ecr-genwizard4-re-plantuml-server" {
  source               = "./common-modules/ecr"
  count                = local.create_re ? 1 : 0
  ecr-repository-name  = "genwizard4-re-plantuml-server"
  image-tag-mutability = "MUTABLE"
  encryption-type      = "AES256"

  default-tags = local.re_tags
}

module "ecr-genwizard4-re-vault" {
  source               = "./common-modules/ecr"
  count                = local.create_re ? 1 : 0
  ecr-repository-name  = "genwizard4-re-vault"
  image-tag-mutability = "MUTABLE"
  encryption-type      = "AES256"

  default-tags = local.re_tags
}

module "ecr-genwizard4-re-websocket" {
  source               = "./common-modules/ecr"
  count                = local.create_re ? 1 : 0
  ecr-repository-name  = "genwizard4-re-websocket"
  image-tag-mutability = "MUTABLE"
  encryption-type      = "AES256"

  default-tags = local.re_tags
}

module "ecr-genwizard4-re-a2a-host-agent" {
  source               = "./common-modules/ecr"
  count                = local.create_re ? 1 : 0
  ecr-repository-name  = "genwizard4-re-a2a-host-agent"
  image-tag-mutability = "MUTABLE"
  encryption-type      = "AES256"

  default-tags = local.re_tags
}

module "ecr-genwizard4-re-celery-flower" {
  source               = "./common-modules/ecr"
  count                = local.create_re ? 1 : 0
  ecr-repository-name  = "genwizard4-re-celery-flower"
  image-tag-mutability = "MUTABLE"
  encryption-type      = "AES256"

  default-tags = local.re_tags
}

module "ecr-genwizard4-re-agentic-client-applogicminer" {
  source               = "./common-modules/ecr"
  count                = local.create_re ? 1 : 0
  ecr-repository-name  = "genwizard4-re-agentic-client-applogicminer"
  image-tag-mutability = "MUTABLE"
  encryption-type      = "AES256"

  default-tags = local.re_tags
}

module "ecr-genwizard4-re-agentic-client-artifactgenerator" {
  source               = "./common-modules/ecr"
  count                = local.create_re ? 1 : 0
  ecr-repository-name  = "genwizard4-re-agentic-client-artifactgenerator"
  image-tag-mutability = "MUTABLE"
  encryption-type      = "AES256"

  default-tags = local.re_tags
}

module "ecr-genwizard4-re-agentic-client-planner-agent" {
  source               = "./common-modules/ecr"
  count                = local.create_re ? 1 : 0
  ecr-repository-name  = "genwizard4-re-agentic-client-planner-agent"
  image-tag-mutability = "MUTABLE"
  encryption-type      = "AES256"

  default-tags = local.re_tags
}

module "ecr-genwizard4-re-agentic-client-recon-lite" {
  source               = "./common-modules/ecr"
  count                = local.create_re ? 1 : 0
  ecr-repository-name  = "genwizard4-re-agentic-client-recon-lite"
  image-tag-mutability = "MUTABLE"
  encryption-type      = "AES256"

  default-tags = local.re_tags
}

module "ecr-genwizard4-re-api" {
  source               = "./common-modules/ecr"
  count                = local.create_re ? 1 : 0
  ecr-repository-name  = "genwizard4-re-api"
  image-tag-mutability = "MUTABLE"
  encryption-type      = "AES256"

  default-tags = local.re_tags
}

module "ecr-genwizard4-re-api-schedulesync" {
  source               = "./common-modules/ecr"
  count                = local.create_re ? 1 : 0
  ecr-repository-name  = "genwizard4-re-api-schedulesync"
  image-tag-mutability = "MUTABLE"
  encryption-type      = "AES256"

  default-tags = local.re_tags
}

module "ecr-genwizard4-re-config-agent" {
  source               = "./common-modules/ecr"
  count                = local.create_re ? 1 : 0
  ecr-repository-name  = "genwizard4-re-config-agent"
  image-tag-mutability = "MUTABLE"
  encryption-type      = "AES256"

  default-tags = local.re_tags
}

module "ecr-genwizard4-re-conversational-ui" {
  source               = "./common-modules/ecr"
  count                = local.create_re ? 1 : 0
  ecr-repository-name  = "genwizard4-re-conversational-ui"
  image-tag-mutability = "MUTABLE"
  encryption-type      = "AES256"

  default-tags = local.re_tags
}

module "ecr-genwizard4-re-gatekeeper" {
  source               = "./common-modules/ecr"
  count                = local.create_re ? 1 : 0
  ecr-repository-name  = "genwizard4-re-gatekeeper"
  image-tag-mutability = "MUTABLE"
  encryption-type      = "AES256"

  default-tags = local.re_tags
}

module "ecr-genwizard4-re-misc" {
  source               = "./common-modules/ecr"
  count                = local.create_re ? 1 : 0
  ecr-repository-name  = "genwizard4-re-misc"
  image-tag-mutability = "MUTABLE"
  encryption-type      = "AES256"

  default-tags = local.re_tags
}

module "ecr-genwizard4-re-orchestrator-ui" {
  source               = "./common-modules/ecr"
  count                = local.create_re ? 1 : 0
  ecr-repository-name  = "genwizard4-re-orchestrator-ui"
  image-tag-mutability = "MUTABLE"
  encryption-type      = "AES256"

  default-tags = local.re_tags
}

module "ecr-genwizard4-re-react-agent" {
  source               = "./common-modules/ecr"
  count                = local.create_re ? 1 : 0
  ecr-repository-name  = "genwizard4-re-react-agent"
  image-tag-mutability = "MUTABLE"
  encryption-type      = "AES256"

  default-tags = local.re_tags
}

module "ecr-genwizard4-re-redis" {
  source               = "./common-modules/ecr"
  count                = local.create_re ? 1 : 0
  ecr-repository-name  = "genwizard4-re-redis"
  image-tag-mutability = "MUTABLE"
  encryption-type      = "AES256"

  default-tags = local.re_tags
}

module "ecr-genwizard4-re-keycloak" {
  source               = "./common-modules/ecr"
  count                = local.create_re ? 1 : 0
  ecr-repository-name  = "genwizard4-re-keycloak"
  image-tag-mutability = "MUTABLE"
  encryption-type      = "AES256"

  default-tags = local.re_tags
}

module "ecr-genwizard4-re-postgres" {
  source               = "./common-modules/ecr"
  count                = local.create_re ? 1 : 0
  ecr-repository-name  = "genwizard4-re-postgres"
  image-tag-mutability = "MUTABLE"
  encryption-type      = "AES256"

  default-tags = local.re_tags
}

module "ecr-genwizard4-re-mongodhara-service" {
  source               = "./common-modules/ecr"
  count                = local.create_re ? 1 : 0
  ecr-repository-name  = "genwizard4-re-mongodhara-service"
  image-tag-mutability = "MUTABLE"
  encryption-type      = "AES256"

  default-tags = local.re_tags
}

module "ecr-genwizard4-re-mongodhara" {
  source               = "./common-modules/ecr"
  count                = local.create_re ? 1 : 0
  ecr-repository-name  = "genwizard4-re-mongodhara"
  image-tag-mutability = "MUTABLE"
  encryption-type      = "AES256"

  default-tags = local.re_tags
}

module "ecr-genwizard4-re-celery-exporter" {
  source               = "./common-modules/ecr"
  count                = local.create_re ? 1 : 0
  ecr-repository-name  = "genwizard4-re-celery-exporter"
  image-tag-mutability = "MUTABLE"
  encryption-type      = "AES256"

  default-tags = local.re_tags
}

module "ecr-genwizard4-re-falkordb" {
  source               = "./common-modules/ecr"
  count                = local.create_re ? 1 : 0
  ecr-repository-name  = "genwizard4-re-falkordb"
  image-tag-mutability = "MUTABLE"
  encryption-type      = "AES256"

  default-tags = local.re_tags
}

module "ecr-genwizard4-re-agentic-toolset-applogicminer" {
  source               = "./common-modules/ecr"
  count                = local.create_re ? 1 : 0
  ecr-repository-name  = "genwizard4-re-agentic-toolset-applogicminer"
  image-tag-mutability = "MUTABLE"
  encryption-type      = "AES256"

  default-tags = local.re_tags
}

module "ecr-genwizard4-re-agentic-toolset-artifactgenerator" {
  source               = "./common-modules/ecr"
  count                = local.create_re ? 1 : 0
  ecr-repository-name  = "genwizard4-re-agentic-toolset-artifactgenerator"
  image-tag-mutability = "MUTABLE"
  encryption-type      = "AES256"

  default-tags = local.re_tags
}

module "ecr-genwizard4-re-backend-knowledge-graph-processor" {
  source               = "./common-modules/ecr"
  count                = local.create_re ? 1 : 0
  ecr-repository-name  = "genwizard4-re-backend-knowledge-graph-processor"
  image-tag-mutability = "MUTABLE"
  encryption-type      = "AES256"

  default-tags = local.re_tags
}

module "ecr-genwizard4-re-vscode-ide-mcp-server" {
  source               = "./common-modules/ecr"
  count                = local.create_re ? 1 : 0
  ecr-repository-name  = "genwizard4-re-vscode-ide-mcp-server"
  image-tag-mutability = "MUTABLE"
  encryption-type      = "AES256"

  default-tags = local.re_tags
}

module "ecr-genwizard4-re-mongodb" {
  source               = "./common-modules/ecr"
  count                = local.create_re ? 1 : 0
  ecr-repository-name  = "genwizard4-re-mongodb"
  image-tag-mutability = "MUTABLE"
  encryption-type      = "AES256"

  default-tags = local.re_tags
}
