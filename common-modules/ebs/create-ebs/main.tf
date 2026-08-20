resource "aws_ebs_volume" "ebs" {
  count                = var.create_ebs ? 1 : 0
  availability_zone    = var.ebs_az
  encrypted            = true
  kms_key_id           = var.kms_arn
  size                 = var.ebs_size
  snapshot_id          = var.ebs_snapshot_id
  type                 = "gp3"
  multi_attach_enabled = false

  tags = merge(
    tomap({
      Name                                        = var.ebs-name
      "kubernetes.io/cluster/${var.cluster_name}" = "owned"
      dlm_backup                                  = "true"
    }),
    var.default-tags
  )
}
