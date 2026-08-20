data "terraform_remote_state" "cloudshell" {
  backend = "s3"
  config = {
    bucket = "terraform-poc-state-hbshukla"
    key    = "genwizard/stage1/terraform.tfstate"
    region = "eu-west-2"
  }
}
