terraform {
  backend "s3" {
    bucket       = "brandon5182-terraform-state-production"
    key          = "production/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}