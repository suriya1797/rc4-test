# VPC private module

Reusable Terraform module for provisioning a fully private VPC — no internet gateway, no public subnets, and no NAT gateway egress. Intended for isolated workloads that must not have any inbound or outbound internet path.

- Private-only subnets across the AZs listed in `azs`
- A single route table with no default route (no internet egress)
- Optional gateway VPC endpoints for S3 and DynamoDB so private subnets can reach those services without leaving AWS's network

## Usage

```hcl
module "vpc_private" {
  source = "./modules/vpc-private"

  name                  = "my-app-private"
  cidr_block            = "10.1.0.0/16"
  azs                   = ["us-east-1a", "us-east-1b"]
  private_subnet_cidrs  = ["10.1.10.0/24", "10.1.11.0/24"]
  enable_vpc_endpoints  = true

  tags = {
    Environment = "prod"
  }
}
```

## Inputs

| Name | Description | Type | Default |
|---|---|---|---|
| `name` | Name prefix for VPC resources | `string` | n/a |
| `cidr_block` | CIDR block for the VPC | `string` | `10.0.0.0/16` |
| `azs` | Availability zones to spread subnets across | `list(string)` | n/a |
| `private_subnet_cidrs` | CIDR blocks for private subnets | `list(string)` | n/a |
| `enable_vpc_endpoints` | Provision gateway VPC endpoints for S3 and DynamoDB | `bool` | `false` |
| `tags` | Tags to apply to all resources | `map(string)` | `{}` |

## Outputs

| Name | Description |
|---|---|
| `vpc_id` | ID of the VPC |
| `private_subnet_ids` | IDs of the private subnets |
| `private_route_table_id` | ID of the private route table |
