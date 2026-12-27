# One standard SSM parameter: real AWS, no charge. Edit its value in the AWS
# console, then use "Check drift" to see TerraPilot notice.
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

variable "account_id" {
  description = "The only account this may run in."
  type        = string
  default     = "497287665565"
}

variable "region" {
  description = "AWS region for all resources"
  type        = string
  default     = "us-west-2"
}

variable "message" {
  type    = string
  default = "Hello from a pull request"
}

# Credentials come from TerraPilot's AWS role.
provider "aws" {
  region              = var.region
  allowed_account_ids = [var.account_id]
}

resource "aws_ssm_parameter" "message" {
  name  = "/terrapilot/aws-demo/message"
  type  = "String"
  value = var.message
}
