# Secure AWS Platform

A segmented AWS network built with Terraform.

## Features

- VPC with public, private and data subnets across two availability zones
- Application Load Balancer in front of an Auto Scaling group (2 to 4 private instances)
- Encrypted MySQL database in the data subnets, password managed by Secrets Manager
- Security groups chained: internet, load balancer, app, database
- IMDSv2 and SSM access instead of SSH
- VPC flow logs and CloudWatch alarms sent through SNS
- GitHub Actions: checks on every push, manual plan/apply/destroy using OIDC
- Remote Terraform state in S3 with locking

## Limitations

- HTTP only (HTTPS needs a domain and certificate)
- The sample web page does not query the database yet
- Single NAT gateway and single-AZ database, to limit cost

## Planned

- Server configuration with Ansible
- HTTPS, CloudTrail and GuardDuty (shown in the target diagram)

## Usage

Change the bucket name in `backend.tf` to your own, then:

```bash
terraform init
terraform plan
terraform apply
```

To give the instance outbound access (needed for SSM), add `-var="nat_enabled=true"`.
Run `terraform destroy` when you finish to avoid charges.

## Pipeline

`bootstrap/` creates the OIDC role once. Deployments run from **Actions > Terraform > Run workflow**.
The role has broad permissions (PowerUserAccess), which suits a lab but not production.

## Deployment proof

Deployed, verified, then destroyed to avoid costs.

### Load balancer reaching the first server
![Load balancer reaching the first server](docs/screenshots/01-web-server-a.png)

### Load balancer reaching the second server
![Load balancer reaching the second server](docs/screenshots/02-web-server-b.png)

### Deployment through GitHub Actions
![Deployment through GitHub Actions](docs/screenshots/03-pipeline-apply.png)

### Both targets healthy
![Both targets healthy](docs/screenshots/04-target-group.png)

### Instances in two availability zones
![Instances in two availability zones](docs/screenshots/05-auto-scaling.png)

### Database encrypted and private
![Database encrypted and private](docs/screenshots/06-database-private.png)

### CloudWatch alarms
![CloudWatch alarms](docs/screenshots/07-alarms.png)

### VPC flow log streams
![VPC flow log streams](docs/screenshots/08-flow-logs.png)

### Teardown through GitHub Actions
![Teardown through GitHub Actions](docs/screenshots/09-pipeline-destroy.png)

## Target architecture

![Architecture diagram](docs/aws_secure_platform_architecture.png)
