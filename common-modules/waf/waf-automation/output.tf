output "web-acl-id"{
    value = aws_wafv2_web_acl.WAFWebACL.id
}

output "web-acl-arn"{
    value       = aws_wafv2_web_acl.WAFWebACL.arn
}

