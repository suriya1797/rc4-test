variable "bucket_name" {
  description = "Name of the S3 bucket"
  type        = string
}

variable "kms_key_arn" {
  description = "KMS key ARN for SSE-KMS encryption. If unset, SSE-S3 (AES256) is used instead"
  type        = string
  default     = null
}

variable "versioning_enabled" {
  description = "Enable versioning on the bucket"
  type        = bool
  default     = true
}

variable "allowed_principal_arns" {
  description = "IAM principal ARNs allowed to access the bucket"
  type        = list(string)
  default     = []
}

variable "allowed_vpc_endpoint_ids" {
  description = "VPC endpoint IDs allowed to access the bucket via aws:sourceVpce condition"
  type        = list(string)
  default     = []
}

variable "tags" {
  description = "Tags to apply to the bucket"
  type        = map(string)
  default     = {}
}
