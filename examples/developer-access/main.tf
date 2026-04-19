# Example: Grant a developer team read-only access to S3 and CloudWatch Logs

module "developer_readonly_policy" {
  source = "../../modules/iam-policy"

  name        = "DeveloperReadOnly"
  description = "Read-only access to S3 and CloudWatch Logs for developers"

  statements = [
    {
      sid       = "S3ReadOnly"
      actions   = ["s3:GetObject", "s3:ListBucket", "s3:GetBucketLocation"]
      resources = ["arn:aws:s3:::*"]
    },
    {
      sid     = "CloudWatchLogsRead"
      actions = ["logs:DescribeLogGroups", "logs:DescribeLogStreams", "logs:GetLogEvents", "logs:FilterLogEvents"]
      resources = ["arn:aws:logs:*:*:*"]
    },
  ]
}

module "developer_role" {
  source = "../../modules/iam-role"

  name        = "DeveloperReadOnly"
  description = "Assumable role for developers with read-only access"

  assume_role_principals = [
    "arn:aws:iam::123456789012:root",
  ]

  policy_arns = [module.developer_readonly_policy.policy_arn]

  tags = {
    Team        = "Platform"
    Environment = "shared"
    ManagedBy   = "terraform"
  }
}

output "developer_role_arn" {
  value = module.developer_role.role_arn
}
