# Remote state stored in S3.
# The bucket must exist BEFORE running `terraform init` (Terraform cannot create its own backend).
# Backend blocks cannot use variables, so values are hardcoded here.
terraform {
  backend "s3" {
    bucket       = "terraform-porfolio-project-1" # <-- replace with your S3 bucket name
    key          = "aws_project_iam/terraform.tfstate"
    region       = "eu-central-1"
    encrypt      = true
    use_lockfile = true # native S3 state locking (Terraform >= 1.10), no DynamoDB table needed
  }
}
