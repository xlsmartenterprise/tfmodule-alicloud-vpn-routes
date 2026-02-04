variable "create_routes" {
  description = "Whether to create route entries for VPN gateway."
  type        = bool
  default     = true
}

variable "vpn_gateway_id" {
  description = "The ID of the VPN gateway to route traffic through."
  type        = string
}

variable "route_table_id" {
  description = "The ID of the route table where routes will be added."
  type        = string
}

variable "remote_subnets" {
  description = "List of remote subnet CIDR blocks that need routes to the VPN gateway."
  type        = list(string)
  validation {
    condition     = length(var.remote_subnets) > 0
    error_message = "At least one remote subnet CIDR block must be specified."
  }
}

variable "route_name_prefix" {
  description = "Prefix for route entry names. The final name will be '{prefix}-{destination_cidr}'. Defaults to 'vpn-route' if not specified."
  type        = string
  default     = ""
}
