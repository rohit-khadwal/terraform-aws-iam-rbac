output "role_arn" {
  value = aws_iam_role.cross_account.arn
}

output "role_name" {
  value = aws_iam_role.cross_account.name
}
