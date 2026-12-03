output "instance_id" {
  value = module.compute.instance_id
}

output "ip_publico" {
  value = module.compute.ip_publico
}

output "porta_ssh" {
  value = module.compute.porta_ssh
}

output "db_endereco" {
  value = module.database.endereco
}

output "db_porta" {
  value = module.database.porta
}

output "inventario" {
  value = local_file.inventario.filename
}
