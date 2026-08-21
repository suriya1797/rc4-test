# VPC module

Reusable Terraform module for provisioning a VPC with public and private subnets across multiple availability zones.

- One public + one private subnet per AZ listed in `azs`
- Internet gateway with a public route table routing `0.0.0.0/0`
- NAT gateway(s) for private subnet egress — either one per AZ or a single shared gateway (`single_nat_gateway`)

## Usage

```hcl
module "vpc" {
  source = "./modules/vpc"

  name                 = "my-app"
  cidr_block           = "10.0.0.0/16"
  azs                  = ["us-east-1a", "us-east-1b"]
  public_subnet_cidrs  = ["10.0.0.0/24", "10.0.1.0/24"]
  private_subnet_cidrs = ["10.0.10.0/24", "10.0.11.0/24"]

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
| `public_subnet_cidrs` | CIDR blocks for public subnets | `list(string)` | n/a |
| `private_subnet_cidrs` | CIDR blocks for private subnets | `list(string)` | n/a |
| `enable_nat_gateway` | Provision NAT gateway(s) for private subnet egress | `bool` | `true` |
| `single_nat_gateway` | Use a single shared NAT gateway instead of one per AZ | `bool` | `false` |
| `tags` | Tags to apply to all resources | `map(string)` | `{}` |

## Outputs

| Name | Description |
|---|---|
| `vpc_id` | ID of the VPC |
| `public_subnet_ids` | IDs of the public subnets |
| `private_subnet_ids` | IDs of the private subnets |
| `nat_gateway_ids` | IDs of the NAT gateways |
| `internet_gateway_id` | ID of the internet gateway |
