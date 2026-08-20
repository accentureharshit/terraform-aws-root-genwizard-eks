
output "id"{
    value       =  aws_db_parameter_group.db_rds_pg.id
    description = "The parameter group name"
}