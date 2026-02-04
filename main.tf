locals {
  # Compute routes only when conditions are met at configuration time
  should_create_routes = (
    var.create_routes &&
    var.route_table_id != "" &&
    length(var.remote_subnets) > 0
  )

  # Pre-compute route count for use with count meta-argument
  route_count = local.should_create_routes ? length(var.remote_subnets) : 0

  # Generate route names
  route_name_prefix = var.route_name_prefix != "" ? var.route_name_prefix : "vpn-route"
}

# Create route entries for VPN gateway
resource "alicloud_route_entry" "vpn_routes" {
  count = local.route_count

  route_table_id        = var.route_table_id
  destination_cidrblock = var.remote_subnets[count.index]
  nexthop_type          = "VpnGateway"
  nexthop_id            = var.vpn_gateway_id
  name                  = "${local.route_name_prefix}-${replace(var.remote_subnets[count.index], "/", "-")}"
}
