variable "name" {
  description = "Name of the IAM role"
  type        = string
}

variable "description" {
  description = "Human-readable description of the role's purpose"
  type        = string
  default     = ""
}

variable "assume_role_principals" {
  description = "List of ARNs (users, roles, services) allowed to assume this role"
  type        = list(string)
}

variable "policy_arns" {
  description = "List of managed IAM policy ARNs to attach to the role"
  type        = list(string)
  default     = []
}

variable "inline_policies" {
  description = "Map of inline policy name => JSON policy document"
  type        = map(string)
  default     = {}
}

variable "max_session_duration" {
  description = "Maximum session duration in seconds (3600-43200)"
  type        = number
  default     = 3600
}

variable "tags" {
  description = "Resource tags"
  type        = map(string)
  default     = {}
}
