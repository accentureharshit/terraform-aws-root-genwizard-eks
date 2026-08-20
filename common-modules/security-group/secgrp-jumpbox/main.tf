#Create security group
resource "aws_security_group" "secgrp-jumpbox" {
  name        = var.sg-name
  vpc_id      = var.vpc-id
  description = "Allow HTTPS access to the jumpbox"

  ingress {
    cidr_blocks      = ["121.241.202.139/32"]
    description      = ""
    from_port        = 443
    ipv6_cidr_blocks = []
    prefix_list_ids  = []
    protocol         = "tcp"
    security_groups  = []
    self             = false
    to_port          = 443
  }

ingress {
    cidr_blocks      = ["3.21.235.234/32"]
    description      = "US RAS VPN"
    from_port        = 443
    ipv6_cidr_blocks = []
    prefix_list_ids  = []
    protocol         = "tcp"
    security_groups  = []
    self             = false
    to_port          = 443
  }

  ingress {
   cidr_blocks      = ["118.185.162.128/32"]
   description      = "New CDC VPN IP (2f)"
   from_port        = 443
   ipv6_cidr_blocks = []
   prefix_list_ids  = []
   protocol         = "tcp"
   security_groups  = []
   self             = false
   to_port          = 443
    }

   ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["10.1.30.224/32"]
    description = "ssh tunnel"
  }

  
   ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["106.217.211.5/32"]
    description = "Bangalore"
  }

  #  ingress {
  #   from_port   = 443
  #   to_port     = 443
  #   protocol    = "tcp"
  #   cidr_blocks = ["121.241.202.136/32"]
  #   description = "BDC7 VPN"
  # }

  ingress {
   cidr_blocks      = ["121.241.202.136/29"]
   description      = "BANGALORE_VPN Ranged"
   from_port        = 443
   ipv6_cidr_blocks = []
   prefix_list_ids  = []
   protocol         = "tcp"
   security_groups  = []
   self             = false
   to_port          = 443
  }

  ingress {
   cidr_blocks      = ["121.241.202.138/32"]
   description      = ""
   from_port        = 443
   ipv6_cidr_blocks = []
   prefix_list_ids  = []
   protocol         = "tcp"
   security_groups  = []
   self             = false
   to_port          = 443
  }

  ingress {
   cidr_blocks      = ["3.68.134.234/32"]
   description      = ""
   from_port        = 443
   ipv6_cidr_blocks = []
   prefix_list_ids  = []
   protocol         = "tcp"
   security_groups  = []
   self             = false
   to_port          = 443
  }


  ingress {
   cidr_blocks      = ["144.36.206.27/32"]
   description      = "BDC VPN"
   from_port        = 443
   ipv6_cidr_blocks = []
   prefix_list_ids  = []
   protocol         = "tcp"
   security_groups  = []
   self             = false
   to_port          = 443
  }

   ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["121.241.202.137/32"]
    description = "BANGALORE_VPN"
  }

   ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["144.36.210.111/32"]
    description = "Chennai vpn ip for testing purpose"
  }

   ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["144.36.211.130/32"]
    description = "Chennai public ip"
  }

   ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["170.251.104.81/32"]
    description = "mnl vpn"
  }

   ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["18.156.20.123/32"]
    description = "mywizard vpn - frc"
  }

   ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["3.225.87.217/32"]
    description = "ramadevi.mahadevan"
  }

   ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["3.88.95.37/32"]
    description = "Ashburn VPN"
  }

   ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["35.171.221.25/32"]
    description = "ansible nat"
  }

   ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["49.206.42.160/32"]
    description = ""
  }

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["52.3.27.67/32"]
    description = ""
  }

   ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["65.0.216.42/32"]
    description = "mdc8 vpn"
  }

   ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    self = true
    description = ""
  }


   ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    self = true
    description = ""
  }
   ingress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["10.10.0.0/16"]
    description = "Azure AD"
  }


  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = [var.vpc-cidr-block]
    description = ""
  }

     egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["10.10.0.0/16"]
    description = "Azure AD"
  }

  egress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["10.156.7.8/32"]
    description = ""
  }

  egress {
    from_port   = 8140
    to_port     = 8140
    protocol    = "tcp"
    cidr_blocks = ["54.210.86.135/32","54.224.127.207/32"]
    description = "Foreman"
  }

  egress {
    from_port   = 8089
    to_port     = 8089
    protocol    = "tcp"
    cidr_blocks = ["10.51.6.0/25"]
    description = "splunk deployment server"
  }

  egress {
    from_port   = 9997
    to_port     = 9998
    protocol    = "tcp"
    cidr_blocks = ["10.51.6.0/25"]
    description = "splunk ds & indexer"
  }

  egress {
    cidr_blocks      = ["10.159.252.0/22"]
    description      = "poc vpc"
    from_port        = 22
    ipv6_cidr_blocks = []
    prefix_list_ids  = []
    protocol         = "tcp"
    security_groups  = []
    self             = false
    to_port          = 22
  }

  tags = merge(
              tomap({
                "Name" = var.sg-name,
                "Notes" = var.sg-notes,
                "Environment" = var.sg-environment,
                "Application" = var.sg-application,
                "Public" = var.sg-public,
                "timestamp" = var.sg-created-date
}), 
              var.default-tags
            )
  lifecycle {
    ignore_changes = [tags]
  }
}