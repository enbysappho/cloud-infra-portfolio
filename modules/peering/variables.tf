variable "name" {
  type = string
}

variable "vpc_id" {
  description = "Requester VPC"
  type        = string
}

variable "peer_vpc_id" {
  description = "Accepter VPC in the same region (CIDR must not overlap)"
  type        = string
}

variable "vpc_cidr" {
  type = string
}

variable "peer_vpc_cidr" {
  type = string
}
