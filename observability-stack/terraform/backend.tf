terraform {
  backend "s3" {
    bucket         = "my-aws-terraform-states"
    key            = "observability-stack/terraform.tfstate"
    region         = "ap-south-1"
    encrypt        = true
  }
}

