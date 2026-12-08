module "vpc" {
  source             = "../../modules/vpc"
  vpc_cidr           = var.vpc_cidr
  public_subnet_cidr = var.public_subnet_cidr
  az                 = var.az
  project_name       = local.project_name
}

module "ec2" {
  source        = "../../modules/ec2"
  ami_id        = var.ami_id
  instance_type = var.instance_type
  subnet_id     = module.vpc.public_subnet_id
  vpc_id        = module.vpc.vpc_id
  project_name  = local.project_name
}

module "s3" {
  source       = "../../modules/s3"
  bucket_name  = var.s3_bucket_name
  project_name = local.project_name
}