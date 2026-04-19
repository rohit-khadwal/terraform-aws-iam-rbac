variable "role_name" {
  description = "Name of the cross-account role"
  type        = string
}

variable "trusted_account_ids" {
  description = "List of AWS account IDs allowed to assume this role"
  type        = list(string)
}

variable "trusted_role_arns" {
  description = "Specific role ARNs in trusted accounts allowed to assume this role"
  type        = list(string)
  default     = []
}

variable "policy_arns" {
  type    = list(string)
  default = []
}

variable "require_mfa" {
  description = "Require MFA when assuming this role"
  type        = bool
  default     = true
}

variable "external_id" {
  description = "Optional external ID for confused deputy protection"
  type        = string
  default     = ""
}

variable "tags" {
  type    = map(string)
  default = {}
}
