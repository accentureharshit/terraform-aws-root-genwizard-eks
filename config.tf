terraform {
  backend "s3" {
    bucket = "terraform-poc-state-hbshukla"
    key    = "genwizard/stage2/terraform.tfstate"
    region = "eu-west-2"
  }
}
