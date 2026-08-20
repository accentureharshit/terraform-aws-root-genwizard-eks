output "efs_id" {
  value = aws_efs_file_system.efs.id
}

output "efs_mount_target_ids" {
  value = [for mt in aws_efs_mount_target.mt : mt.id]
}

output "efs_access_point_ids" {
  value = { for k, v in aws_efs_access_point.ap : k => v.id }
}
