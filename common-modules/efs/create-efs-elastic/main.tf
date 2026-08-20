resource "aws_efs_file_system" "efs" {
  encrypted        = true
  kms_key_id       = var.kms_arn
  throughput_mode  = var.throughput_mode
  performance_mode = var.performance_mode

  lifecycle_policy {
    transition_to_ia = var.transition_to_ia
  }


  tags = merge(
    tomap({
      Name              = var.efs_name
      Notes             = var.efs_notes,
      CreatedDate       = var.created-date,
      CreatedBy         =  var.created-by,
                
}), 
              var.default-tags
            )

  lifecycle {
    ignore_changes = [tags["CreatedDate"]]
  }
}




# -----------------------------
# Mount Targets
# -----------------------------
# resource "aws_efs_mount_target" "mt" {
#   for_each       = toset(var.subnet_ids)
#   file_system_id = aws_efs_file_system.efs.id
#   subnet_id      = each.value
#   security_groups = var.security_group_ids
# }

resource "aws_efs_mount_target" "mt" {
  for_each        = var.subnet_ids

  file_system_id  = aws_efs_file_system.efs.id
  subnet_id       = each.value
  security_groups = var.security_group_ids
}


# -----------------------------
# Access Points
# -----------------------------
locals {
  access_points = {
    GenwizardRE = { name="/genwizard-re", uid="0", gid="0", path="/genwizard-re", permissions="0777" }
  }
}

resource "aws_efs_access_point" "ap" {
  for_each       = local.access_points
  file_system_id = aws_efs_file_system.efs.id

  posix_user {
    uid = each.value.uid
    gid = each.value.gid
  }

  root_directory {
    path = each.value.path
    creation_info {
      owner_uid   = each.value.uid
      owner_gid   = each.value.gid
      permissions = each.value.permissions
    }
  }

  tags = merge(
    tomap({
      Name        = each.value.name
    }),
    var.default-tags
  )
}

# EFS Automatic Backup Policy
resource "aws_efs_backup_policy" "efs_policy" {
  file_system_id = aws_efs_file_system.efs.id

  backup_policy {
    status = "ENABLED"
  }
}

# -----------------------------
# EFS File System Policy
# -----------------------------
data "aws_caller_identity" "current" {}

resource "aws_efs_file_system_policy" "efs-policy" {
  file_system_id = aws_efs_file_system.efs.id

  policy = jsonencode({
    Version = "2012-10-17"
    Id      = "efs-security-policy"
    Statement = [
      {
        Sid    = "efs-prevent-anonymous-mount"
        Effect = "Allow"
        Principal = {
          AWS = "arn:aws:iam::${data.aws_caller_identity.current.account_id}:role/${var.eks-node-role}"
        }
        Action = [
          "elasticfilesystem:ClientRootAccess",
          "elasticfilesystem:ClientWrite",
          "elasticfilesystem:ClientMount"
        ]
        Resource = aws_efs_file_system.efs.arn
        Condition = {
          Bool = {
            "elasticfilesystem:AccessedViaMountTarget" = "true"
          }
        }
      },
      {
        Sid    = "efs-prevent-anonymous-rwx"
        Effect = "Allow"
        Principal = {
          AWS = "arn:aws:iam::${data.aws_caller_identity.current.account_id}:role/${var.eks-node-role}"
        }
        Action = [
          "elasticfilesystem:ClientRootAccess",
          "elasticfilesystem:ClientWrite",
          "elasticfilesystem:ClientMount"
        ]
        Resource = aws_efs_file_system.efs.arn
        Condition = {
          StringEquals = {
            "elasticfilesystem:AccessPointArn" = [
              for k, ap in aws_efs_access_point.ap : ap.arn
            ]
          }
          Bool = {
            "elasticfilesystem:AccessedViaMountTarget" = "true"
          }
        }
      },
      {
        Sid       = "efs-deny-false-secure-transport"
        Effect    = "Deny"
        Principal = { AWS = "*" }
        Action    = "*"
        Resource  = aws_efs_file_system.efs.arn
        Condition = {
          Bool = {
            "aws:SecureTransport" = "false"
          }
        }
      }
    ]
  })
}
