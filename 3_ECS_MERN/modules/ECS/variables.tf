variable "awslogs_group" {
    description = "The name of the CloudWatch Logs group for ECS task logs"
    default = "ecs-logs-group"
}

variable "awslogs_stream_prefix" {
    description = "The prefix for the CloudWatch Logs stream for ECS tasks inside the log group"
    default = "ecs"
}

