
output "arn"{
    value       =  aws_db_instance.rds-db.arn
    description = "The RDS Group name"
}


output "domain_fqdn"{
    value       =  aws_db_instance.rds-db.domain_fqdn
    description = "The RDS Group domain_fqdn"
}

output "endpoint"{
    value       =  aws_db_instance.rds-db.endpoint
    description = "The RDS Group endpoint"
}