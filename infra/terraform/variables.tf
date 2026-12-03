variable "regiao" {
  type    = string
  default = "us-east-1"
}

variable "endpoint_floci" {
  type    = string
  default = "http://localhost:4566"
}

variable "projeto" {
  type    = string
  default = "cesta"
}

variable "db_senha" {
  type      = string
  sensitive = true
}

variable "host_acesso" {
  type    = string
  default = "host.docker.internal"
}
