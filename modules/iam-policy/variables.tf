variable "name" {
  description = "Name of the IAM policy"
  type        = string
}

variable "description" {
  description = "Description of the policy"
  type        = string
  default     = ""
}

variable "statements" {
  description = "List of IAM policy statements"
  type = list(object({
    sid       = optional(string, "")
    effect    = optional(string, "Allow")
    actions   = list(string)
    resources = list(string)
    conditions = optional(list(object({
      test     = string
      variable = string
      values   = list(string)
    })), [])
  }))
}

variable "tags" {
  type    = map(string)
  default = {}
}
