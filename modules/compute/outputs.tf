output "private_ip" {
  value = huaweicloud_compute_instance.this.access_ip_v4
}

output "instance_id" {
  value = huaweicloud_compute_instance.this.id
}
