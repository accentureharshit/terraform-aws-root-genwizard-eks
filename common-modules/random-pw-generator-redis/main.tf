resource "random_password" "password-redis" {
  length           = var.password-length
  special          = true
  override_special = "!&#$^<>-"
  upper            = true
  lower            = true
  #number           = true
  numeric          = true
  min_special      = var.min-special-char
  
}