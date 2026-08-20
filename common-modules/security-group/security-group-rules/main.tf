###################################### SECURITY GROUP - AGENTS NODE #########################

resource "aws_security_group_rule" "secgrp-ingress-rule-agents-node-01" {
  type                     = "ingress"
  from_port                = 443
  to_port                  = 443
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-agents-node
  cidr_blocks              = ["0.0.0.0/0"]
  description              = "HTTPS"
  
  depends_on = [
    var.source-sg-id-agents-node
  ]
}

resource "aws_security_group_rule" "secgrp-ingress-rule-agents-node-02" {
  type                     = "ingress"
  from_port                = 80
  to_port                  = 80
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-agents-node
  cidr_blocks              = ["0.0.0.0/0"]
  description              = "HTTP"
  
  depends_on = [
    var.source-sg-id-agents-node
  ]
}

resource "aws_security_group_rule" "secgrp-ingress-rule-agents-node-03" {
  type                     = "ingress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"
  security_group_id        = var.source-sg-id-agents-node
  self                     = true
  description              = ""
  
  depends_on = [
    var.source-sg-id-agents-node
  ]
}

resource "aws_security_group_rule" "secgrp-ingress-rule-agents-node-04" {
  type                     = "ingress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"
  security_group_id        = var.source-sg-id-agents-node
  source_security_group_id = var.source-sg-id-eks
  description              = "EKS Cluster"
  
  depends_on = [
    var.source-sg-id-agents-node
  ]
}

resource "aws_security_group_rule" "secgrp-ingress-rule-agents-node-05" {
  type                     = "ingress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"
  security_group_id        = var.source-sg-id-agents-node
  source_security_group_id = var.source-sg-id-alb
  description              = "ALB"
  
  depends_on = [
    var.source-sg-id-agents-node
  ]
}

resource "aws_security_group_rule" "secgrp-ingress-rule-agents-node-06" {
  type                     = "ingress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"
  security_group_id        = var.source-sg-id-agents-node
  source_security_group_id = var.source-sg-id-km-node
  description              = "KM Nodegroup"
  
  depends_on = [
    var.source-sg-id-agents-node
  ]
}

resource "aws_security_group_rule" "secgrp-ingress-rule-agents-node-07" {
  type                     = "ingress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"
  security_group_id        = var.source-sg-id-agents-node
  source_security_group_id = var.source-sg-id-system-workload-node
  description              = "System-Workload"
  
  depends_on = [
    var.source-sg-id-agents-node
  ]
}

resource "aws_security_group_rule" "secgrp-ingress-rule-agents-node-08" {
  type                     = "ingress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"
  security_group_id        = var.source-sg-id-agents-node
  source_security_group_id = var.source-sg-id-assets-node
  description              = "Assets Nodegroup"
  
  depends_on = [
    var.source-sg-id-agents-node
  ]
}


resource "aws_security_group_rule" "secgrp-egress-rule-agents-node-01" {
  type                     = "egress"
  from_port                = 6379
  to_port                  = 6379
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-agents-node
  source_security_group_id = var.source-sg-id-redis
  description              = "Redis Cache"

  depends_on = [
    var.source-sg-id-agents-node
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-agents-node-02" {
  type                     = "egress"
  from_port                = 5432
  to_port                  = 5432
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-agents-node
  source_security_group_id = var.source-sg-id-rds-pg
  description              = "RDS"

  depends_on = [
    var.source-sg-id-agents-node
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-agents-node-03" {
  type                     = "egress"
  from_port                = 2049
  to_port                  = 2049
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-agents-node
  source_security_group_id = var.source-sg-id-efs
  description              = "EFS"

  depends_on = [
    var.source-sg-id-agents-node
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-agents-node-04" {
  type                     = "egress"
  from_port                = 443
  to_port                  = 443
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-agents-node
  cidr_blocks              = ["0.0.0.0/0"]
  description              = ""
  
  depends_on = [
    var.source-sg-id-agents-node
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-agents-node-05" {
  type                     = "egress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"
  security_group_id        = var.source-sg-id-agents-node
  source_security_group_id = var.source-sg-id-eks
  description              = ""
  
  depends_on = [
    var.source-sg-id-agents-node
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-agents-node-06" {
  type                     = "egress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"
  security_group_id        = var.source-sg-id-agents-node
  source_security_group_id = var.source-sg-id-km-node
  description              = "KM Nodegroup"
  
  depends_on = [
    var.source-sg-id-assets-node
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-agents-node-07" {
  type                     = "egress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"
  security_group_id        = var.source-sg-id-agents-node
  source_security_group_id = var.source-sg-id-assets-node
  description              = "Assets Nodegroup"
  
  depends_on = [
    var.source-sg-id-assets-node
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-agents-node-08" {
  type                     = "egress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"
  security_group_id        = var.source-sg-id-agents-node
  source_security_group_id = var.source-sg-id-system-workload-node
  description              = "System-Workload Nodegroup"
  
  depends_on = [
    var.source-sg-id-assets-node
  ]
}


resource "aws_security_group_rule" "secgrp-egress-rule-agents-node-09" {
  type                     = "egress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"
  security_group_id        = var.source-sg-id-agents-node
  self                     = true
  description              = "Agents Nodegroup"
  
  depends_on = [
    var.source-sg-id-assets-node
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-agents-node-10" {
  type                     = "egress"
  from_port                = 53
  to_port                  = 53
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-agents-node
  cidr_blocks              = ["0.0.0.0/0"]
  description              = ""
  
  depends_on = [
    var.source-sg-id-eks
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-agents-node-11" {
  type                     = "egress"
  from_port                = 53
  to_port                  = 53
  protocol                 = "UDP"
  security_group_id        = var.source-sg-id-agents-node
  cidr_blocks              = ["0.0.0.0/0"]
  description              = ""
  
  depends_on = [
    var.source-sg-id-eks
  ]
}

###################################### SECURITY GROUP - ASSETS NODE #########################

resource "aws_security_group_rule" "secgrp-ingress-rule-assets-node-01" {
  type                     = "ingress"
  from_port                = 443
  to_port                  = 443
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-assets-node
  cidr_blocks              = ["0.0.0.0/0"]
  description              = "HTTPS"
  
  depends_on = [
    var.source-sg-id-assets-node
  ]
}

resource "aws_security_group_rule" "secgrp-ingress-rule-assets-node-02" {
  type                     = "ingress"
  from_port                = 80
  to_port                  = 80
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-assets-node
  cidr_blocks              = ["0.0.0.0/0"]
  description              = "HTTP"
  
  depends_on = [
    var.source-sg-id-assets-node
  ]
}

resource "aws_security_group_rule" "secgrp-ingress-rule-assets-node-03" {
  type                     = "ingress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"
  security_group_id        = var.source-sg-id-assets-node
  self                     = true
  description              = ""
  
  depends_on = [
    var.source-sg-id-assets-node
  ]
}

resource "aws_security_group_rule" "secgrp-ingress-rule-assets-node-04" {
  type                     = "ingress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"
  security_group_id        = var.source-sg-id-assets-node
  source_security_group_id = var.source-sg-id-eks
  description              = "EKS Cluster"
  
  depends_on = [
    var.source-sg-id-assets-node
  ]
}

resource "aws_security_group_rule" "secgrp-ingress-rule-assets-node-05" {
  type                     = "ingress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"
  security_group_id        = var.source-sg-id-assets-node
  source_security_group_id = var.source-sg-id-km-node
  description              = "KM Nodegroup"
  
  depends_on = [
    var.source-sg-id-assets-node
  ]
}

resource "aws_security_group_rule" "secgrp-ingress-rule-assets-node-06" {
  type                     = "ingress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"
  security_group_id        = var.source-sg-id-assets-node
  source_security_group_id = var.source-sg-id-agents-node
  description              = "Agents Nodegroup"
  
  depends_on = [
    var.source-sg-id-assets-node
  ]
}

resource "aws_security_group_rule" "secgrp-ingress-rule-assets-node-07" {
  type                     = "ingress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"
  security_group_id        = var.source-sg-id-assets-node
  source_security_group_id = var.source-sg-id-system-workload-node
  description              = "System-Workload Nodegroup"
  
  depends_on = [
    var.source-sg-id-assets-node
  ]
}

resource "aws_security_group_rule" "secgrp-ingress-rule-assets-node-08" {
  type                     = "ingress"
  from_port                = 2049
  to_port                  = 2049
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-assets-node
  source_security_group_id = var.source-sg-id-efs
  description              = "EFS"
  
  depends_on = [
    var.source-sg-id-assets-node
  ]
}

resource "aws_security_group_rule" "secgrp-ingress-rule-assets-node-09" {
  type                     = "ingress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"
  security_group_id        = var.source-sg-id-assets-node
  source_security_group_id = var.source-sg-id-alb
  description              = "ALB"
  
  depends_on = [
    var.source-sg-id-assets-node
  ]
}


resource "aws_security_group_rule" "secgrp-egress-rule-assets-node-01" {
  type                     = "egress"
  from_port                = 6379
  to_port                  = 6379
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-assets-node
  source_security_group_id = var.source-sg-id-redis
  description              = "Redis Cache"

  depends_on = [
    var.source-sg-id-assets-node
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-assets-node-02" {
  type                     = "egress"
  from_port                = 5432
  to_port                  = 5432
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-assets-node
  source_security_group_id = var.source-sg-id-rds-pg
  description              = "RDS"

  depends_on = [
    var.source-sg-id-assets-node
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-assets-node-03" {
  type                     = "egress"
  from_port                = 2049
  to_port                  = 2049
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-assets-node
  source_security_group_id = var.source-sg-id-efs
  description              = "EFS"

  depends_on = [
    var.source-sg-id-assets-node
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-assets-node-04" {
  type                     = "egress"
  from_port                = 443
  to_port                  = 443
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-assets-node
  cidr_blocks              = ["0.0.0.0/0"]
  description              = ""
  
  depends_on = [
    var.source-sg-id-assets-node
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-assets-node-05" {
  type                     = "egress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"
  security_group_id        = var.source-sg-id-assets-node
  source_security_group_id = var.source-sg-id-eks
  description              = ""
  
  depends_on = [
    var.source-sg-id-assets-node
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-assets-node-06" {
  type                     = "egress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"
  security_group_id        = var.source-sg-id-assets-node
  source_security_group_id = var.source-sg-id-km-node
  description              = "KM Nodegroup"
  
  depends_on = [
    var.source-sg-id-assets-node
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-assets-node-07" {
  type                     = "egress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"
  security_group_id        = var.source-sg-id-assets-node
  source_security_group_id = var.source-sg-id-agents-node
  description              = "Agents Nodegroup"
  
  depends_on = [
    var.source-sg-id-assets-node
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-assets-node-08" {
  type                     = "egress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"
  security_group_id        = var.source-sg-id-assets-node
  source_security_group_id = var.source-sg-id-system-workload-node
  description              = "System-Workload Nodegroup"
  
  depends_on = [
    var.source-sg-id-assets-node
  ]
}


resource "aws_security_group_rule" "secgrp-egress-rule-assets-node-09" {
  type                     = "egress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"
  security_group_id        = var.source-sg-id-assets-node
  self                     = true
  description              = "Assets Nodegroup"
  
  depends_on = [
    var.source-sg-id-assets-node
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-assets-node-10" {
  type                     = "egress"
  from_port                = 53
  to_port                  = 53
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-assets-node
  cidr_blocks              = ["0.0.0.0/0"]
  description              = ""
  
  depends_on = [
    var.source-sg-id-eks
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-assets-node-11" {
  type                     = "egress"
  from_port                = 53
  to_port                  = 53
  protocol                 = "UDP"
  security_group_id        = var.source-sg-id-assets-node
  cidr_blocks              = ["0.0.0.0/0"]
  description              = ""
  
  depends_on = [
    var.source-sg-id-eks
  ]
}

###################################### SECURITY GROUP - KM NODE #########################

resource "aws_security_group_rule" "secgrp-ingress-rule-km-node-01" {
  type                     = "ingress"
  from_port                = 443
  to_port                  = 443
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-km-node
  cidr_blocks              = ["0.0.0.0/0"]
  description              = "HTTPS"
  
  depends_on = [
    var.source-sg-id-km-node
  ]
}

resource "aws_security_group_rule" "secgrp-ingress-rule-km-node-02" {
  type                     = "ingress"
  from_port                = 80
  to_port                  = 80
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-km-node
  cidr_blocks              = ["0.0.0.0/0"]
  description              = "HTTP"
  
  depends_on = [
    var.source-sg-id-km-node
  ]
}

resource "aws_security_group_rule" "secgrp-ingress-rule-km-node-03" {
  type                     = "ingress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"
  security_group_id        = var.source-sg-id-km-node
  self                     = true
  description              = ""
  
  depends_on = [
    var.source-sg-id-km-node
  ]
}

resource "aws_security_group_rule" "secgrp-ingress-rule-km-node-04" {
  type                     = "ingress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"
  security_group_id        = var.source-sg-id-km-node
  source_security_group_id = var.source-sg-id-eks
  description              = "EKS Cluster"
  
  depends_on = [
    var.source-sg-id-km-node
  ]
}

resource "aws_security_group_rule" "secgrp-ingress-rule-km-node-05" {
  type                     = "ingress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"
  security_group_id        = var.source-sg-id-km-node
  source_security_group_id = var.source-sg-id-assets-node
  description              = "Assets Nodegroup"
  
  depends_on = [
    var.source-sg-id-assets-node
  ]
}

resource "aws_security_group_rule" "secgrp-ingress-rule-km-node-06" {
  type                     = "ingress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"
  security_group_id        = var.source-sg-id-km-node
  source_security_group_id = var.source-sg-id-agents-node
  description              = "Agents Nodegroup"
  
  depends_on = [
    var.source-sg-id-assets-node
  ]
}

resource "aws_security_group_rule" "secgrp-ingress-rule-km-node-07" {
  type                     = "ingress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"
  security_group_id        = var.source-sg-id-km-node
  source_security_group_id = var.source-sg-id-system-workload-node
  description              = "System-Workload Nodegroup"
  
  depends_on = [
    var.source-sg-id-assets-node
  ]
}

resource "aws_security_group_rule" "secgrp-ingress-rule-km-node-08" {
  type                     = "ingress"
  from_port                = 2049
  to_port                  = 2049
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-km-node
  source_security_group_id = var.source-sg-id-efs
  description              = "EFS"
  
  depends_on = [
    var.source-sg-id-assets-node
  ]
}

resource "aws_security_group_rule" "secgrp-ingress-rule-km-node-09" {
  type                     = "ingress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"
  security_group_id        = var.source-sg-id-km-node
  source_security_group_id = var.source-sg-id-alb
  description              = "ALB"
  
  depends_on = [
    var.source-sg-id-assets-node
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-km-node-01" {
  type                     = "egress"
  from_port                = 6379
  to_port                  = 6379
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-km-node
  source_security_group_id = var.source-sg-id-redis
  description              = "Redis Cache"

  depends_on = [
    var.source-sg-id-km-node
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-km-node-02" {
  type                     = "egress"
  from_port                = 5432
  to_port                  = 5432
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-km-node
  source_security_group_id = var.source-sg-id-rds-pg
  description              = "RDS"

  depends_on = [
    var.source-sg-id-km-node
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-km-node-03" {
  type                     = "egress"
  from_port                = 2049
  to_port                  = 2049
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-km-node
  source_security_group_id = var.source-sg-id-efs
  description              = "EFS"

  depends_on = [
    var.source-sg-id-km-node
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-km-node-04" {
  type                     = "egress"
  from_port                = 443
  to_port                  = 443
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-km-node
  cidr_blocks              = ["0.0.0.0/0"]
  description              = ""
  
  depends_on = [
    var.source-sg-id-km-node
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-km-node-05" {
  type                     = "egress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"
  security_group_id        = var.source-sg-id-km-node
  source_security_group_id = var.source-sg-id-eks
  description              = ""
  
  depends_on = [
    var.source-sg-id-km-node
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-km-node-06" {
  type                     = "egress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"
  security_group_id        = var.source-sg-id-km-node
  source_security_group_id = var.source-sg-id-assets-node
  description              = "Assets Nodegroup"
  
  depends_on = [
    var.source-sg-id-assets-node
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-km-node-07" {
  type                     = "egress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"
  security_group_id        = var.source-sg-id-km-node
  source_security_group_id = var.source-sg-id-agents-node
  description              = "Agents Nodegroup"
  
  depends_on = [
    var.source-sg-id-assets-node
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-km-node-08" {
  type                     = "egress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"
  security_group_id        = var.source-sg-id-km-node
  source_security_group_id = var.source-sg-id-system-workload-node
  description              = "System-Workload Nodegroup"
  
  depends_on = [
    var.source-sg-id-assets-node
  ]
}


resource "aws_security_group_rule" "secgrp-egress-rule-km-node-09" {
  type                     = "egress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"
  security_group_id        = var.source-sg-id-km-node
  self                     = true
  description              = "KM Nodegroup"
  
  depends_on = [
    var.source-sg-id-assets-node
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-km-node-10" {
  type                     = "egress"
  from_port                = 53
  to_port                  = 53
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-km-node
  cidr_blocks              = ["0.0.0.0/0"]
  description              = ""
  
  depends_on = [
    var.source-sg-id-eks
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-km-node-11" {
  type                     = "egress"
  from_port                = 53
  to_port                  = 53
  protocol                 = "UDP"
  security_group_id        = var.source-sg-id-km-node
  cidr_blocks              = ["0.0.0.0/0"]
  description              = ""
  
  depends_on = [
    var.source-sg-id-eks
  ]
}

###################################### SECURITY GROUP - RDS PG #########################

resource "aws_security_group_rule" "secgrp-ingress-rule-rds-pg-01" {
  type                     = "ingress"
  from_port                = 5432
  to_port                  = 5432
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-rds-pg
  source_security_group_id = var.source-sg-id-km-node
  description              = "EKS KM Node"
  
  depends_on = [
    var.source-sg-id-rds-pg
  ]
}

resource "aws_security_group_rule" "secgrp-ingress-rule-rds-pg-02" {
  type                     = "ingress"
  from_port                = 5432
  to_port                  = 5432
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-rds-pg
  source_security_group_id = var.source-sg-id-assets-node
  description              = "EKS Assets Node"
  
  depends_on = [
    var.source-sg-id-rds-pg
  ]
}

resource "aws_security_group_rule" "secgrp-ingress-rule-rds-pg-03" {
  type                     = "ingress"
  from_port                = 5432
  to_port                  = 5432
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-rds-pg
  source_security_group_id = var.source-sg-id-agents-node
  description              = "EKS Agents Node"
  
  depends_on = [
    var.source-sg-id-rds-pg
  ]
}

resource "aws_security_group_rule" "secgrp-ingress-rule-rds-pg-04" {
  type                     = "ingress"
  from_port                = 5432
  to_port                  = 5432
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-rds-pg
  cidr_blocks              = ["10.1.112.75/32"]
  description              = "RD Web"
  
  depends_on = [
    var.source-sg-id-rds-pg
  ]
}

resource "aws_security_group_rule" "secgrp-ingress-rule-rds-pg-05" {
  type                     = "ingress"
  from_port                = 5432
  to_port                  = 5432
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-rds-pg
  self                     = true
  description              = ""
  
  depends_on = [
    var.source-sg-id-rds-pg
  ]
}

resource "aws_security_group_rule" "secgrp-ingress-rule-rds-pg-07" {
  type                     = "ingress"
  from_port                = 5432
  to_port                  = 5432
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-rds-pg
  source_security_group_id = var.source-sg-id-genwizard
  description              = "Prvt mgmnt server"
  
  depends_on = [
    var.source-sg-id-rds-pg
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-rds-pg-01" {
  type                     = "egress"
  from_port                = 5432
  to_port                  = 5432
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-rds-pg
  self                     = true
  description              = ""
  
  depends_on = [
    var.source-sg-id-rds-pg
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-rds-pg-02" {
  type                     = "egress"
  from_port                = 443
  to_port                  = 443
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-rds-pg
  cidr_blocks              = ["0.0.0.0/0"]
  description              = "HTTPS"
  
  depends_on = [
    var.source-sg-id-rds-pg
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-rds-pg-03" {
  type                     = "egress"
  from_port                = 80
  to_port                  = 80
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-rds-pg
  cidr_blocks              = ["0.0.0.0/0"]
  description              = "HTTP"
  
  depends_on = [
    var.source-sg-id-rds-pg
  ]
}

###################################### SECURITY GROUP - REDIS #########################

resource "aws_security_group_rule" "secgrp-ingress-rule-redis-01" {
  type                     = "ingress"
  from_port                = 6379
  to_port                  = 6379
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-redis
  source_security_group_id = var.source-sg-id-km-node
  description              = "EKS KM Node"
  
  depends_on = [
    var.source-sg-id-redis
  ]
}

resource "aws_security_group_rule" "secgrp-ingress-rule-redis-02" {
  type                     = "ingress"
  from_port                = 6379
  to_port                  = 6379
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-redis
  source_security_group_id = var.source-sg-id-assets-node
  description              = "EKS Assets Node"
  
  depends_on = [
    var.source-sg-id-redis
  ]
}

resource "aws_security_group_rule" "secgrp-ingress-rule-redis-03" {
  type                     = "ingress"
  from_port                = 6379
  to_port                  = 6379
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-redis
  source_security_group_id = var.source-sg-id-agents-node
  description              = "EKS Agents Node"
  
  depends_on = [
    var.source-sg-id-redis
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-redis-01" {
  type                     = "egress"
  from_port                = 80
  to_port                  = 80
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-redis
  cidr_blocks              = ["0.0.0.0/0"]
  description              = "HTTP"
  
  depends_on = [
    var.source-sg-id-redis
  ]
}

###################################### SECURITY GROUP - SYSTEM WORKLOAD NODE #########################

resource "aws_security_group_rule" "secgrp-ingress-rule-system-workload-node-01" {
  type                     = "ingress"
  from_port                = 443
  to_port                  = 443
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-system-workload-node
  cidr_blocks              = ["0.0.0.0/0"]
  description              = "HTTPS"
  
  depends_on = [
    var.source-sg-id-system-workload-node
  ]
}

resource "aws_security_group_rule" "secgrp-ingress-rule-system-workload-node-02" {
  type                     = "ingress"
  from_port                = 80
  to_port                  = 80
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-system-workload-node
  cidr_blocks              = ["0.0.0.0/0"]
  description              = "HTTP"
  
  depends_on = [
    var.source-sg-id-system-workload-node
  ]
}

resource "aws_security_group_rule" "secgrp-ingress-rule-system-workload-node-03" {
  type                     = "ingress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"
  security_group_id        = var.source-sg-id-system-workload-node
  source_security_group_id = var.source-sg-id-eks
  description              = "EKS Cluster"
  
  depends_on = [
    var.source-sg-id-system-workload-node
  ]
}

resource "aws_security_group_rule" "secgrp-ingress-rule-system-workload-node-04" {
  type                     = "ingress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"
  security_group_id        = var.source-sg-id-system-workload-node
  self                     = true
  description              = ""
  
  depends_on = [
    var.source-sg-id-system-workload-node
  ]
}

resource "aws_security_group_rule" "secgrp-ingress-rule-system-workload-node-05" {
  type                     = "ingress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"
  security_group_id        = var.source-sg-id-system-workload-node
  source_security_group_id = var.source-sg-id-assets-node
  description              = "Assets Nodegroup"
  
  depends_on = [
    var.source-sg-id-assets-node
  ]
}

resource "aws_security_group_rule" "secgrp-ingress-rule-system-workload-node-06" {
  type                     = "ingress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"
  security_group_id        = var.source-sg-id-system-workload-node
  source_security_group_id = var.source-sg-id-agents-node
  description              = "Agents Nodegroup"
  
  depends_on = [
    var.source-sg-id-assets-node
  ]
}

resource "aws_security_group_rule" "secgrp-ingress-rule-system-workload-node-07" {
  type                     = "ingress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"
  security_group_id        = var.source-sg-id-system-workload-node
  source_security_group_id = var.source-sg-id-km-node
  description              = "KM Nodegroup"
  
  depends_on = [
    var.source-sg-id-assets-node
  ]
}


resource "aws_security_group_rule" "secgrp-ingress-rule-system-workload-node-08" {
  type                     = "ingress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"
  security_group_id        = var.source-sg-id-system-workload-node
  source_security_group_id = var.source-sg-id-alb
  description              = "ALB"
  
  depends_on = [
    var.source-sg-id-assets-node
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-system-workload-node-01" {
  type                     = "egress"
  from_port                = 443
  to_port                  = 443
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-system-workload-node
  cidr_blocks              = ["0.0.0.0/0"]
  description              = "HTTPS"
  
  depends_on = [
    var.source-sg-id-system-workload-node
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-system-workload-node-02" {
  type                     = "egress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"
  security_group_id        = var.source-sg-id-system-workload-node
  source_security_group_id = var.source-sg-id-eks
  description              = "EKS Cluster"
  
  depends_on = [
    var.source-sg-id-system-workload-node
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-system-workload-node-03" {
  type                     = "egress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"
  security_group_id        = var.source-sg-id-system-workload-node
  source_security_group_id = var.source-sg-id-assets-node
  description              = "Assets Nodegroup"
  
  depends_on = [
    var.source-sg-id-assets-node
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-system-workload-node-04" {
  type                     = "egress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"
  security_group_id        = var.source-sg-id-system-workload-node
  source_security_group_id = var.source-sg-id-agents-node
  description              = "Agents Nodegroup"
  
  depends_on = [
    var.source-sg-id-assets-node
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-system-workload-node-05" {
  type                     = "egress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"
  security_group_id        = var.source-sg-id-system-workload-node
  source_security_group_id = var.source-sg-id-km-node
  description              = "KM Nodegroup"
  
  depends_on = [
    var.source-sg-id-assets-node
  ]
}


resource "aws_security_group_rule" "secgrp-egress-rule-system-workload-node-06" {
  type                     = "egress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"
  security_group_id        = var.source-sg-id-system-workload-node
  self                     = true
  description              = "System-Workload Nodegroup"
  
  depends_on = [
    var.source-sg-id-assets-node
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-system-workload-node-07" {
  type                     = "egress"
  from_port                = 53
  to_port                  = 53
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-system-workload-node
  cidr_blocks              = ["0.0.0.0/0"]
  description              = ""
  
  depends_on = [
    var.source-sg-id-eks
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-system-workload-node-08" {
  type                     = "egress"
  from_port                = 53
  to_port                  = 53
  protocol                 = "UDP"
  security_group_id        = var.source-sg-id-system-workload-node
  cidr_blocks              = ["0.0.0.0/0"]
  description              = ""
  
  depends_on = [
    var.source-sg-id-eks
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-system-workload-node-09" {
  type                     = "egress"
  from_port                = 2049
  to_port                  = 2049
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-system-workload-node
  source_security_group_id = var.source-sg-id-efs
  description              = "EFS"

  depends_on = [
    var.source-sg-id-km-node
  ]
}
###################################### SECURITY GROUP - GENWIZARD #########################

resource "aws_security_group_rule" "secgrp-ingress-rule-genwizard-01" {
  type                     = "ingress"
  from_port                = 443
  to_port                  = 443
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-genwizard
  cidr_blocks              = ["0.0.0.0/0"]
  description              = "HTTPS"
  
  depends_on = [
    var.source-sg-id-genwizard
  ]
}

resource "aws_security_group_rule" "secgrp-ingress-rule-genwizard-02" {
  type                     = "ingress"
  from_port                = 80
  to_port                  = 80
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-genwizard
  cidr_blocks              = ["0.0.0.0/0"]
  description              = "HTTP"
  
  depends_on = [
    var.source-sg-id-genwizard
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-genwizard-01" {
  type                     = "egress"
  from_port                = 443
  to_port                  = 443
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-genwizard
  cidr_blocks              = ["0.0.0.0/0"]
  description              = ""
  
  depends_on = [
    var.source-sg-id-genwizard
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-genwizard-02" {
  type                     = "egress"
  from_port                = 80
  to_port                  = 80
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-genwizard
  cidr_blocks              = ["0.0.0.0/0"]
  description              = ""
  
  depends_on = [
    var.source-sg-id-genwizard
  ]
}

###################################### SECURITY GROUP - EKS #########################

resource "aws_security_group_rule" "secgrp-ingress-rule-eks-02" {
  type                     = "ingress"
  from_port                = 443
  to_port                  = 443
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-eks
  source_security_group_id = var.source-sg-id-genwizard
  description              = ""
  
  depends_on = [
    var.source-sg-id-eks
  ]
}

resource "aws_security_group_rule" "secgrp-ingress-rule-eks-03" {
  type                     = "ingress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"
  security_group_id        = var.source-sg-id-eks
  source_security_group_id = var.source-sg-id-assets-node
  description              = "EKS Assets Node"
  
  depends_on = [
    var.source-sg-id-eks
  ]
}

resource "aws_security_group_rule" "secgrp-ingress-rule-eks-04" {
  type                     = "ingress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"
  security_group_id        = var.source-sg-id-eks
  source_security_group_id = var.source-sg-id-agents-node
  description              = "EKS Agents Node"
  
  depends_on = [
    var.source-sg-id-eks
  ]
}

resource "aws_security_group_rule" "secgrp-ingress-rule-eks-05" {
  type                     = "ingress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"
  security_group_id        = var.source-sg-id-eks
  source_security_group_id = var.source-sg-id-system-workload-node
  description              = "EKS System-Workload Node"
  
  depends_on = [
    var.source-sg-id-eks
  ]
}

resource "aws_security_group_rule" "secgrp-ingress-rule-eks-06" {
  type                     = "ingress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"
  security_group_id        = var.source-sg-id-eks
  self                     = true
  description              = ""
  
  depends_on = [
    var.source-sg-id-eks
  ]
}

resource "aws_security_group_rule" "secgrp-ingress-rule-eks-07" {
  type                     = "ingress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"
  security_group_id        = var.source-sg-id-eks
  source_security_group_id = var.source-sg-id-km-node
  description              = "EKS KM Node"
  
  depends_on = [
    var.source-sg-id-eks
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-eks-01" {
  type                     = "egress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"
  security_group_id        = var.source-sg-id-eks
  source_security_group_id = var.source-sg-id-km-node
  description              = "EKS KM Node"
  
  depends_on = [
    var.source-sg-id-eks
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-eks-02" {
  type                     = "egress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"
  security_group_id        = var.source-sg-id-eks
  source_security_group_id = var.source-sg-id-assets-node
  description              = "EKS Assets Node"
  
  depends_on = [
    var.source-sg-id-eks
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-eks-03" {
  type                     = "egress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"
  security_group_id        = var.source-sg-id-eks
  source_security_group_id = var.source-sg-id-agents-node
  description              = "EKS Agents Node"
  
  depends_on = [
    var.source-sg-id-eks
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-eks-04" {
  type                     = "egress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"
  security_group_id        = var.source-sg-id-eks
  source_security_group_id = var.source-sg-id-system-workload-node
  description              = "EKS System-Workload Node"
  
  depends_on = [
    var.source-sg-id-eks
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-eks-05" {
  type                     = "egress"
  from_port                = 443
  to_port                  = 443
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-eks
  cidr_blocks              = ["0.0.0.0/0"]
  description              = ""
  
  depends_on = [
    var.source-sg-id-eks
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-eks-06" {
  type                     = "egress"
  from_port                = 80
  to_port                  = 80
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-eks
  cidr_blocks              = ["0.0.0.0/0"]
  description              = ""
  
  depends_on = [
    var.source-sg-id-eks
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-eks-07" {
  type                     = "egress"
  from_port                = 53
  to_port                  = 53
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-eks
  cidr_blocks              = ["0.0.0.0/0"]
  description              = ""
  
  depends_on = [
    var.source-sg-id-eks
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-eks-08" {
  type                     = "egress"
  from_port                = 53
  to_port                  = 53
  protocol                 = "UDP"
  security_group_id        = var.source-sg-id-eks
  cidr_blocks              = ["0.0.0.0/0"]
  description              = ""
  
  depends_on = [
    var.source-sg-id-eks
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-eks-09" {
  type                     = "egress"
  from_port                = 1025
  to_port                  = 65535
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-eks
  source_security_group_id = var.source-sg-id-eks
  description              = ""
  
  depends_on = [
    var.source-sg-id-eks
  ]
}

###################################### SECURITY GROUP - EFS #########################

resource "aws_security_group_rule" "secgrp-ingress-rule-efs-01" {
  type                     = "ingress"
  from_port                = 2049
  to_port                  = 2049
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-efs
  source_security_group_id = var.source-sg-id-assets-node
  description              = "EKS Assets Node"
  
  depends_on = [
    var.source-sg-id-efs
  ]
}

resource "aws_security_group_rule" "secgrp-ingress-rule-efs-02" {
  type                     = "ingress"
  from_port                = 2049
  to_port                  = 2049
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-efs
  source_security_group_id = var.source-sg-id-agents-node
  description              = "EKS Agents Node"
  
  depends_on = [
    var.source-sg-id-efs
  ]
}

resource "aws_security_group_rule" "secgrp-ingress-rule-efs-03" {
  type                     = "ingress"
  from_port                = 2049
  to_port                  = 2049
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-efs
  source_security_group_id = var.source-sg-id-km-node
  description              = "EKS KM Node"
  
  depends_on = [
    var.source-sg-id-efs
  ]
}

resource "aws_security_group_rule" "secgrp-ingress-rule-efs-04" {
  type                     = "ingress"
  from_port                = 2049
  to_port                  = 2049
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-efs
  source_security_group_id = var.source-sg-id-system-workload-node
  description              = "System-Workload Node"
  
  depends_on = [
    var.source-sg-id-efs
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-efs-01" {
  type                     = "egress"
  from_port                = 443
  to_port                  = 443
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-efs
  cidr_blocks              = ["0.0.0.0/0"]
  description              = ""
  
  depends_on = [
    var.source-sg-id-efs
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-efs-02" {
  type                     = "egress"
  from_port                = 80
  to_port                  = 80
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-efs
  cidr_blocks              = ["0.0.0.0/0"]
  description              = ""
  
  depends_on = [
    var.source-sg-id-efs
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-efs-03" {
  type                     = "egress"
  from_port                = 2049
  to_port                  = 2049
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-efs
  source_security_group_id = var.source-sg-id-assets-node
  description              = "EKS Assets Node"
  
  depends_on = [
    var.source-sg-id-efs
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-efs-04" {
  type                     = "egress"
  from_port                = 2049
  to_port                  = 2049
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-efs
  source_security_group_id = var.source-sg-id-agents-node
  description              = "EKS Agents Node"
  
  depends_on = [
    var.source-sg-id-efs
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-efs-05" {
  type                     = "egress"
  from_port                = 2049
  to_port                  = 2049
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-efs
  source_security_group_id = var.source-sg-id-km-node
  description              = "EKS KM Node"
  
  depends_on = [
    var.source-sg-id-efs
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-efs-06" {
  type                     = "egress"
  from_port                = 2049
  to_port                  = 2049
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-efs
  source_security_group_id = var.source-sg-id-eks
  description              = "EKS Cluster"
  
  depends_on = [
    var.source-sg-id-efs
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-efs-07" {
  type                     = "egress"
  from_port                = 2049
  to_port                  = 2049
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-efs
  source_security_group_id = var.source-sg-id-system-workload-node
  description              = "System-Workload Node"
  
  depends_on = [
    var.source-sg-id-efs
  ]
}


###################################### SECURITY GROUP - ALB #########################

resource "aws_security_group_rule" "secgrp-ingress-rule-alb-01" {
  type                     = "ingress"
  from_port                = 443
  to_port                  = 443
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-alb
  cidr_blocks              = ["0.0.0.0/0"]
  description              = ""
  
  depends_on = [
    var.source-sg-id-alb
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-alb-02" {
  type                     = "egress"
  from_port                = 80
  to_port                  = 80
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-alb
  source_security_group_id = var.source-sg-id-assets-node
  description              = "EKS Assets Node"
  
  depends_on = [
    var.source-sg-id-alb
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-alb-03" {
  type                     = "egress"
  from_port                = 80
  to_port                  = 80
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-alb
  source_security_group_id = var.source-sg-id-agents-node
  description              = "EKS Agents Node"
  
  depends_on = [
    var.source-sg-id-alb
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-alb-04" {
  type                     = "egress"
  from_port                = 80
  to_port                  = 80
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-alb
  source_security_group_id = var.source-sg-id-km-node
  description              = "EKS KM Node"
  
  depends_on = [
    var.source-sg-id-alb
  ]
}

resource "aws_security_group_rule" "secgrp-egress-rule-alb-05" {
  type                     = "egress"
  from_port                = 80
  to_port                  = 80
  protocol                 = "tcp"
  security_group_id        = var.source-sg-id-alb
  source_security_group_id = var.source-sg-id-system-workload-node
  description              = "EKS System-Workload Node"
  
  depends_on = [
    var.source-sg-id-alb
  ]
}

