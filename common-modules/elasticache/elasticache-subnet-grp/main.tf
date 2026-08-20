
resource "aws_elasticache_subnet_group" "subnet-group" {
  name       = var.subnet-group-name
  subnet_ids = var.subnet-ids

tags = merge(
              tomap({
                "Name" = var.subnet-group-name,
                "Notes" = var.subnet-group-notes,
                "CreatedDate" = var.created-date,
                "CreatedBy" = var.created-by
}), 
              var.default-tags
    )
  lifecycle {
    ignore_changes = [tags["CreatedDate"]]
  }

}