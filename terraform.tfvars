aws_region        = "eu-west-2"
environment       = "dev"
ClientName        = "genwizard-poc"
accenture         = false

# EKS
eks_ami            = "ami-089efa790bac00009"
node_instance_type = "t3.xlarge"
eks_lt_node_volume_size = 50

# RDS
rds_instance_class_type = "db.t3.medium"
db_storage_size         = 50

# ElastiCache Redis
redis_node_type         = "cache.t3.micro"
redis_num_node          = 1
preferred_cluster_az    = ["eu-west-2a", "eu-west-2b"]

# Tags
CustomerEnterpriseID = "h.b.shukla"
WBSEcode             = "AUQY6001"
initiative           = "genwizard4"
service_end_date     = "11/05/2027"
secondary_poc        = "h.b.shukla"
AIRID                = "244002"
created_by           = "terraform"
