resource "aws_db_subnet_group" "this" {
  name       = "${var.projeto}-db"
  subnet_ids = var.subnet_ids
}

resource "aws_db_instance" "this" {
  identifier              = "${var.projeto}-db"
  engine                  = "postgres"
  engine_version          = "16"
  instance_class          = "db.t3.micro"
  allocated_storage       = 20
  db_name                 = var.projeto
  username                = var.projeto
  password                = var.senha
  db_subnet_group_name    = aws_db_subnet_group.this.name
  vpc_security_group_ids  = [var.security_group_id]
  storage_encrypted       = true
  backup_retention_period = 7
  skip_final_snapshot     = true
  publicly_accessible     = false
}
