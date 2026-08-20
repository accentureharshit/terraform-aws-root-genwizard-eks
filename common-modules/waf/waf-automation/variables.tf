
variable "web-acl-name" {}
variable "scope" {}
#variable "scope-region" {}
variable "created-by" {}
variable "created-date" {}
variable "default-tags" {}
variable "aggregate-key-type"{
	type    = string
}
variable "http-flood-limit"{}
variable "waf-description"{}
# variable "asw_managed_rules_common_rule_set_exclude_rule" {
#   default     = []
#   type        = list(string)
#   description = "The ExcludedRules specification lists rules whose actions are overridden to count only."
# }

variable "enable_xss_rule" {
  description = "Enable or disable XSS Rule"
  default     = "true"
  type        = bool
}

variable "enable_sqli_rule" {
  description = "Enable or disable SQLi Rule"
  default     = "true"
  type        = bool
}

variable "WAFWhitelistSetV4-arn" {}
variable "WAFWhitelistSetV6-arn" {}
variable "WAFBlacklistSetV6-arn" {}
variable "WAFReputationListsSetV4-arn" {}
variable "WAFReputationListsSetV6-arn" {}
variable "iprep-priority" {}
variable "blacklist-priority" {}
variable "httpflood-priority" {}
variable "whitelist-priority" {}
variable "managedcommon-priority" {}
variable "managedawsiprep-priority" {}
variable "managedbadinputs-priority" {}
variable "managedwindows-priority" {}
variable "managedlinux-priority" {}
variable "managedadmin-priority" {}
variable "managedanonip-priority" {}
variable "managedsql-priority" {}
variable "managedphp-priority" {}
