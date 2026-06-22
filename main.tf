module "network" {
  source = "./modules/network"

  project_name = "demo"

  vpc_cidr = "10.0.0.0/16"

  public_subnets = [
    "10.0.1.0/24",
    "10.0.2.0/24"
  ]

  private_subnets = [
    "10.0.11.0/24",
    "10.0.12.0/24"
  ]




  azs = [
    "eu-central-1a",
    "eu-central-1b"
  ]
}

module "eks" {
  source = "./modules/eks"

  project_name = "demo"
  cluster_name = "demo-eks"

  vpc_id             = module.network.vpc_id
  private_subnet_ids = module.network.private_subnet_ids
  public_subnet_ids  = module.network.public_subnet_ids

  instance_types = [
    "t3.medium"
  ]

  desired_size = 2
  min_size     = 2
  max_size     = 4
}

module "rds_database" {
  source = "./modules/rds-database"

  project_name = "demo"

  vpc_id          = module.network.vpc_id
  private_subnets = module.network.private_subnet_ids

  db_name     = "appdb"
  db_username = "postgres"
  db_password = var.db_password

  allowed_cidrs = [
    module.network.vpc_cidr
  ]
}