variable "key_pair_name" {
  description = "Existing key pair name"
  type        = string
}

variable "allowed_ssh_cidr" {
  description = "Your own public IP as CIDR, e.g. 203.0.113.10/32"
  type        = string
}

variable "enable_eip" {
  description = "Bind an elastic IP to dev-web-1"
  type        = bool
  default     = false
}
