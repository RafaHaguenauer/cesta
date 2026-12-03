resource "tls_private_key" "ssh" {
  algorithm = "ED25519"
}

resource "aws_key_pair" "this" {
  key_name   = "${var.projeto}-chave"
  public_key = tls_private_key.ssh.public_key_openssh
}

resource "aws_instance" "app" {
  ami                         = var.ami
  instance_type               = var.tipo_instancia
  subnet_id                   = var.subnet_id
  vpc_security_group_ids      = [var.security_group_id]
  key_name                    = aws_key_pair.this.key_name
  associate_public_ip_address = false
  user_data                   = file("${path.module}/user_data.sh")
  user_data_replace_on_change = true

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }

  tags = {
    Name = "${var.projeto}-app"
  }
}

data "external" "porta_ssh" {
  program = ["docker", "inspect", "--format", "{\"porta\": \"{{(index (index .NetworkSettings.Ports \"22/tcp\") 0).HostPort}}\"}", "floci-aws-ec2-${aws_instance.app.id}"]
}
