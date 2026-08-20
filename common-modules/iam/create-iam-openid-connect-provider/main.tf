resource "aws_iam_openid_connect_provider" "oidc-provider" {
  client_id_list  = var.client-id-list
  url             = var.url
  tags = var.default-tags
}
