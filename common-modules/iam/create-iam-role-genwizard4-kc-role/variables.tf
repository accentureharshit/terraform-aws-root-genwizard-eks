variable "iam-role-notes" {}
variable "iam-role-name" {}
variable "iam-role-version" {}
variable "iam-role-policy-arn" {
    type = list(string)
}
variable "oidc_issuer_url" {}
variable "default-tags"{
    type = map
}