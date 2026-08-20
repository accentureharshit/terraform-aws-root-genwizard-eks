

output "id"{
    value       = aws_launch_template.launch-template.id
    description = "The ID of Launch Template"
}

output "arn"{
    value       = aws_launch_template.launch-template.arn
    description = "The ARN of Launch Template"
}

output "latest-version"{
    value       = aws_launch_template.launch-template.arn
    description = "The latest version of Launch Template"
}


