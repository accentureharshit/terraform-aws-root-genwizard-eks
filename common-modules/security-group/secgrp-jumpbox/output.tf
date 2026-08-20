#Security Group ID
output "secgrp-jumpbox-id"{
    value = aws_security_group.secgrp-jumpbox.id
}


#Security Group Name
output "secgrp-jumpbox-name"{
    value       = aws_security_group.secgrp-jumpbox.name
    description = "Security group name"
}

#Security Group ARN
output "secgrp-jumpbox-arn"{
    value       = aws_security_group.secgrp-jumpbox.arn
    description = "The ARN of the security group"
}

#Security Group VPC ID
output "secgrp-jumpbox-vpc-id"{
    value       = aws_security_group.secgrp-jumpbox.vpc_id
    description = "The VPC ID"
}

#Security Group Owner ID
output "secgrp-jumpbox-owner-id"{
    value       = aws_security_group.secgrp-jumpbox.owner_id
    description = "The owner ID"
}

#Security Group Description
output "secgrp-jumpbox-desc"{
    value       = aws_security_group.secgrp-jumpbox.description
    description = "The description of the security group"
}


#Security Group Egress rule
output "secgrp-jumpbox-egress"{
    value       = aws_security_group.secgrp-jumpbox.egress
    description = "The Security group egress rules"
}