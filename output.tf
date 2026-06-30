output "postgres_endpoint" {
  value = module.rds_database.db_endpoint
}

output "postgres_address" {
  value = module.rds_database.db_address
}

output "vpc_id" {
  value = module.network.vpc_id
}

output "network_vpc_id" {
  value = module.network.vpc_id
}

output "network_public_subnets" {
  value = module.network.public_subnet_ids
}

output "network_private_subnets" {
  value = module.network.private_subnet_ids
}

output "network_eip_nat" {
  value = module.network.eip_nat
}

