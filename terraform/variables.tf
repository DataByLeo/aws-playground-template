variable "project_name" {
  description = "Prefix for resource names. The makefile sets it to the folder name."
  type        = string
}

variable "region" {
  type    = string
  default = "eu-north-1" # Stockholm
}

variable "budget_email" {
  description = "Where the budget alert is sent. Set TF_VAR_budget_email, never commit it."
  type        = string
}

variable "budget_limit" {
  description = "Monthly limit in USD"
  type        = string
  default     = "5"
}
