variable "budget_alert_email" {
  description = "Email address that receives budget alerts"
  type        = string
}

variable "budget_thresholds_usd" {
  description = "Monthly spend levels, in USD, that trigger an alert"
  type        = list(number)
  default     = [10, 25, 50]
}

variable "region" {
  description = "AWS region"
  type        = string
  default     = "us-east-2"
}

variable "aws_account_id" {
    description = "This stack should only apply to the rearc-quest project"
    type = string
}
