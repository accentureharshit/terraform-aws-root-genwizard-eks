#EIP Allocation ID
output "eip-id" {
  value = aws_eip.genwizard4-eip.id
  description = "The EIP allocation ID"
}

#Private IP
output "eip-prv-ip" {
  value = aws_eip.genwizard4-eip.id
  description = "The Private IP address"
}


#Private DNS
output "eip-prv-dns" {
  value = aws_eip.genwizard4-eip.private_dns 
  description = "The Private DNS associated with the Elastic IP address"
}

#Public IP
output "eip-public-ip" {
  value = aws_eip.genwizard4-eip.public_ip 
  description = "The Public IP address"
}

#Public DNS
output "eip-public-dns" {
  value = aws_eip.genwizard4-eip.public_dns
  description = "The Public DNS associated with the Elastic IP address"
}

#Instance
output "eip-instance-id" {
  value = aws_eip.genwizard4-eip.instance
  description = "The ID of the attached instance"
}

#Network Interface ID
output "eip-net-interface-id" {
  value = aws_eip.genwizard4-eip.network_interface
  description = "The ID of the attached network interface"
}

#Public IPv4 pool
output "pub-ipv4-pool" {
  value = aws_eip.genwizard4-eip.public_ipv4_pool
  description = "EC2 IPv4 address pool identifier"
}
