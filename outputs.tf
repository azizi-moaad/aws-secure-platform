output "account_id" {
  description = "AWS account Terraform is connected to"
  value       = data.aws_caller_identity.current.account_id
}

output "region" {
  description = "Region in use"
  value       = var.region
}
