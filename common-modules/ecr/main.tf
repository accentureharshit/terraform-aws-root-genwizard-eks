resource "aws_ecr_repository" "repository" {
  name                 = var.ecr-repository-name
  image_tag_mutability = var.image-tag-mutability

  encryption_configuration {
    encryption_type = var.encryption-type
  }

  image_scanning_configuration {
    scan_on_push = false
  }

  tags = var.default-tags
}