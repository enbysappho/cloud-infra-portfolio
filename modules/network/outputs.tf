output "vpc_id" {
  value = huaweicloud_vpc.this.id
}

output "subnet_id" {
  value = huaweicloud_vpc_subnet.this.id
}

output "secgroup_id" {
  value = huaweicloud_networking_secgroup.web.id
}
