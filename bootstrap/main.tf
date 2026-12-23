# Run once from your computer. Creates the role GitHub Actions uses (no stored AWS keys).
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "eu-west-3"
}

data "aws_caller_identity" "current" {}

resource "aws_iam_openid_connect_provider" "github" {
  url            = "https://token.actions.githubusercontent.com"
  client_id_list = ["sts.amazonaws.com"]
}

resource "aws_iam_role" "deploy" {
  name = "github-deploy-platform"
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect    = "Allow"
      Action    = "sts:AssumeRoleWithWebIdentity"
      Principal = { Federated = aws_iam_openid_connect_provider.github.arn }
      Condition = {
        StringEquals = {
          "token.actions.githubusercontent.com:aud" = "sts.amazonaws.com"
          "token.actions.githubusercontent.com:sub" = var.github_subject
        }
      }
    }]
  })
}

variable "github_subject" {
  type    = string
  default = "repo:azizi-moaad/aws-secure-platform:environment:production"
}

resource "aws_iam_role_policy_attachment" "power_user" {
  role       = aws_iam_role.deploy.name
  policy_arn = "arn:aws:iam::aws:policy/PowerUserAccess"
}

# PowerUserAccess has no IAM rights, so allow only this project's roles
resource "aws_iam_role_policy" "project_iam" {
  name = "project-iam"
  role = aws_iam_role.deploy.id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Action = "iam:*"
      Resource = [
        "arn:aws:iam::${data.aws_caller_identity.current.account_id}:role/aws-secure-platform-*",
        "arn:aws:iam::${data.aws_caller_identity.current.account_id}:instance-profile/aws-secure-platform-*",
      ]
    }]
  })
}

output "role_arn" {
  value = aws_iam_role.deploy.arn
}
