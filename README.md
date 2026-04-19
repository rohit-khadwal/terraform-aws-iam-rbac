# terraform-aws-iam-rbac

Reusable Terraform modules for AWS IAM role-based access control — least-privilege policies, MFA enforcement, and cross-account access patterns used at enterprise scale.

![Terraform](https://img.shields.io/badge/Terraform-1.7+-7B42BC?style=flat-square&logo=terraform)
![License](https://img.shields.io/badge/License-MIT-green?style=flat-square)
![CI](https://img.shields.io/github/actions/workflow/status/rohit-khadwal/terraform-aws-iam-rbac/terraform-validate.yml?style=flat-square&label=validate)

## Architecture

```
                    ┌─────────────────────────┐
                    │    Management Account   │
                    │  (Hub)                  │
                    │  ┌───────────────────┐  │
                    │  │  IAM Identity     │  │
                    │  │  Center / Users   │  │
                    │  └────────┬──────────┘  │
                    └───────────┼─────────────┘
                                │ sts:AssumeRole
          ┌─────────────────────┼──────────────────────┐
          ▼                     ▼                      ▼
  ┌──────────────┐    ┌──────────────────┐   ┌──────────────────┐
  │  Dev Account │    │  Staging Account │   │  Prod Account    │
  │  CrossAcct   │    │  CrossAcct Role  │   │  CrossAcct Role  │
  │  Role        │    │  (PowerUser)     │   │  (ReadOnly+MFA)  │
  └──────────────┘    └──────────────────┘   └──────────────────┘
```

## Modules

| Module | Description |
|--------|-------------|
| `iam-role` | IAM role with managed + inline policies, MFA-enforced trust policy |
| `iam-policy` | IAM policy from structured statement objects (no JSON strings) |
| `cross-account-role` | Cross-account assume-role with external ID and optional MFA |

## Security Features

- **MFA enforcement** — `aws:MultiFactorAuthPresent: true` condition on all human-assumable roles
- **Confused deputy protection** — `sts:ExternalId` condition on cross-account roles
- **Least privilege by default** — no wildcard actions; statements require explicit resource scoping
- **No inline JSON** — policies declared as structured HCL objects, validated by `terraform validate`
- **GitHub Actions CI** — runs `terraform fmt` + `terraform validate` on every push

## Usage

### IAM Role

```hcl
module "ops_role" {
  source = "github.com/rohit-khadwal/terraform-aws-iam-rbac//modules/iam-role"

  name        = "OpsEngineer"
  description = "Operations team role with read access"

  assume_role_principals = ["arn:aws:iam::123456789012:root"]
  policy_arns            = ["arn:aws:iam::aws:policy/ReadOnlyAccess"]

  tags = { Team = "Ops", ManagedBy = "terraform" }
}
```

### IAM Policy

```hcl
module "s3_read_policy" {
  source = "github.com/rohit-khadwal/terraform-aws-iam-rbac//modules/iam-policy"

  name = "S3ReadOnly"
  statements = [
    {
      actions   = ["s3:GetObject", "s3:ListBucket"]
      resources = ["arn:aws:s3:::my-bucket", "arn:aws:s3:::my-bucket/*"]
    }
  ]
}
```

### Cross-Account Role

```hcl
module "cicd_role" {
  source = "github.com/rohit-khadwal/terraform-aws-iam-rbac//modules/cross-account-role"

  role_name           = "CICDDeployRole"
  trusted_account_ids = ["111122223333"]
  external_id         = "my-external-id"
  require_mfa         = false
  policy_arns         = ["arn:aws:iam::aws:policy/PowerUserAccess"]
}
```

## Prerequisites

- Terraform >= 1.7
- AWS provider >= 5.0
- AWS credentials with `iam:*` permissions in the target account

## Running Locally

```bash
cd examples/developer-access
terraform init
terraform plan
terraform apply
```

## CI/CD

GitHub Actions runs on every push and PR:
- `terraform fmt -check -recursive`
- `terraform validate` on each module

These patterns are inspired by the Wells Fargo Landing Zone engineering team's work managing developer access across 2,000+ AWS accounts.
