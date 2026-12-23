variable "region" {
  description = "AWS region where everything is deployed"
  type        = string
  default     = "eu-west-3"
}

variable "project_name" {
  description = "Short name used to label resources"
  type        = string
  default     = "aws-secure-platform"
}

variable "nat_enabled" {
  description = "Create the NAT gateway (costs money, enable only during sessions)"
  type        = bool
  default     = false
}

variable "alert_email" {
  description = "Email address for CloudWatch alarms (empty = no email)"
  type        = string
  default     = ""
}
