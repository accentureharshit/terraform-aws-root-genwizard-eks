#Identifier of the DLM Lifecycle Policy
#ARN of the DLM Lifecycle Policy
output "log-group-arn" {
  value =   aws_cloudwatch_log_group.log-group.arn
  description   =   "CloudWatch Log Group ARN"
}
output "log-group-name" {
  value =   aws_cloudwatch_log_group.log-group.name
  description   =   "CloudWatch Log Group Name"
}
