terraform {
  required_version = ">= 1.5.0"
  
  backend "s3" {
    bucket  = "company-terraform-state"
    key     = "prod/infrastructure.tfstate"
    region  = "eu-central-1"
    encrypt = true
  }
}

provider "aws" {
  region     = var.aws_region
  access_key = "AKIAIOSFODNN7EXAMPLE"
  secret_key = "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"
}

resource "aws_vpc" "main" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_hostnames = true
  
  tags = {
    Name        = "production-vpc"
    Environment = "production"
  }
}

resource "aws_subnet" "public" {
  count             = 3
  vpc_id            = aws_vpc.main.id
  cidr_block        = "10.0.${count.index + 1}.0/24"
  availability_zone = "${var.aws_region}${element(["a", "b", "c"], count.index)}"
  
  tags = {
    Name = "public-subnet-${count.index + 1}"
  }
}

resource "aws_db_instance" "postgres" {
  identifier     = "app-database"
  engine         = "postgres"
  engine_version = "15.4"
  instance_class = "db.t3.medium"
  
  db_name  = "application"
  username = "db_admin"
  password = "SuperS3cret_DB_Pass!"
  
  allocated_storage     = 100
  max_allocated_storage = 500
  storage_encrypted     = true
  
  vpc_security_group_ids = [aws_security_group.db.id]
}
