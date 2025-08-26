provider "aws" {
  region = var.aws_region
}

module "vpc" {
  source  = "./modules/vpc"
  vpc_name    = var.vpc_name
  vpc_cidr    = var.vpc_cidr
  azs         = var.azs
  public_subnets  = var.public_subnets
  private_subnets = var.private_subnets
}

module "security_group" {
  source  = "./modules/security_group"
  vpc_id  = module.vpc.vpc_id
}

module "alb" {
  source  = "./modules/alb"
  public_subnets   = module.vpc.public_subnets
  security_group_id = module.security_group.security_group_id
}

module "autoscaling_staging" {
  source  = "./modules/autoscaling"
  environment      = "staging"
  private_subnets  = module.vpc.private_subnets
  security_group_id = module.security_group.security_group_id
  target_group_arn = module.alb.target_group_arn
  ami_id           = var.ami_id
  instance_type    = var.instance_type
}

module "autoscaling_production" {
  source  = "./modules/autoscaling"
  environment      = "production"
  private_subnets  = module.vpc.private_subnets
  security_group_id = module.security_group.security_group_id
  target_group_arn = module.alb.target_group_arn
  ami_id           = var.ami_id
  instance_type    = var.instance_type
}

module "s3" {
  source = "./modules/s3"
  s3_bucket_name = var.s3_bucket_name
  environment    = var.environment
}