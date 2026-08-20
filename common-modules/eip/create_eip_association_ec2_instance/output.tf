#EIP Association ID
output "eip-assocation-id" {
  value = aws_eip_association.genwizard_eip_assoc.id
  description = "The ID that represents the association of the Elastic IP address with an instance"
}

#EIP Allocaion  ID
output "eip-allocation-id" {
  value = aws_eip_association.genwizard_eip_assoc.allocation_id 
  description = "The EIP allocation ID"
}


#Instance ID
output "instance-id" {
  value = aws_eip_association.genwizard_eip_assoc.id
  description = "The ID of the instance"
}


#Network Interface ID
output "network-interface-id" {
  value = aws_eip_association.genwizard_eip_assoc.network_interface_id
  description = "The ID of the network interface"
}


#EIP Prviate IP address
output "eip-prv-ip" {
  value = aws_eip_association.genwizard_eip_assoc.private_ip_address
  description = "The Private IP address associated with the EIP"
}


#EIP Prviate IP address
output "eip-public-ip" {
  value = aws_eip_association.genwizard_eip_assoc.private_ip_address
  description = "The Elastic IP address"
}