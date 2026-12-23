# Secure AWS Platform

A segmented AWS network built with Terraform. **Work in progress.**

## Built so far

- VPC with public, private and data subnets across two availability zones
- Optional NAT gateway (off by default to save money)
- Security groups: the app tier only accepts traffic from the load balancer group
- One private EC2 instance with IMDSv2 and an SSM role (no SSH)
- Remote Terraform state in S3 with locking

## Planned

- Application Load Balancer
- Database and its security group rules
- Server configuration with Ansible

## Usage

Change the bucket name in `backend.tf` to your own, then:

```bash
terraform init
terraform plan
terraform apply
```

To give the instance outbound access (needed for SSM), add `-var="nat_enabled=true"`.
Run `terraform destroy` when you finish to avoid charges.

## Target architecture

![Architecture diagram](docs/aws_secure_platform_architecture.png)
