#create an S3 bucket WITH PRIVATE ACL DISABLED and Amazon S3-managed keys (SSE-S3) 

resource "aws_s3_bucket" "s3-bucket" {
  bucket = var.bucket-name
  #region = var.region

  tags = merge(
              tomap({
                Name = var.bucket-name
                Notes = var.bucket-notes
 }), 
              var.default-tags
            )
  lifecycle {
    ignore_changes = [server_side_encryption_configuration]
  }
}

resource "aws_s3_bucket_public_access_block" "block" {
 bucket = aws_s3_bucket.s3-bucket.id

 block_public_acls       = true
 block_public_policy     = true
 ignore_public_acls      = true
 restrict_public_buckets = true
}


resource "aws_s3_bucket_server_side_encryption_configuration" "s3-encryption" {
  bucket = aws_s3_bucket.s3-bucket.bucket

  rule {
    bucket_key_enabled = true

    apply_server_side_encryption_by_default {
        sse_algorithm = "AES256" 
        }

  }
}

resource "aws_s3_bucket_versioning" "bucket_versioning" {
  bucket = aws_s3_bucket.s3-bucket.id
  versioning_configuration {
    status = "Enabled"
  }
}