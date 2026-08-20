##This module is created based on the AWS WAF Security Automations
##For reference, please read documentation:  https://docs.aws.amazon.com/solutions/latest/security-automations-for-aws-waf/overview.html
##Rules included in this script:
##Allowed and Denied IP List 
##IP Reputation List 
##HTTPFloodRate
#AWS Managed Rules

# AWS #provider and region
data "aws_caller_identity" "current" {}
data "aws_partition" "current" {}


###
# WAF Web ACL & Rules
resource "aws_wafv2_web_acl" "WAFWebACL" {
  name        = var.web-acl-name
  description = var.waf-description
  scope       = var.scope

  default_action {
    allow {}
  }
  visibility_config {
    cloudwatch_metrics_enabled = true
    metric_name                = "${var.web-acl-name}"
    sampled_requests_enabled   = true
  }

## WHITELIST RULE
  rule {
    name     = "${var.web-acl-name}-WhitelistRule"
    priority = var.whitelist-priority
    action {
      count {}
    }
    rule_label {
      name = "WhitelistRule"
    }
    statement {
      or_statement {
        statement {
          ip_set_reference_statement {
            arn = var.WAFWhitelistSetV4-arn
          }
        }
        statement {
          ip_set_reference_statement {
            arn = var.WAFWhitelistSetV6-arn
          }
        }
        statement {
          byte_match_statement {
            positional_constraint = "EXACTLY"
            search_string         = "/api/v2/acnopenai/chatcompletion"
            field_to_match {
              uri_path {}
            }
            text_transformation {
              priority = 0
              type     = "NONE"
            }
          }
        }
        statement {
          byte_match_statement {
            positional_constraint = "EXACTLY"
            search_string         = "/api/v2/acnopenai/upload"
            field_to_match {
              uri_path {}
            }
            text_transformation {
              priority = 0
              type     = "NONE"
            }
          }
        }
        statement {
          byte_match_statement {
            positional_constraint = "CONTAINS"
            search_string         = "/api/v2/acnopenai"
            field_to_match {
              uri_path {}
            }
            text_transformation {
              priority = 0
              type     = "NONE"
            }
          }
        }
      }
    }
    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "${var.web-acl-name}-WhitelistRule"
      sampled_requests_enabled   = true
    }
  }

  rule {
    name = "${var.web-acl-name}-HttpFloodRateBasedRule"
    priority = var.httpflood-priority
    action {
      block {
        custom_response {
          custom_response_body_key = "custom-response-genwizard4-403-httpflood"
          response_code = 403
                    }
    }
}
    rule_label {
      name = "HttpFloodRateBasedRule"
    }
          statement {

              rate_based_statement {
                  aggregate_key_type = var.aggregate-key-type
                  limit              = var.http-flood-limit
                }
            }

          visibility_config {
              cloudwatch_metrics_enabled = true 
              metric_name                = "${var.web-acl-name}-HttpFloodRateBasedRule"
              sampled_requests_enabled   = true 
            }
        }
  

  rule {
    name     = "${var.web-acl-name}-BlacklistRule"
    priority = var.blacklist-priority
    action {
      block {
        custom_response {
          custom_response_body_key = "custom-response-genwizard4-403-blacklist"
          response_code = 403
                    }
    }
    }
    rule_label {
      name = "BlacklistRule"
    }
    statement {
    ip_set_reference_statement {
    arn = var.WAFBlacklistSetV6-arn
    }
    }
    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "${var.web-acl-name}-BlacklistRule"
      sampled_requests_enabled   = true
    }
  }

  rule {
    name     = "${var.web-acl-name}-IPReputationListsRule"
    priority = var.iprep-priority
    action {
      block {
        custom_response {
          custom_response_body_key = "genwizard4-403-custom-response"
          response_code = 403
                    }
    }
  }
    rule_label {
      name = "IPReputationListsRule"
    }
    statement {
      or_statement {
        statement {
          ip_set_reference_statement {
            arn = var.WAFReputationListsSetV4-arn
          }
        }
        statement {

          ip_set_reference_statement {
            arn = var.WAFReputationListsSetV6-arn
          }
        }
      }
    }
    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "${var.web-acl-name}-IPReputationListsRule"
      sampled_requests_enabled   = true
    }
  }

#### MANAGED RULES SET ####

##AWSManagedRulesCommonRuleSet
  rule {
    name     = "AWS-AWSManagedRulesCommonRuleSet"
    priority = var.managedcommon-priority

    override_action {
      none  {}
    }

    statement {
      managed_rule_group_statement {
        name        = "AWSManagedRulesCommonRuleSet"
        vendor_name = "AWS"

      rule_action_override {
        name = "SizeRestrictions_BODY"

      action_to_use {
        count {
           }
          }
        }
      rule_action_override {
        name = "NoUserAgent_HEADER"

      action_to_use {
        count {
           }
          }
        }
      rule_action_override {
        name = "EC2MetaDataSSRF_QUERYARGUMENTS"

      action_to_use {
        count {
            }
          }
        }
      rule_action_override {
        name = "EC2MetaDataSSRF_BODY"

      action_to_use {
        count {
            }
          }
        }
      rule_action_override {
        name = "SizeRestrictions_QUERYSTRING"

      action_to_use {
        count {
            }
          }
        }

      rule_action_override {
        name = "CrossSiteScripting_BODY"

      action_to_use {
        count {
            }
          }
        }
      }
    }


    visibility_config {
      cloudwatch_metrics_enabled = false
      metric_name                = "AWS-AWSManagedRulesCommonRuleSet"
      sampled_requests_enabled   = true
    }
  }

##AWSManagedRulesAmazonIpReputationList
  rule {
    name     = "AWS-AWSManagedRulesAmazonIpReputationList"
    priority = var.managedawsiprep-priority

    override_action {
      none  {}
    }

    statement {
      managed_rule_group_statement {
        name        = "AWSManagedRulesAmazonIpReputationList"
        vendor_name = "AWS"

      }
    }


    visibility_config {
      cloudwatch_metrics_enabled = false
      metric_name                = "AWS-AWSManagedRulesAmazonIpReputationList"
      sampled_requests_enabled   = true
    }
  }

##AWSManagedRulesKnownBadInputsRuleSet
  rule {
    name     = "AWS-AWSManagedRulesKnownBadInputsRuleSet"
    priority = var.managedbadinputs-priority

    override_action {
      none  {}
    }

    statement {
      managed_rule_group_statement {
        name        = "AWSManagedRulesKnownBadInputsRuleSet"
        vendor_name = "AWS"

      }
    }


    visibility_config {
      cloudwatch_metrics_enabled = false
      metric_name                = "AWS-AWSManagedRulesKnownBadInputsRuleSet"
      sampled_requests_enabled   = true
    }
  }


##AWSManagedRulesWindowsRuleSet
  rule {
    name     = "AWS-AWSManagedRulesWindowsRuleSet"
    priority = var.managedwindows-priority

    override_action {
      none  {}
    }

    statement {
      managed_rule_group_statement {
        name        = "AWSManagedRulesWindowsRuleSet"
        vendor_name = "AWS"

      rule_action_override {
        name = "PowerShellCommands_BODY"
        action_to_use {
          block {}
        }
      }
      rule_action_override {
        name = "WindowsShellCommands_BODY"
        action_to_use {
          count {}
        }
      }
      }
    }


    visibility_config {
      cloudwatch_metrics_enabled = false
      metric_name                = "AWS-AWSManagedRulesWindowsRuleSet"
      sampled_requests_enabled   = true
    }
  }

##AWSManagedRulesLinuxRuleSet
  rule {
    name     = "AWS-AWSManagedRulesLinuxRuleSet"
    priority = var.managedlinux-priority

    override_action {
      none  {}
    }

    statement {
      managed_rule_group_statement {
        name        = "AWSManagedRulesLinuxRuleSet"
        vendor_name = "AWS"

      }
    }


    visibility_config {
      cloudwatch_metrics_enabled = false
      metric_name                = "AWS-AWSManagedRulesLinuxRuleSet"
      sampled_requests_enabled   = true
    }
  }

##AWSManagedRulesAdminProtectionRuleSet
  rule {
    name     = "AWS-AWSManagedRulesAdminProtectionRuleSet"
    priority = var.managedadmin-priority
    
    override_action {
      none  {}
  }

    statement {
      managed_rule_group_statement {
        name        = "AWSManagedRulesAdminProtectionRuleSet"
        vendor_name = "AWS"
        
      rule_action_override {
        name = "AdminProtection_URIPATH"

      action_to_use {
        count {
           }
          }
        }
      }
    }


    visibility_config {
      cloudwatch_metrics_enabled = false
      metric_name                = "AWS-AWSManagedRulesAdminProtectionRuleSet"
      sampled_requests_enabled   = true
    }
  }

##AWSManagedRulesAnonymousIpList
  rule {
    name     = "AWS-AWSManagedRulesAnonymousIpList"
    priority = var.managedanonip-priority

    override_action {
      none  {}
    }

    statement {
      managed_rule_group_statement {
        name        = "AWSManagedRulesAnonymousIpList"
        vendor_name = "AWS"

      rule_action_override {
        name = "HostingProviderIPList"
        
        action_to_use {
          count {
              }
            }
        }

      }
    }


    visibility_config {
      cloudwatch_metrics_enabled = false
      metric_name                = "AWS-AWSManagedRulesAnonymousIpList"
      sampled_requests_enabled   = true
    }
  }

##AWSManagedRulesSQLiRuleSet
  rule {
    name     = "AWS-AWSManagedRulesSQLiRuleSet"
    priority = var.managedsql-priority

    override_action {
      none  {}
    }

    statement {
      managed_rule_group_statement {
        name        = "AWSManagedRulesSQLiRuleSet"
        vendor_name = "AWS"

      }
    }


    visibility_config {
      cloudwatch_metrics_enabled = false
      metric_name                = "AWS-AWSManagedRulesSQLiRuleSet"
      sampled_requests_enabled   = true
    }
  }

##AWSManagedRulesPHPRuleSet
  rule {
    name     = "AWS-AWSManagedRulesPHPRuleSet"
    priority = var.managedphp-priority

    override_action {
      none  {}
    }

    statement {
      managed_rule_group_statement {
        name        = "AWSManagedRulesPHPRuleSet"
        vendor_name = "AWS"

        rule_action_override {
          name = "PHPHighRiskMethodsVariables_BODY"

          action_to_use {
            count {}
          }
        }
      }
    }


    visibility_config {
      cloudwatch_metrics_enabled = false
      metric_name                = "AWS-AWSManagedRulesPHPRuleSet"
      sampled_requests_enabled   = true
    }
  }

  custom_response_body {
    content      = <<-EOT
                <!DOCTYPE html>
                <html>
                <head>
                <style>
                h1 {text-align: center;}
                p {text-align: center;}
                div {text-align: center;}
                </style>
                </head>
                <body>
                
                <h1>403 Forbidden</h1>
                <p>GenWizard WAF Implementation</p>
                <div>2023</div>
                
                </body>
                </html>
            EOT
      content_type = "TEXT_HTML" 
      key          = "genwizard4-403-custom-response" 
        }

  custom_response_body {
    content      = <<-EOT
                <!DOCTYPE html>
                <html>
                <head>
                <style>
                h1 {text-align: center;}
                p {text-align: center;}
                div {text-align: center;}
                </style>
                </head>
                <body>
                
                <h1>403 Forbidden</h1>
                <p>GenWizard WAF Implementation</p>
                <div>HTTP_Flood_Request</div>
                
                </body>
                </html>
            EOT
      content_type = "TEXT_HTML" 
      key          = "custom-response-genwizard4-403-httpflood" 
        }

  custom_response_body {
    content      = <<-EOT
                <!DOCTYPE html>
                <html>
                <head>
                <style>
                h1 {text-align: center;}
                p {text-align: center;}
                div {text-align: center;}
                </style>
                </head>
                <body>
                
                <h1>403 Forbidden</h1>
                <p>GenWizard WAF Implementation</p>
                <div>BlacklistRule</div>
                
                </body>
                </html>
            EOT
      content_type = "TEXT_HTML" 
      key          = "custom-response-genwizard4-403-blacklist" 
        }


  tags = merge(
              tomap({
                Name = var.web-acl-name
                Notes = var.waf-description
                CreatedBy = var.created-by
                CreatedDate = var.created-date
 } ), 
              var.default-tags
            )
  lifecycle {
    #Ignoring CreatedDate tags for as this is not needed to be updated for the resource
    ignore_changes = [tags["CreatedDate"]]
  }

}

