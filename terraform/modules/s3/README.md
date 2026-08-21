# S3 bucket module

Reusable Terraform module for provisioning an S3 bucket with standard configuration:

- Versioning (toggle via `versioning_enabled`)
- Server-side encryption — SSE-S3 by default, or SSE-KMS when `kms_key_arn` is set
- Public access blocked by default (`block_public_access`)

## Usage

```hcl
module "s3_bucket" {
  source      = "./modules/s3"
  bucket_name = "my-app-bucket"

  tags = {
    Environment = "prod"
  }
}
```

## Inputs

| Name | Description | Type | Default |
|---|---|---|---|
| `bucket_name` | Name of the S3 bucket | `string` | n/a |
| `versioning_enabled` | Enable versioning | `bool` | `true` |
| `kms_key_arn` | KMS key ARN for SSE-KMS encryption | `string` | `null` |
| `block_public_access` | Block all public access | `bool` | `true` |
| `tags` | Tags to apply to the bucket | `map(string)` | `{}` |

## Outputs

| Name | Description |
|---|---|
| `bucket_id` | ID of the S3 bucket |
| `bucket_arn` | ARN of the S3 bucket |
