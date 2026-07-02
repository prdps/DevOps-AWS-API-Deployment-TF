provider "aws" {
  region = "us-east-1"
  access_key = "AKIARGYBUPBF7YYNY4MS"
  secret_key = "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"
}

#########################
# VPC
#########################

resource "aws_vpc" "main" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_hostnames = true

  tags = {
    Name = "java-vpc"
  }
}

#########################
# Internet Gateway
#########################

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "java-igw"
  }
}

#########################
# Public Subnet
#########################

resource "aws_subnet" "public" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "us-east-1a"
  map_public_ip_on_launch = true

  tags = {
    Name = "public-subnet"
  }
}

#########################
# Private Subnets
#########################

resource "aws_subnet" "private1" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = "10.0.2.0/24"
  availability_zone = "us-east-1a"

  tags = {
    Name = "private-subnet-1"
  }
}

resource "aws_subnet" "private2" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = "10.0.3.0/24"
  availability_zone = "us-east-1b"

  tags = {
    Name = "private-subnet-2"
  }
}

#########################
# Route Table
#########################

resource "aws_route_table" "public" {

  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }
}

resource "aws_route_table_association" "public" {

  subnet_id      = aws_subnet.public.id
  route_table_id = aws_route_table.public.id
}

#########################
# Jenkins Security Group
#########################

resource "aws_security_group" "sg_jenkins" {

  name   = "jenkins-sg"
  vpc_id = aws_vpc.main.id

  ingress {
    description = "SSH"

    from_port = 22
    to_port   = 22
    protocol  = "tcp"

    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Jenkins"

    from_port = 8080
    to_port   = 8080
    protocol  = "tcp"

    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {

    from_port   = 0
    to_port     = 0
    protocol    = "-1"

    cidr_blocks = ["0.0.0.0/0"]
  }
}

#########################
# RDS Security Group
#########################

resource "aws_security_group" "sg_rds" {

  name   = "mysql-sg"
  vpc_id = aws_vpc.main.id

  ingress {

    from_port = 3306
    to_port   = 3306
    protocol  = "tcp"

    security_groups = [
      aws_security_group.sg_jenkins.id
    ]
  }

  egress {

    from_port   = 0
    to_port     = 0
    protocol    = "-1"

    cidr_blocks = ["0.0.0.0/0"]
  }
}

#########################
# DB Subnet Group
#########################

resource "aws_db_subnet_group" "db" {

  name = "mysql-db-subnet"

  subnet_ids = [
    aws_subnet.private1.id,
    aws_subnet.private2.id
  ]
}

#########################
# MySQL RDS
#########################

resource "aws_db_instance" "java_mysql_instance" {

  identifier = "mysqlinstance"

  engine         = "mysql"
  engine_version = "8.0"

  instance_class = "db.t3.micro"

  allocated_storage = 20
  storage_type      = "gp2"

  db_name  = "pradeep_ecomm"
  username = "admin"
  password = "Password#123"

  publicly_accessible = false
  multi_az            = false

  db_subnet_group_name = aws_db_subnet_group.db.name

  vpc_security_group_ids = [
    aws_security_group.sg_rds.id
  ]

  skip_final_snapshot = true

  tags = {
    Name = "java-mysql-db"
  }
}

#########################
# Latest Ubuntu AMI
#########################

# data "aws_ami" "ubuntu" {

#   most_recent = true

#   owners = ["099720109477"]

#   filter {
#     name   = "name"
#     values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
#   }
# }

#########################
# Jenkins EC2
#########################

resource "aws_instance" "jenkins" {

  ami           = "ami-091138d0f0d41ff90"
  instance_type = "t3.small"
  key_name = "PradeepKeyPair2026"
  subnet_id = aws_subnet.public.id

  vpc_security_group_ids = [
    aws_security_group.sg_jenkins.id
  ]

  user_data = file("jenkins&k8s.sh")

  tags = {
    Name = "jenkins-server"
  }
}

#########################
# Outputs
#########################

output "jenkins_public_ip" {
  value = aws_instance.jenkins.public_ip
}

output "rds_endpoint" {
  value = aws_db_instance.java_mysql_instance.endpoint
}