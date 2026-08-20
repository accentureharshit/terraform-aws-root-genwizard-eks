variable "rds-db-engine" {}
variable "rds-db-engine-version" {}
variable "db-instance-identifier" {}
variable "db-instance-name" {}
variable "masterdb-username" {}
variable "masterdb-password" {}
variable "db-instance-class" {}
variable "db-storage-type" {}
variable "db-storage-size" {}
variable "max-allocated-storage" {}
variable "multi_az" {}
variable "rds-db-sg" {}
#variable "rds-az" {}
variable "rds-port" {}
variable "rds-kms-id" {}
variable "final-snapshot-name" {}
variable "db-subnet-grp-name" {}
variable "param-grp-name" {}
variable "rds-cw-logexports" {}
variable "perf-insights-enabled" {
    default = true
}
variable "perf-insights-retention-period" {
    default = 7
}
variable "license-model" {
    default = 7
}

variable "default-tags"{
    type = map
}
variable "env-type" {}
variable "created-by" {}
variable "created-date" {}