module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "6.0.1"

  name = "saleor-vpc"
  cidr = "10.0.0.0/16"

  azs = ["ap-southeast-1a", "ap-southeast-1b"]

  public_subnets   = ["10.0.1.0/24", "10.0.2.0/24"]
  private_subnets  = ["10.0.10.0/24", "10.0.11.0/24"]
  database_subnets = ["10.0.20.0/24", "10.0.21.0/24"]

  enable_nat_gateway = true
  single_nat_gateway = true

  create_database_subnet_route_table = true
  create_database_nat_gateway_route  = false

  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Project     = "Saleor"
    Environment = "test"
  }
}