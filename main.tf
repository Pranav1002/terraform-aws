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
}

variable "message" {
  type    = string
  default = "Hello from TerraPilot"
}

# The region comes from AWS_REGION and the credentials from the workspace's role.
provider "aws" {
  allowed_account_ids = [var.account_id]
}

resource "aws_ssm_parameter" "message" {
  name  = "/terrapilot/aws-demo/message"
  type  = "String"
  value = var.message
}
