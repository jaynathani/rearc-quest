variable "project_id" {
  description = "GCP project for all resources"
  type        = string
}

variable "region" {
  description = "GCP region"
  type        = string
  default     = "us-east1"
}
