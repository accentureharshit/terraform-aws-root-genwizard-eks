variable "key_name" {
  description = "The name of the AWS key pair"
  type        = string
}

variable "rsa_bits" {
  description = "The size of the RSA key"
  type        = number
  default     = 4096
}

variable "s3_bucket_name" {
  description = "S3 bucket name where the private key will be stored"
  type        = string
}