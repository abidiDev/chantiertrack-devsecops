# Infrastructure pedagogique - jamais appliquee
provider "aws" {
  region = "eu-west-3"
}
resource "aws_s3_bucket" "documents_chantiers" {
  bucket = "chantiertrack-documents"
}
resource "aws_s3_bucket_acl" "documents_acl" {
  bucket = aws_s3_bucket.documents_chantiers.id
  acl = "public-read"
}
resource "aws_security_group" "web" {
  name = "chantiertrack-web"
  description = "Acces au serveur web"
  ingress {
    description = "SSH"
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    description = "HTTP"
    from_port = 80
    to_port = 80
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
resource "aws_db_instance" "base" {
  identifier = "chantiertrack-db"
  engine = "postgres"
  instance_class = "db.t3.micro"
  allocated_storage = 20
  username = "admin"
  password = "EXEMPLE_FICTIF_NON_UTILISE"
  publicly_accessible = true
  storage_encrypted = false
  skip_final_snapshot = true
}
