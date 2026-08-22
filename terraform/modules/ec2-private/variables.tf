variable "name" {
  description = "Name prefix for the EC2 instance(s)"
  type        = string
}

variable "instance_count" {
  description = "Number of instances to launch"
  type        = number
  default     = 1
}

variable "ami" {
  description = "AMI ID to launch"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "private_subnet_ids" {
  description = "Private subnet IDs to launch instances into (one per instance, cycled if fewer than instance_count)"
  type        = list(string)
}

variable "security_group_ids" {
  description = "Security group IDs to attach to the instance(s)"
  type        = list(string)
}

variable "key_name" {
  description = "EC2 key pair name for SSH access. Leave null to launch without one"
  type        = string
  default     = null
}

variable "iam_instance_profile" {
  description = "IAM instance profile name to attach"
  type        = string
  default     = null
}

variable "root_volume_size" {
  description = "Root EBS volume size in GiB"
  type        = number
  default     = 20
}

variable "root_volume_encrypted" {
  description = "Encrypt the root EBS volume"
  type        = bool
  default     = true
}

variable "tags" {
  description = "Tags to apply to the instance(s)"
  type        = map(string)
  default     = {}
}
