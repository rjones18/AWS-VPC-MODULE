module "vpc" {
  source = "../"

  vpc_cidr = "10.0.0.0/16"

  public_subnet_cidrs = {
    "us-west-2a" = "10.0.1.0/24"
    "us-west-2b" = "10.0.2.0/24"
  }

  private_subnet_cidrs = {
    "us-west-2a" = "10.0.101.0/24"
    "us-west-2b" = "10.0.102.0/24"
  }

  enable_nat_gateway = true

  tags = {
    Project = "platform"
    Env     = "dev"
    Owner   = "reggie"
  }
}


