output "ebs_id" {
  value = try(aws_ebs_volume.ebs[0].id, null)
}
