
output "ip-set-id"{
    value = aws_wafv2_ip_set.ip-set.id
}

output "ip-set-arn"{
    value       = aws_wafv2_ip_set.ip-set.arn
}

output "ip-set-name"{
    value       = aws_wafv2_ip_set.ip-set.name
}