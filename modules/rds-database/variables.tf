variable "project_name" {
  description = "project name"
  type        = string
}

variable "vpc_id" {
  description = "VPC_ID"
  type        = string
}

variable "private_subnets" {
  description = "private subnet"
  type        = list(string)
}

variable "db_name" {
  description = "Name of DB"
  type        = string
}

variable "db_username" {
  description = "Database username"
  type        = string
}

variable "db_password" {
  description = "Database password"
  type        = string
  sensitive   = true
}

variable "instance_class" {
  description = "Instance class"
  type        = string
  default     = "db.t3.micro"
}

variable "allocated_storage" {
  description = "storage size"
  type        = number
  default     = 20


}

variable "allowed_cidrs" {
  description = "Cidrs allowed to connect to postgresql"
  type        = list(string)
}