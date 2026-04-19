# Example: Cross-account role allowing a CI/CD pipeline account to deploy

module "cicd_deploy_role" {
  source = "../../modules/cross-account-role"

  role_name           = "CICDDeployRole"
  trusted_account_ids = ["111122223333"]
  require_mfa         = false
  external_id         = "cicd-external-id-change-me"

  policy_arns = [
    "arn:aws:iam::aws:policy/PowerUserAccess",
  ]

  tags = {
    Purpose   = "ci-cd-deployment"
    ManagedBy = "terraform"
  }
}

output "cicd_role_arn" {
  value = module.cicd_deploy_role.role_arn
}
