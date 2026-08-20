#Security Group ID
output "secgrp-genwizard4-client-id"{
    value       = aws_security_group.secgrp-genwizard4-client.id
    description = "Security group id"
}

#Security Group Name
output "secgrp-genwizard4-client-name"{
    value       = aws_security_group.secgrp-genwizard4-client.name
    description = "Security group name"
}


#Security Group ARN
output "secgrp-genwizard4-client-arn"{
    value       = aws_security_group.secgrp-genwizard4-client.arn
    description = "The ARN of the security group"
}

#Security Group VPC ID
output "secgrp-genwizard4-client-vpc-id"{
    value       = aws_security_group.secgrp-genwizard4-client.vpc_id
    description = "The VPC ID"
}

#Security Group Owner ID
output "secgrp-genwizard4-client-owner-id"{
    value       = aws_security_group.secgrp-genwizard4-client.owner_id
    description = "The owner ID"
}

#Security Group Description
output "secgrp-genwizard4-client-desc"{
    value       = aws_security_group.secgrp-genwizard4-client.description
    description = "The description of the security group"
}

#Security Group Ingress rule
output "secgrp-genwizard4-client-ingress"{
    value       = aws_security_group.secgrp-genwizard4-client.ingress
    description = "The Security group ingress rules"
}

#Security Group Egress rule
output "secgrp-genwizard4-client-egress"{
    value       = aws_security_group.secgrp-genwizard4-client.egress
    description = "The Security group egress rules"
}