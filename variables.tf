# ===========================================================================
# variables.tf — Management Server
# Subnets, VPC, and networking vars are removed — sourced from remote state.
# ===========================================================================

# ---------------------------------------------------------------------------
# AWS
# ---------------------------------------------------------------------------
variable "aws_profile" {
  type        = string
  default     = ""
  description = "AWS credentials profile name (~/.aws/credentials)"
}

# ---------------------------------------------------------------------------
# ENVIRONMENT
# ---------------------------------------------------------------------------
variable "environment" {
  type        = string
  default     = ""
  description = "Deployment environment: test, staging, or prod"
}

variable "created_by" {
  type        = string
  default     = ""
  description = "Name or EID of the person running the deployment"
}

# ---------------------------------------------------------------------------
# EKS
# ---------------------------------------------------------------------------
variable "eks_ami" {
  type        = string
  default     = ""
  description = "AMI ID for EKS worker nodes (Amazon EKS-optimized AMI)"
}

variable "node_instance_type" {
  type        = string
  default     = ""
  description = "EC2 instance type for EKS node groups (e.g. m5.4xlarge)"
}

variable "eks_lt_node_volume_size" {
  type        = number
  default     = 0
  description = "EBS root volume size in GB for EKS nodes"
}


# ---------------------------------------------------------------------------
# RDS
# ---------------------------------------------------------------------------
variable "rds_instance_class_type" {
  type        = string
  default     = ""
  description = "RDS instance class (e.g. db.r6i.xlarge)"
}

variable "db_storage_size" {
  type        = number
  default     = 0
  description = "Allocated storage in GB for the RDS instance"
}

# ---------------------------------------------------------------------------
# ELASTICACHE REDIS
# ---------------------------------------------------------------------------
variable "redis_node_type" {
  type        = string
  default     = ""
  description = "ElastiCache node type (e.g. cache.r7g.large)"
}

variable "redis_num_node" {
  type        = number
  default     = 0
  description = "Number of cache nodes in the ElastiCache replication group"
}

variable "preferred_cluster_az" {
  type        = list(string)
  default     = []
  description = "Preferred availability zones for ElastiCache (e.g. [\"us-east-1a\", \"us-east-1b\"])"
}

# ---------------------------------------------------------------------------
# TAGS
# ---------------------------------------------------------------------------
variable "accenture" {
  type        = bool
  default     = true
  description = "Set to true to use Accenture tags, false to use tag_map instead"
}

variable "tag_map" {
  type        = map(string)
  default     = {}
  description = "Custom tag map used when accenture is false"
}

variable "CustomerEnterpriseID" {
  type        = string
  default     = ""
  description = "Customer Enterprise ID for tagging"
}

variable "ClientName" {
  type        = string
  default     = ""
  description = "Client name for tagging"
}

variable "WBSEcode" {
  type        = string
  default     = ""
  description = "WBSE code for cost allocation tagging"
}

variable "initiative" {
  type        = string
  default     = ""
  description = "Initiative name for tagging (e.g. Genwizard4)"
}

variable "service_end_date" {
  type        = string
  default     = ""
  description = "Service end date for tagging (YYYY-MM-DD)"
}

variable "secondary_poc" {
  type        = string
  default     = ""
  description = "Secondary point of contact EID for tagging"
}

variable "AIRID" {
  type        = string
  default     = ""
  description = "AIR ID for tagging"
}

# ---------------------------------------------------------------------------
# Existing Network — populated by main.sh when client-vpc-subnets-info.env
# is detected in S3 from stage 1. Overrides remote state network outputs.
# ---------------------------------------------------------------------------

variable "existing_vpc_id" {
  type        = string
  default     = ""
  description = "Existing VPC ID from client-vpc-subnets-info.env (overrides stg1 remote state)"
}

variable "existing_subnet_web_a_id" {
  type        = string
  default     = ""
  description = "Existing public Web Subnet A ID (Public Subnet A for Application Load Balancer)"
}

variable "existing_subnet_web_b_id" {
  type        = string
  default     = ""
  description = "Existing public Web Subnet B ID (Public Subnet B for Application Load Balancer)"
}

variable "existing_subnet_app_a_id" {
  type        = string
  default     = ""
  description = "Existing private App Subnet A ID"
}

variable "existing_subnet_app_b_id" {
  type        = string
  default     = ""
  description = "Existing private App Subnet B ID"
}

variable "existing_subnet_db_a_id" {
  type        = string
  default     = ""
  description = "Existing private DB Subnet A ID"
}

variable "existing_subnet_db_b_id" {
  type        = string
  default     = ""
  description = "Existing private DB Subnet B ID"
}
variable "aws_region" {
  type    = string
  default = "eu-west-2"
}
