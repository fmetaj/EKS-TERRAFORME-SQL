output "postgres_endpoint" {
  value = module.rds_database.db_endpoint
}

output "postgres_address" {
  value = module.rds_database.db_address
}

output "vpc_id" {
  value = module.network.vpc_id
}