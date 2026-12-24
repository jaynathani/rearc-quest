variable "region" {
  description = "AWS region"
  type = string
  default = "us-east-2"
}

variable "aws_account_id" {
  description = "The AWS account resources can be deployed in"
  type = string
}
