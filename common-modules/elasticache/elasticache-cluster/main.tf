resource "aws_elasticache_replication_group" "elasticache-cluster" {    

    #Cluster info
    replication_group_id        = var.replication-group-id
    description                 = var.description


    #Location
    preferred_cache_cluster_azs = var.preferred-cluster-az
    automatic_failover_enabled  = var.automatic-failover-enabled
    multi_az_enabled = var.multi-az

    #Cluster Settings
    engine = var.engine
    engine_version = var.engine-version
    port                        = var.port
    parameter_group_name        = var.parameter-group-name
    node_type                   = var.node-type
    num_cache_clusters          = var.num-cache-clusters
    
    #Connectivity
    subnet_group_name    = var.subnet-group-name
    security_group_ids   = var.security-group-ids

    #Security
    at_rest_encryption_enabled  = var.at-rest-encryption-enabled
    transit_encryption_enabled  = var.transit-encryption-enabled
    kms_key_id  = var.kms-key-id
    auth_token = var.auth-token
    #auth_token_update_strategy = var.auth-token-update-strategy

    apply_immediately          = var.apply-immediately
    #Backup
    auto_minor_version_upgrade = var.auto-minor-version-upgrade
    maintenance_window         = var.maintenance-window
    snapshot_window            = var.snapshot-window
    snapshot_retention_limit  = var.snapshot-retention-limit

    
    #Logs

    log_delivery_configuration {
        destination      = var.log-destination
        destination_type = var.log-destination-type
        log_format       = var.log-format
        log_type         = "slow-log"
    }

    log_delivery_configuration {
        destination      = var.log-destination
        destination_type = var.log-destination-type
        log_format       = var.log-format
        log_type         = "engine-log"
    }

    tags = merge(
                tomap({
                    "Name" = var.replication-group-id,
                    "Notes" = var.description,
                    "CreatedDate" = var.created-date,
                    "CreatedBy" = var.created-by
    }), 
                var.default-tags
        )
    lifecycle {
        ignore_changes = [tags["CreatedDate"],auth_token]
    }


}