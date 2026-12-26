variable "project_id" {
  description = "GCP project for all resources"
  type        = string
}

variable "billing_account_id" {
  description = "Billing account that the budget watches"
  type        = string
}

variable "region" {
  description = "GCP region"
  type        = string
  default     = "us-east1"
}
