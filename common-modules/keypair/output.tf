output "key_pair_name" {
  description = "The name of the created AWS key pair"
  value       = aws_key_pair.keypair.key_name
}
