variable "name_prefix" {
  description = "Prefix for resource names"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR of the VPC (must not overlap with any VPC you want to peer or connect by VPN)"
  type        = string
  default     = "192.168.0.0/16"
}

variable "subnet_cidr" {
  description = "CIDR of the subnet"
  type        = string
  default     = "192.168.0.0/24"
}

variable "gateway_ip" {
  description = "Gateway IP of the subnet"
  type        = string
  default     = "192.168.0.1"
}

variable "allowed_ssh_cidr" {
  description = "CIDR allowed to reach SSH (restrict this to your own IP)"
  type        = string
  default     = "0.0.0.0/0"
}

variable "web_port" {
  description = "TCP port opened for the web test"
  type        = number
  default     = 8889
}
