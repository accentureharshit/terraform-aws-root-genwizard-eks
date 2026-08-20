
#Create Parameter group with DEFAULT PARAMETERS
resource "aws_db_parameter_group" "db_rds_pg" {
  name   = var.db-param-grp-name
  family = var.param-group-family
  description = "Parameter group for ${var.initiative}"

  parameter {
    name  = "rds.force_ssl"
    value = "1"
    apply_method = "pending-reboot"
  }
  # parameter {
  #   name  = "rds.force_ssl"
  #   value = "1"
  #   apply_method = "pending-reboot"
  # }
  # parameter {
  #   name  = "rds.force_ssl"
  #   value = "1"
  #   apply_method = "immediate"
  # }

  parameter {
    name  = "log_checkpoints"
    apply_method = "pending-reboot"
    value = "1"
  }

  parameter {
    name  = "log_connections"
    value = "1"
  }

  parameter {
    name  = "log_disconnections"
    value = "1"
  }

  parameter {
    name  = "log_duration"
    value = "1"
  }

  parameter {
    name  = "log_rotation_age"
    apply_method = "pending-reboot"
    value = "60"
  }


  tags = merge(
              tomap( { 
                Name = "pg-${var.initiative}",
                Notes = "Parameter group for ${var.initiative}",
                Environment = var.env-type,
                "ProductCode"= "GENWIZ",
                "Environment"= "DEV",
                "MaintenanceWindow" = "15_22",
                "VPCgroup" = "greenfield",
                "Backup_Plan" = "default"
                
  }  ), 
            )
  lifecycle {
    ignore_changes = [tags["CreatedDate"]]
  }
}
