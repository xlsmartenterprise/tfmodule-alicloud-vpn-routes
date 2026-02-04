output "route_entry_ids" {
  description = "Map of destination CIDR to route entry ID."
  value = {
    for idx, route in alicloud_route_entry.vpn_routes :
    var.remote_subnets[idx] => route.id
  }
}

output "route_table_id" {
  description = "The route table ID where routes were created."
  value       = var.route_table_id
}

output "created_route_count" {
  description = "The number of route entries created."
  value       = length(alicloud_route_entry.vpn_routes)
}

output "destination_cidrs" {
  description = "List of destination CIDR blocks for created routes."
  value       = [for route in alicloud_route_entry.vpn_routes : route.destination_cidrblock]
}
