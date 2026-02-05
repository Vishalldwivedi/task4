region = "ap-south-1"

vpc_cidr = "10.0.0.0/16"

public_subnets = ["10.0.1.0/24", "10.0.2.0/24"]
private_subnets = ["10.0.3.0/24", "10.0.4.0/24"]

ami = "ami-0e1d30f2c40c4c701"   # Ubuntu 22.04 (ap-south-1)
instance_type = "t3.micro"

key_name = "strapi-key"
public_key_path = "~/.ssh/strapi.pub"
