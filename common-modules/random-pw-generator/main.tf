resource "random_password" "password" {
  length           = var.password-length
  special          = true
  override_special = "!#$%&*()-_=+[]?"
  upper            = true
  lower            = true
  #number           = true
  numeric          = true
  min_special      = var.min-special-char
  
}