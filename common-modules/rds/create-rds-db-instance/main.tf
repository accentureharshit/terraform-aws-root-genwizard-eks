
# #Create RDS DB Instance - Template #https://docs.aws.amazon.com/AmazonRDS/latest/APIReference/API_CreateDBInstance.html
resource "aws_db_instance" "rds-db" {
  engine                              = var.rds-db-engine #RDS PostgreSQL:"postgres" | MS SQL Standard Edition: "sqlserver-se" | MS SQL Standard Edition: "sqlserver-ee"
  engine_version                      = var.rds-db-engine-version
  license_model                       = var.license-model #"license-included"| RDS for PostgreSQL - postgresql-license RDS for Microsoft SQL Server - license-included
  identifier                          = var.db-instance-identifier
  db_name                             = var.db-instance-name
  username                            = var.masterdb-username
  password                            = var.masterdb-password
  instance_class                      = var.db-instance-class
  storage_type                        = var.db-storage-type
  allocated_storage                   = var.db-storage-size
  max_allocated_storage               = var.max-allocated-storage
  multi_az                            = var.multi_az
  db_subnet_group_name                = var.db-subnet-grp-name
  parameter_group_name                = var.param-grp-name
  publicly_accessible                 = false
  vpc_security_group_ids              = var.rds-db-sg
  #availability_zone                   = var.rds-az
  port                                = var.rds-port
  iam_database_authentication_enabled = false
  backup_window                       = "00:00-00:30"
  backup_retention_period             = "7"
  copy_tags_to_snapshot               = true
  storage_encrypted                   = true
  kms_key_id                          = var.rds-kms-id
  performance_insights_enabled        = var.perf-insights-enabled
  performance_insights_kms_key_id     = var.rds-kms-id
  performance_insights_retention_period = var.perf-insights-retention-period
  enabled_cloudwatch_logs_exports     = var.rds-cw-logexports # (LIST) MSSQL: MySQL and MariaDB: audit, error, general, slowquery. PostgreSQL: postgresql, upgrade. MSSQL: agent , error. Oracle: alert, audit, listener, trace
  auto_minor_version_upgrade          = true
  maintenance_window                  = "sun:01:00-sun:01:30"
  deletion_protection                 = true

  
  skip_final_snapshot                 = false
  final_snapshot_identifier           = var.final-snapshot-name #The name of your final DB snapshot when this DB instance is deleted. 

  tags = merge(
              tomap({
                Name = var.db-instance-identifier,
                Notes = "RDS PostgreSQL DB instance for GenWizard AD",
                Environment = var.env-type,
                CreatedBy = var.created-by,
                CreatedDate = var.created-date
 } ), 
              var.default-tags
            )
  lifecycle {
    ignore_changes = [tags["CreatedDate"],username,password]
  }
}