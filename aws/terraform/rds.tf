module "rds" {
  source  = "terraform-aws-modules/rds/aws"
  version = "6.13.0"

  identifier = "saleor-postgres"

  engine               = "postgres"
  engine_version       = "15"
  family               = "postgres15"
  major_engine_version = "15"

  instance_class    = "db.t4g.micro"
  allocated_storage = 20
  storage_type      = "gp3"
  storage_encrypted = true

  db_name  = "saleor"
  username = "saleor"
  port     = 5432

  manage_master_user_password = true

  create_db_subnet_group = true
  subnet_ids             = module.vpc.database_subnets

  vpc_security_group_ids = [aws_security_group.database.id]

  publicly_accessible = false
  multi_az            = false

  backup_retention_period = 7
  deletion_protection     = true
  skip_final_snapshot     = false

  tags = {
    Project     = "Saleor"
    Environment = "test"
  }
}
