provider "aws" {
  region = var.region
}

module "vpc" {
  source = "./modules/vpc"

  vpc_cidr        = var.vpc_cidr
  public_subnets  = var.public_subnets
  private_subnets = var.private_subnets
}

module "keypair" {
  source = "./modules/keypair"
  key_name = var.key_name
  public_key_path = var.public_key_path
}

module "security_group" {
  source = "./modules/security-group"
  vpc_id = module.vpc.vpc_id
}

module "ec2" {
  source = "./modules/ec2"

  ami              = var.ami
  instance_type    = var.instance_type
  subnet_id        = module.vpc.private_subnet_ids[0]
  key_name         = module.keypair.key_name
  sg_id            = module.security_group.ec2_sg_id
}

module "alb" {
  source = "./modules/alb"

  vpc_id          = module.vpc.vpc_id
  public_subnets  = module.vpc.public_subnet_ids
  target_id       = module.ec2.instance_id
}
