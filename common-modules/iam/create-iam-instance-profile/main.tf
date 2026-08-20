resource "aws_iam_instance_profile" "instance-profile" {
  name = var.instance-profile-name
  role = var.instance-role-name
}