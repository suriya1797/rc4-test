# EC2 private module

Reusable Terraform module for launching EC2 instances into private subnets only — no public IP assignment, no internet gateway or public route required. Pair with `terraform/modules/vpc` or `terraform/modules/vpc-private` for the network layer.

- `associate_public_ip_address` is always `false`
- Instances are spread across the subnets in `private_subnet_ids` (cycled by index if `instance_count` exceeds the subnet list length)
- Configurable instance type, AMI, key pair, IAM instance profile, and root volume size/encryption

## Usage

```hcl
module "ec2_private" {
  source = "./modules/ec2-private"

  name                = "my-app"
  ami                 = "ami-0123456789abcdef0"
  instance_type       = "t3.micro"
  instance_count      = 2
  private_subnet_ids  = module.vpc.private_subnet_ids
  security_group_ids  = [aws_security_group.app.id]
  iam_instance_profile = aws_iam_instance_profile.app.name

  tags = {
    Environment = "prod"
  }
}
```

## Inputs

| Name | Description | Type | Default |
|---|---|---|---|
| `name` | Name prefix for the EC2 instance(s) | `string` | n/a |
| `instance_count` | Number of instances to launch | `number` | `1` |
| `ami` | AMI ID to launch | `string` | n/a |
| `instance_type` | EC2 instance type | `string` | `t3.micro` |
| `private_subnet_ids` | Private subnet IDs to launch instances into | `list(string)` | n/a |
| `security_group_ids` | Security group IDs to attach | `list(string)` | n/a |
| `key_name` | EC2 key pair name for SSH access | `string` | `null` |
| `iam_instance_profile` | IAM instance profile name to attach | `string` | `null` |
| `root_volume_size` | Root EBS volume size in GiB | `number` | `20` |
| `root_volume_encrypted` | Encrypt the root EBS volume | `bool` | `true` |
| `tags` | Tags to apply to the instance(s) | `map(string)` | `{}` |

## Outputs

| Name | Description |
|---|---|
| `instance_ids` | IDs of the launched instances |
| `private_ip_addresses` | Private IP addresses of the launched instances |
