variable "name" {
  description = "Server name"
  type        = string
}

variable "subnet_id" {
  type = string
}

variable "secgroup_id" {
  type = string
}

variable "key_pair_name" {
  description = "Name of an existing key pair (create it in the console; never commit the private key)"
  type        = string
}

variable "flavor_id" {
  type    = string
  default = "s6.small.1"
}

variable "image_name" {
  type    = string
  default = "Ubuntu 22.04 server 64bit"
}

variable "system_disk_size" {
  type    = number
  default = 40
}
