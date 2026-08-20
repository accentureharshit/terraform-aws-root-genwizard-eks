resource "aws_iam_role" "role" {
  description = var.iam-role-notes
  name        = var.iam-role-name
  assume_role_policy = jsonencode({
    Version = var.iam-role-version
    Statement = [
      {
        Effect    = "Allow",
        Principal = {
          Service = "ec2.amazonaws.com"
        },
        Action    = "sts:AssumeRole"
      }
    ]
  })
  managed_policy_arns = concat(
    var.iam-role-policy-arn,
    ["arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"]
  )
  tags = merge(
              tomap({
                "Name"= var.iam-role-name,
                "Notes"= var.iam-role-notes,
                "CreatedDate"= var.created-date,
                "CreatedBy"=  var.created-by,
                
}), 
              var.default-tags
            )
  lifecycle {
    ignore_changes = [tags["CreatedDate"]]
  }
}
