resource "aws_eip_association" "genwizard_eip_assoc" {
  instance_id   = var.instance-id
  allocation_id = var.allocation-id  
}