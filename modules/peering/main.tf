resource "huaweicloud_vpc_peering_connection" "this" {
  name        = var.name
  vpc_id      = var.vpc_id
  peer_vpc_id = var.peer_vpc_id
}

# A peering connection is not enough: each side needs a route to the other CIDR.
resource "huaweicloud_vpc_route" "to_peer" {
  vpc_id      = var.vpc_id
  destination = var.peer_vpc_cidr
  type        = "peering"
  nexthop     = huaweicloud_vpc_peering_connection.this.id
}

resource "huaweicloud_vpc_route" "from_peer" {
  vpc_id      = var.peer_vpc_id
  destination = var.vpc_cidr
  type        = "peering"
  nexthop     = huaweicloud_vpc_peering_connection.this.id
}
