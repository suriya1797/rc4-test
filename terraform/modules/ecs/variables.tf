variable "name" {
  description = "Name prefix for the ECS cluster, task definition, and service"
  type        = string
}

variable "container_image" {
  description = "Container image (repository:tag or digest) for the task's main container"
  type        = string
}

variable "container_port" {
  description = "Port the container listens on"
  type        = number
  default     = 80
}

variable "cpu" {
  description = "Task-level vCPU units (Fargate)"
  type        = number
  default     = 256
}

variable "memory" {
  description = "Task-level memory in MiB (Fargate)"
  type        = number
  default     = 512
}

variable "desired_count" {
  description = "Desired number of running tasks"
  type        = number
  default     = 1
}

variable "environment" {
  description = "Environment variables to pass to the container"
  type        = map(string)
  default     = {}
}

variable "private_subnet_ids" {
  description = "Private subnet IDs to run tasks in"
  type        = list(string)
}

variable "security_group_ids" {
  description = "Security group IDs to attach to the service's tasks"
  type        = list(string)
}

variable "task_role_arn" {
  description = "IAM role ARN the task assumes for AWS API access. Leave null for none"
  type        = string
  default     = null
}

variable "execution_role_arn" {
  description = "IAM role ARN ECS uses to pull images and write logs. If unset, a minimal execution role is created"
  type        = string
  default     = null
}

variable "log_retention_days" {
  description = "CloudWatch log group retention in days, used only when execution_role_arn is unset and a log group is created"
  type        = number
  default     = 30
}

variable "tags" {
  description = "Tags to apply to all resources"
  type        = map(string)
  default     = {}
}
