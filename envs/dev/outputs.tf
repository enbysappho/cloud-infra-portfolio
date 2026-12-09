output "web_private_ips" {
  value = [module.web1.private_ip, module.web2.private_ip]
}

output "peer_vm_private_ip" {
  description = "Ping this from dev-web-1 to test the peering"
  value       = module.peer_vm.private_ip
}

output "elb_vip" {
  value = module.elb.vip_address
}
