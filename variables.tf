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
