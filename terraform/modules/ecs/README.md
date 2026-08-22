# ECS module

Reusable Terraform module for provisioning an ECS cluster and a Fargate service, deployed into private subnets only. Pair with `terraform/modules/vpc` or `terraform/modules/vpc-private` for the network layer.

- ECS cluster, task definition (Fargate, `awsvpc` network mode), and service
- Tasks run in `private_subnet_ids` with `assign_public_ip = false`
- Configurable container image, CPU/memory, desired count, and environment variables
- Optional `task_role_arn` for AWS API access from within the container; if `execution_role_arn` is left unset, a minimal execution role (image pull + CloudWatch Logs) is created automatically
- A CloudWatch log group (`/ecs/<name>`) is always created for the task's `awslogs` driver

## Usage

```hcl
module "ecs" {
  source = "./modules/ecs"

  name                = "my-app"
  container_image     = "123456789012.dkr.ecr.us-east-1.amazonaws.com/my-app:latest"
  container_port      = 8080
  cpu                 = 512
  memory              = 1024
  desired_count       = 2
  private_subnet_ids  = module.vpc.private_subnet_ids
  security_group_ids  = [aws_security_group.app.id]
  task_role_arn       = aws_iam_role.app_task.arn

  environment = {
    APP_ENV = "production"
  }

  tags = {
    Environment = "prod"
  }
}
```

## Inputs

| Name | Description | Type | Default |
|---|---|---|---|
| `name` | Name prefix for the cluster, task definition, and service | `string` | n/a |
| `container_image` | Container image for the task's main container | `string` | n/a |
| `container_port` | Port the container listens on | `number` | `80` |
| `cpu` | Task-level vCPU units (Fargate) | `number` | `256` |
| `memory` | Task-level memory in MiB (Fargate) | `number` | `512` |
| `desired_count` | Desired number of running tasks | `number` | `1` |
| `environment` | Environment variables to pass to the container | `map(string)` | `{}` |
| `private_subnet_ids` | Private subnet IDs to run tasks in | `list(string)` | n/a |
| `security_group_ids` | Security group IDs to attach to the service's tasks | `list(string)` | n/a |
| `task_role_arn` | IAM role ARN the task assumes for AWS API access | `string` | `null` |
| `execution_role_arn` | IAM role ARN ECS uses to pull images and write logs; auto-created if unset | `string` | `null` |
| `log_retention_days` | CloudWatch log group retention in days | `number` | `30` |
| `tags` | Tags to apply to all resources | `map(string)` | `{}` |

## Outputs

| Name | Description |
|---|---|
| `cluster_id` | ID of the ECS cluster |
| `cluster_arn` | ARN of the ECS cluster |
| `service_name` | Name of the ECS service |
| `task_definition_arn` | ARN of the active task definition revision |
