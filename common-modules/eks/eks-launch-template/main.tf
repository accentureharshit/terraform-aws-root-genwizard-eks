### v3 - with description parameter and snapshot id in block device mappings. typically used for existing launch templates that are updated
### v3 - uses vpc_security_group_ids argument

resource "aws_launch_template" "launch-template" {
  name = var.launch-template-name
  ebs_optimized = false
  image_id = var.ami-id
  instance_type = var.instance-type
  user_data = base64encode(<<-EOT
  MIME-Version: 1.0
  Content-Type: multipart/mixed; boundary="BOUNDARY"

  --BOUNDARY
  Content-Type: application/node.eks.aws

  ---
  apiVersion: node.eks.aws/v1alpha1
  kind: NodeConfig
  spec:
    cluster:
      name: ${var.eks-cluster-name}
      apiServerEndpoint: ${var.eks-cluster-endpoint}
      certificateAuthority: ${var.eks-cluster-ca}
      cidr: "172.20.0.0/16"

  --BOUNDARY
  Content-Type: text/x-shellscript; charset="us-ascii"

  #!/bin/bash
  set -o xtrace
  yum install -y jq

  --BOUNDARY--
EOT
)

  network_interfaces {
    associate_public_ip_address = false
    security_groups = var.vpc-security-group-ids
  }

  # vpc_security_group_ids = var.vpc-security-group-ids
  key_name = var.keypair
  description = var.description

  block_device_mappings {
    device_name = "/dev/xvda"

    ebs {
        delete_on_termination = true
        volume_size = var.ebs-root-size
        encrypted = true
        kms_key_id = var.kms-ebs-arn
        volume_type = var.volume-type
    }
  }

  tag_specifications {
    resource_type = "instance"

    tags = merge(
      tomap({
      "Name" = var.instance-name
      "k8s.io/cluster-autoscaler/${var.eks-cluster-name}"	 = "owned"
      "k8s.io/cluster-autoscaler/enabled"	                     = "true"
      "kubernetes.io/cluster/${var.eks-cluster-name}"		 = "owned"
      "ISTO_Containers" = "EKS"
    }),
            var.default-tags
    )
}

  tag_specifications {
    resource_type = "volume"

    tags = merge(
      tomap({
      "Name" = "ebs-${var.instance-name}"
      "k8s.io/cluster-autoscaler/${var.eks-cluster-name}"	 = "owned"
      "k8s.io/cluster-autoscaler/enabled"	                     = "true"
      "kubernetes.io/cluster/${var.eks-cluster-name}"		 = "owned"
    }),
            var.default-tags
    )

}
  tags = merge(
              tomap({
                Name = var.launch-template-name
                Notes = "Launch template for ${var.launch-template-name}"
                "k8s.io/cluster-autoscaler/${var.eks-cluster-name}"	 = "owned"
                "k8s.io/cluster-autoscaler/enabled"	                     = "true"
                "kubernetes.io/cluster/${var.eks-cluster-name}"		 = "owned"
 } ), 
            var.default-tags
            )
    lifecycle {
    #Ignoring CreatedDate tags as this is not needed to be updated for the resource
    ignore_changes = [tags["CreatedDate"],user_data,image_id,description]
    }
}
