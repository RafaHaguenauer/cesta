output "instance_id" {
  value = aws_instance.app.id
}

output "ip_publico" {
  value = aws_instance.app.public_ip
}

output "chave_privada" {
  value     = tls_private_key.ssh.private_key_openssh
  sensitive = true
}

output "porta_ssh" {
  value = data.external.porta_ssh.result.porta
}
