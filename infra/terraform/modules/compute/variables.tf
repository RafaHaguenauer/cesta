variable "projeto" {
  type = string
}

variable "subnet_id" {
  type = string
}

variable "security_group_id" {
  type = string
}

variable "ami" {
  type    = string
  default = "ami-ubuntu2404-amd64"
}

variable "tipo_instancia" {
  type    = string
  default = "t3.small"
}
