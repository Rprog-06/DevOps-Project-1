
provider "aws" {
  region = "ap-southeast-2"

  default_tags {
    tags = {
      Project     = "terraform-aws-node-project"
      Environment = "development"
      ManagedBy   = "Terraform"
    }
  }
}

