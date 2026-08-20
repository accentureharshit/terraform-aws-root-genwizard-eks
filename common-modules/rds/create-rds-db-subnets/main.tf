###Containerized Module for RDS, DB SUBNETS AND PARAMATER GROUPS(WITH DEFAULT PARAMETERS)

#Create DB subnet groups
resource "aws_db_subnet_group" "db_subnet_group" {
  name       = var.db-subnet-grp-name
  subnet_ids = [var.subnet-a, var.subnet-b]
  description = "DB Subnet group"

  tags = merge(
              tomap( {
                Name = var.db-subnet-grp-name,
                Notes = "DB Subnet group",
                Environment = var.env-type,
                "ProductCode"= "GENWIZ",
                "Environment"= "DEV",
                "MaintenanceWindow" = "15_22",
                "VPCgroup" = "greenfield",
                "Backup_Plan" = "default"    

}), 
            )
  lifecycle {
    ignore_changes = [tags["CreatedDate"]]
  }
}