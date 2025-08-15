# AWS VPC Terraform Module

This Terraform module provisions an AWS Virtual Private Cloud (VPC) with public and private subnets, internet/NAT gateways, and associated route tables.  
It is designed to be reusable and customizable for different networking needs.

## Features

- Creates a VPC with configurable CIDR block
- Supports multiple **public** and **private** subnets across Availability Zones
- Optional Internet Gateway for public subnets
- Optional NAT Gateway for private subnet outbound internet access
- Creates route tables and associations automatically
- Tags all resources consistently

---

## Requirements

- Terraform >= 4.47.0

---

## Usage

```hcl
module "vpc" {
  source = "git::https://github.com/rjones18/AWS-VPC-MODULE.git?ref=v1.0"

  # VPC settings
  vpc_name    = "my-vpc"
  vpc_cidr    = "10.0.0.0/16"

  # Subnets
  public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
  private_subnet_cidrs = ["10.0.11.0/24", "10.0.12.0/24"]
  availability_zones   = ["us-west-2a", "us-west-2b"]

  # Gateways
  enable_nat_gateway     = true
  single_nat_gateway     = true
  enable_internet_gateway = true

  tags = {
    Environment = "dev"
    Project     = "my-project"
  }
}
