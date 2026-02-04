# tfmodule-alicloud-vpn-routes

Terraform module for managing VPN Gateway route entries in Alibaba Cloud VPC route tables. This module automates the creation of route entries that direct traffic destined for remote subnets through a VPN Gateway.

## Features

- **Automated Route Creation**: Creates multiple route entries for VPN gateway in a single operation
- **Flexible Configuration**: Conditionally create routes based on your requirements
- **Custom Naming**: Configurable route name prefix with automatic CIDR-based suffixes
- **Dependency Management**: Built-in support for resource dependencies to ensure proper creation order
- **Comprehensive Outputs**: Returns route IDs, counts, and destination CIDRs for integration with other modules

## Usage

### Basic Example
```hcl
module "vpn_routes" {
  source = "github.com/xlsmartenterprise/tfmodule-alicloud-vpn-routes"

  vpn_gateway_id = "vpn-bp1q8bgx8o6vxxxxxabcd"
  route_table_id = "vtb-bp15zckdt37pq72xxxxxx"
  remote_subnets = [
    "10.0.0.0/24",
    "10.0.1.0/24",
    "10.0.2.0/24"
  ]
}
```

### Custom Route Names with Dependencies
```hcl
module "vpn_routes" {
  source = "github.com/xlsmartenterprise/tfmodule-alicloud-vpn-routes"

  vpn_gateway_id    = "vpn-bp1q8bgx8o6vxxxxxabcd"
  route_table_id    = "vtb-bp15zckdt37pq72xxxxxx"
  route_name_prefix = "prod-vpn"
  
  remote_subnets = [
    "192.168.0.0/24",
    "192.168.1.0/24"
  ]

  # Ensure routes are created after VPN connection is established
  depends_on_resources = [
    alicloud_vpn_connection.main
  ]
}
```

### Conditional Route Creation
```hcl
module "vpn_routes" {
  source = "github.com/xlsmartenterprise/tfmodule-alicloud-vpn-routes"

  create_routes     = var.environment == "production" ? true : false
  vpn_gateway_id    = alicloud_vpn_gateway.main.id
  route_table_id    = alicloud_route_table.private.id
  route_name_prefix = "${var.environment}-vpn"
  
  remote_subnets = [
    "172.16.0.0/16",
    "172.17.0.0/16"
  ]
}
```

### Multi-Region VPN Routes
```hcl
module "vpn_routes_region_a" {
  source = "github.com/xlsmartenterprise/tfmodule-alicloud-vpn-routes"

  vpn_gateway_id    = alicloud_vpn_gateway.region_a.id
  route_table_id    = alicloud_route_table.region_a.id
  route_name_prefix = "region-a-vpn"
  
  remote_subnets = [
    "10.100.0.0/24",
    "10.100.1.0/24"
  ]

  depends_on_resources = [
    alicloud_vpn_connection.region_a
  ]
}

module "vpn_routes_region_b" {
  source = "github.com/xlsmartenterprise/tfmodule-alicloud-vpn-routes"

  vpn_gateway_id    = alicloud_vpn_gateway.region_b.id
  route_table_id    = alicloud_route_table.region_b.id
  route_name_prefix = "region-b-vpn"
  
  remote_subnets = [
    "10.200.0.0/24",
    "10.200.1.0/24"
  ]

  depends_on_resources = [
    alicloud_vpn_connection.region_b
  ]
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| create_routes | Whether to create route entries for VPN gateway | `bool` | `true` | no |
| vpn_gateway_id | The ID of the VPN gateway to route traffic through | `string` | n/a | yes |
| route_table_id | The ID of the route table where routes will be added | `string` | n/a | yes |
| remote_subnets | List of remote subnet CIDR blocks that need routes to the VPN gateway | `list(string)` | n/a | yes |
| route_name_prefix | Prefix for route entry names. The final name will be '{prefix}-{destination_cidr}'. Defaults to 'vpn-route' if not specified | `string` | `""` | no |
| depends_on_resources | List of resources that routes should depend on (e.g., VPN connection). Use this to ensure routes are created after VPN is established | `list(any)` | `[]` | no |

## Outputs

| Name | Description |
|------|-------------|
| route_entry_ids | Map of destination CIDR to route entry ID |
| route_table_id | The route table ID where routes were created |
| created_route_count | The number of route entries created |
| destination_cidrs | List of destination CIDR blocks for created routes |

## Requirements

| Name | Version |
|------|---------|
| terraform | >= 1.0 |
| alicloud | >= 1.120.0 |

## Notes

- Route names are automatically generated using the format: `{route_name_prefix}-{destination_cidr}` where slashes in CIDR blocks are replaced with hyphens
- The `depends_on_resources` variable is useful when you need to ensure VPN connections are fully established before creating routes
- All routes created by this module use `VpnGateway` as the next hop type
- The module includes input validation to ensure at least one remote subnet is specified

## Changelog

See [CHANGELOG.md](./CHANGELOG.md) for version history and changes.