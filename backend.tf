terraform {
  backend "s3" {
    bucket       = "muad-tfstate-13290"
    key          = "platform/terraform.tfstate"
    region       = "eu-west-3"
    encrypt      = true
    use_lockfile = true
  }
}
