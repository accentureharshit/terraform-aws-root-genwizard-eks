resource "aws_eip" "genwizard4-eip" {
  ## vpc = true #deprecated
  domain   = "vpc"

tags = merge(
              tomap({
                "Name" = var.eip-name,
                "Notes" = var.eip-notes
}), 
              var.default-tags
    )
  lifecycle {
    ignore_changes = [tags["CreatedDate"]]
  }
}