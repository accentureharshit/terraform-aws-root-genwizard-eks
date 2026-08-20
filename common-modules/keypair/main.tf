# Generate a new SSH key pair locally
resource "tls_private_key" "keypair" {
  algorithm = "RSA"
  rsa_bits  = var.rsa_bits
}

# Create AWS Key Pair
resource "aws_key_pair" "keypair" {
  key_name   = var.key_name
  public_key = tls_private_key.keypair.public_key_openssh
}

# Save private key to S3
resource "aws_s3_object" "private_key" {
  bucket  = var.s3_bucket_name
  key     = "keypairs/${var.key_name}.pem"
  content = tls_private_key.keypair.private_key_pem
}