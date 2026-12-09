locals {
  vpc_a_cidr = "192.168.0.0/16"
  vpc_b_cidr = "10.0.0.0/16" # must not overlap with vpc_a (peering) or a VPN peer
}

module "network_a" {
  source           = "../../modules/network"
  name_prefix      = "dev-a"
  vpc_cidr         = local.vpc_a_cidr
  subnet_cidr      = "192.168.0.0/24"
  gateway_ip       = "192.168.0.1"
  allowed_ssh_cidr = var.allowed_ssh_cidr
}

module "network_b" {
  source           = "../../modules/network"
  name_prefix      = "dev-b"
  vpc_cidr         = local.vpc_b_cidr
  subnet_cidr      = "10.0.0.0/24"
  gateway_ip       = "10.0.0.1"
  allowed_ssh_cidr = var.allowed_ssh_cidr
}

module "web1" {
  source        = "../../modules/compute"
  name          = "dev-web-1"
  subnet_id     = module.network_a.subnet_id
  secgroup_id   = module.network_a.secgroup_id
  key_pair_name = var.key_pair_name
}

module "web2" {
  source        = "../../modules/compute"
  name          = "dev-web-2"
  subnet_id     = module.network_a.subnet_id
  secgroup_id   = module.network_a.secgroup_id
  key_pair_name = var.key_pair_name
}

module "peer_vm" {
  source        = "../../modules/compute"
  name          = "dev-peer-1"
  subnet_id     = module.network_b.subnet_id
  secgroup_id   = module.network_b.secgroup_id
  key_pair_name = var.key_pair_name
}

module "peering" {
  source        = "../../modules/peering"
  name          = "dev-a-to-b"
  vpc_id        = module.network_a.vpc_id
  peer_vpc_id   = module.network_b.vpc_id
  vpc_cidr      = local.vpc_a_cidr
  peer_vpc_cidr = local.vpc_b_cidr
}

module "elb" {
  source            = "../../modules/elb"
  name              = "dev-elb"
  subnet_id         = module.network_a.subnet_id
  backend_addresses = [module.web1.private_ip, module.web2.private_ip]
}

# Optional bastion-style public access for one server (costs money while it exists)
module "web1_eip" {
  count       = var.enable_eip ? 1 : 0
  source      = "../../modules/eip"
  instance_id = module.web1.instance_id
}
