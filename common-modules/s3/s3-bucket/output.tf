#Bucket Name/ID
output "s3-name"{
    value       = aws_s3_bucket.s3-bucket.id
    description = "The bucket name"
}

#Bucket ARN
output "s3-arn"{
    value       = aws_s3_bucket.s3-bucket.arn
    description = "The bucket arn"
}


#Bucket Domain name
output "s3-domain-name"{
    value       = aws_s3_bucket.s3-bucket.bucket_domain_name
    description = "The bucket domain name"
}


#Bucket Regional Domain name
output "s3-regional-dn"{
    value       = aws_s3_bucket.s3-bucket.bucket_regional_domain_name
    description = "The bucket region-specific domain name"
}

#Bucket Hosted Zone ID
output "s3-hosted-zone-id"{
    value       = aws_s3_bucket.s3-bucket.hosted_zone_id
    description = "The Route 53 Hosted Zone ID for this bucket's region"
}

#Bucket Region
output "s3-region"{
    value       = aws_s3_bucket.s3-bucket.region
    description = "The AWS region this bucket resides in"
}