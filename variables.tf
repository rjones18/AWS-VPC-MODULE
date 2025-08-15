variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
}

# 👇 maps keyed by AZ
variable "public_subnet_cidrs" {
  description = "Map of AZ => CIDR for public subnets"
  type        = map(string)
}

variable "private_subnet_cidrs" {
  description = "Map of AZ => CIDR for private subnets"
  type        = map(string)
}

variable "enable_nat_gateway" {
  description = "Create a single NAT gateway in the first public subnet"
  type        = bool
  default     = true
}

variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
  default     = {}
}
