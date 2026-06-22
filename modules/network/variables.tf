variable "project_name" {
  description = "project_name"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type        = string
}

variable "public_subnets" {
  description = "Cidr range for public_subnet"
  type        = list(string)
}

variable "private_subnets" {
  description = "Cidr range for private subnet"
  type        = list(string)
}

variable "azs" {
  description = "Availability zones"
  type        = list(string)
}