resource "aws_wafv2_ip_set" "ip-set" {
  name               = var.ip-set-name
  description        = var.description
  scope              = var.scope
  ip_address_version = var.ip-version
  addresses          = var.ip-addresses

  tags = merge(
              tomap({
                Name = var.ip-set-name
                Notes = var.description
                CreatedBy = var.created-by
                CreatedDate = var.created-date
 } ), 
              var.default-tags
            )
    lifecycle {
        #Ignoring CreatedDate tags for as this is not needed to be updated for the resource
        ignore_changes = [tags["CreatedDate"],addresses]
    }
}