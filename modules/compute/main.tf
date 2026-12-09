data "huaweicloud_availability_zones" "this" {}

data "huaweicloud_images_image" "this" {
  name        = var.image_name
  visibility  = "public"
  most_recent = true
}

resource "huaweicloud_compute_instance" "this" {
  name               = var.name
  image_id           = data.huaweicloud_images_image.this.id
  flavor_id          = var.flavor_id
  availability_zone  = data.huaweicloud_availability_zones.this.names[0]
  security_group_ids = [var.secgroup_id]
  key_pair           = var.key_pair_name
  system_disk_type   = "SAS"
  system_disk_size   = var.system_disk_size

  network {
    uuid = var.subnet_id
  }
}
