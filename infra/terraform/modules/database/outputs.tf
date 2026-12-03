output "endereco" {
  value = aws_db_instance.this.address
}

output "porta" {
  value = aws_db_instance.this.port
}

output "nome" {
  value = aws_db_instance.this.db_name
}

output "usuario" {
  value = aws_db_instance.this.username
}
