#Create security group
resource "aws_security_group" "secgrp-genwizard4-client" {
  name        = var.sg-name
  vpc_id      = var.vpc-id


  tags = merge(
              tomap( {
                "Name" = var.sg-name,
                "Notes" = var.sg-notes,
                "Environment" = var.environment,
                "Application" = var.application,
                "CreatedDate" = var.created-date,
                "CreatedBy" = var.created-by,
                "IsTemp" = var.isTemp,
                "Security" = "Private"
}), 
              var.default-tags
            )
  lifecycle {
    ignore_changes = [tags["CreatedDate"]]
  }
}