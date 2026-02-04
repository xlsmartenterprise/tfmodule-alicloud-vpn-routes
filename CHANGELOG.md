# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2026-02-04

### Added
- Initial release of VPN Routes module
- Support for creating multiple VPN gateway route entries in Alibaba Cloud VPC route tables
- Configurable route name prefix with automatic CIDR-based naming
- Conditional route creation via `create_routes` variable
- Dependency management through `depends_on_resources` variable
- Input validation for remote subnets (minimum one CIDR block required)
- Comprehensive outputs including:
  - Route entry IDs mapped to destination CIDRs
  - Created route count
  - List of destination CIDR blocks
  - Route table ID passthrough
- Local variable optimization for route count computation
- Automatic CIDR formatting in route names (replaces "/" with "-")