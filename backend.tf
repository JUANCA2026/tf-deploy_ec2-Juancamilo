terraform {
  backend "s3" {
    region  = "us-east-1"
    bucket  = "terraform-state-juancamilo"
    key     = "lab-terraform/terraform.tfstate"
    encrypt = true
  }
}