resource "aws_wafv2_web_acl_logging_configuration" "waf-log-config" {
  log_destination_configs = [var.waf-log-destination-arn]
  resource_arn            = var.waf-web-acl-arn

}