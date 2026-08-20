resource "aws_elasticache_parameter_group" "parameter-group" {
  name   = var.parameter-group-name
  family = var.elasticache-family

tags = merge(
              tomap({
                "Name" = var.parameter-group-name,
                "Notes" = var.parameter-group-notes,
                "CreatedDate" = var.created-date,
                "CreatedBy" = var.created-by
}), 
              var.default-tags
    )
  lifecycle {
    ignore_changes = [tags["CreatedDate"]]
  }

}