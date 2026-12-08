terraform {
  backend "s3" {
    bucket       = "terraform-state-bucket-2032-8368462977-2040"
    key          = "dev/terraform.tfstate"
    region       = "ap-south-1"
    use_lockfile = true
    encrypt      = true
  }
}