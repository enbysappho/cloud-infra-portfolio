resource "huaweicloud_lb_loadbalancer" "this" {
  name          = var.name
  vip_subnet_id = var.subnet_id
}

resource "huaweicloud_lb_listener" "http" {
  name            = "${var.name}-listener"
  protocol        = "HTTP"
  protocol_port   = var.listener_port
  loadbalancer_id = huaweicloud_lb_loadbalancer.this.id
}

resource "huaweicloud_lb_pool" "backend" {
  name        = "${var.name}-pool"
  protocol    = "HTTP"
  lb_method   = "ROUND_ROBIN"
  listener_id = huaweicloud_lb_listener.http.id
}

resource "huaweicloud_lb_monitor" "http" {
  pool_id     = huaweicloud_lb_pool.backend.id
  type        = "HTTP"
  url_path    = "/"
  delay       = 5
  timeout     = 3
  max_retries = 3
}

resource "huaweicloud_lb_member" "this" {
  count         = length(var.backend_addresses)
  pool_id       = huaweicloud_lb_pool.backend.id
  subnet_id     = var.subnet_id
  address       = var.backend_addresses[count.index]
  protocol_port = var.backend_port
}
