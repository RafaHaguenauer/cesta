module "network" {
  source  = "./modules/network"
  projeto = var.projeto
  regiao  = var.regiao
}

module "compute" {
  source            = "./modules/compute"
  projeto           = var.projeto
  subnet_id         = module.network.subnet_id
  security_group_id = module.network.security_group_id
}

module "database" {
  source            = "./modules/database"
  projeto           = var.projeto
  senha             = var.db_senha
  subnet_ids        = module.network.subnets_privadas
  security_group_id = module.network.security_group_id
}

resource "local_sensitive_file" "chave_ssh" {
  content         = module.compute.chave_privada
  filename        = "${path.module}/../ansible/.ssh/id_cesta"
  file_permission = "0600"
}

resource "local_file" "inventario" {
  filename = "${path.module}/../ansible/inventory/hosts.ini"
  content = templatefile("${path.module}/templates/hosts.ini.tftpl", {
    host        = var.host_acesso
    porta_ssh   = module.compute.porta_ssh
    instance_id = module.compute.instance_id
    db_host     = var.host_acesso
    db_porta    = module.database.porta
    db_nome     = module.database.nome
    db_usuario  = module.database.usuario
  })
}
