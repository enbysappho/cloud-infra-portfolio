variable "name" {
  type = string
}

variable "subnet_id" {
  description = "IPv4 subnet ID the load balancer's private address is taken from"
  type        = string
}

variable "listener_port" {
  type    = number
  default = 8881
}

variable "backend_port" {
  type    = number
  default = 8889
}

variable "backend_addresses" {
  description = "Private IPs of the backend servers"
  type        = list(string)
}
