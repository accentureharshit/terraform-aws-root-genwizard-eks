resource "aws_cloudwatch_log_group" "log-group" {
  name              = var.cw-log-group-name
  retention_in_days = var.cw-log-group-retention

  tags = merge(
    tomap({
      "Name"        = var.cw-log-group-name,
      "Notes"       = var.cw-log-group-notes,
      "CreatedDate" = var.created-date,
      "CreatedBy"   = var.created-by
    }),
    var.default-tags
  )
  lifecycle {
    ignore_changes = [tags["CreatedDate"]]
  }
}
