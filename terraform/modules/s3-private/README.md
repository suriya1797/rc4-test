# S3 private module

Reusable Terraform module for provisioning a private S3 bucket with public access fully blocked, encryption at rest, and access restricted to specific IAM principals and/or VPC endpoints.

- All four public access block settings enabled
- Server-side encryption by default — SSE-KMS if `kms_key_arn` is set, otherwise SSE-S3 (AES256)
- Versioning, configurable via `versioning_enabled`
- Bucket policy always denies insecure (non-TLS) transport, regardless of other settings
- Optional additional restriction to `allowed_principal_arns` and/or requests through `allowed_vpc_endpoint_ids` — when both are set, a request must satisfy both (AND), not either

## Usage

```hcl
module "s3_private" {
  source = "./modules/s3-private"

  bucket_name              = "my-app-private-data"
  kms_key_arn              = aws_kms_key.data.arn
  versioning_enabled       = true
  allowed_principal_arns   = ["arn:aws:iam::123456789012:role/app-role"]
  allowed_vpc_endpoint_ids = ["vpce-0123456789abcdef0"]

  tags = {
    Environment = "prod"
  }
}
```

## Inputs

| Name | Description | Type | Default |
|---|---|---|---|
| `bucket_name` | Name of the S3 bucket | `string` | n/a |
| `kms_key_arn` | KMS key ARN for SSE-KMS encryption; falls back to SSE-S3 if unset | `string` | `null` |
| `versioning_enabled` | Enable versioning on the bucket | `bool` | `true` |
| `allowed_principal_arns` | IAM principal ARNs allowed to access the bucket | `list(string)` | `[]` |
| `allowed_vpc_endpoint_ids` | VPC endpoint IDs allowed to access the bucket | `list(string)` | `[]` |
| `tags` | Tags to apply to the bucket | `map(string)` | `{}` |

## Outputs

| Name | Description |
|---|---|
| `bucket_id` | ID (name) of the S3 bucket |
| `bucket_arn` | ARN of the S3 bucket |
| `bucket_domain_name` | Domain name of the S3 bucket |
