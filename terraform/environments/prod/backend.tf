terraform {
  backend "s3" {
    bucket         = "khaled-terraform-state-prod"
    key            = "prod/terraform.tfstate"
    region         = "eu-west-3"
    dynamodb_table = "terraform-state-locks"
    encrypt        = true
  }
}