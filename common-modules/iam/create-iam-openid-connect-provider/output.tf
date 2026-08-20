#ARN
output "arn"{
    value       = aws_iam_openid_connect_provider.oidc-provider.arn
    description =   "The ARN of the OIDC Provider"
}

#ARN
output "tags-all"{
    value       = aws_iam_openid_connect_provider.oidc-provider.tags_all
    description =   "Map of tags assigned to the resource, including those inherited from the provider default_tags configuration block."
}


