variable "cache_auth_token" {
  type      = string
  sensitive = true
}

module "cache" {
  source  = "terraform-aws-modules/elasticache/aws"
  version = "1.11.0"

  replication_group_id = "saleor-cache"
  description          = "Saleor Valkey cache"

  engine         = "valkey"
  engine_version = "8.1"
  node_type      = "cache.t4g.micro"
  port           = 6379

  num_cache_clusters         = 1
  automatic_failover_enabled = false
  multi_az_enabled           = false

  at_rest_encryption_enabled = true
  transit_encryption_enabled = true
  auth_token                 = var.cache_auth_token
  auth_token_update_strategy = "SET"

  create_subnet_group = true
  subnet_ids          = module.vpc.database_subnets

  create_security_group = false
  security_group_ids    = [aws_security_group.cache.id]

  tags = {
    Project     = "Saleor"
    Environment = "test"
  }
}
