output "vpc_id" {
  value = module.vpc.vpc_id
}

output "public_subnets" {
  value = module.vpc.public_subnets
}

output "private_subnets" {
  value = module.vpc.private_subnets
}

output "database_subnets" {
  value = module.vpc.database_subnets
}

output "eks_cluster_name" {
  value = module.eks.cluster_name
}

output "eks_cluster_endpoint" {
  value = module.eks.cluster_endpoint
}

output "eks_cluster_version" {
  value = module.eks.cluster_version
}

output "saleor_media_role_arn" {
  value = aws_iam_role.saleor_media.arn
}

output "rds_endpoint" {
  value = module.rds.db_instance_endpoint
}

output "rds_database_name" {
  value = module.rds.db_instance_name
}

output "rds_master_user_secret_arn" {
  value = module.rds.db_instance_master_user_secret_arn
}

output "cache_endpoint" {
  value = module.cache.replication_group_primary_endpoint_address
}

output "cache_port" {
  value = module.cache.replication_group_port
}

output "s3_bucket_name" {
  value = module.media.s3_bucket_id
}

output "s3_bucket_arn" {
  value = module.media.s3_bucket_arn
}

output "s3_bucket_region" {
  value = module.media.s3_bucket_region
}
