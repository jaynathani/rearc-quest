variable "region" {
  description = "AWS region"
  type        = string
  default     = "us-east-2"
}

variable "aws_account_id" {
  description = "The AWS account resources can be deployed in"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "ecr_repository_name" {
  description = "ECR repository created by the bootstrap stack"
  type        = string
  default     = "quest"
}

variable "image_tag" {
  description = "Version of the docker image that has been tagged/released for run"
  type        = string
  default     = "1.0.1"
}

variable "secret_word" {
  description = "Word found on the index page which will be empty on first deploy"
  type        = string
  default     = ""
}

variable "certificate_arn" {
  description = "ACM certificate for HTTPS, created by running the script create-self-signed-certificate.sh"
  type        = string
}
