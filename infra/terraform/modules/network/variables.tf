variable "projeto" {
  type = string
}

variable "regiao" {
  type = string
}

variable "cidr_admin" {
  type    = string
  default = "127.0.0.1/32"
}
