resource "aws_ecs_cluster" "MERN_CLUSTER_tf" {
  name = "mern-cluster-tf"

  setting {
    name  = "containerInsights"
    value = "enabled"
  }
}



############### ECS Task Definition ######################
resource "aws_ecs_task_definition" "ecs_task_definition_tf" {
 family             = "my_ecs_task_tf"
 network_mode       = "awsvpc"
 execution_role_arn = "arn:aws:iam::532199187081:role/ecsTaskExecutionRole"
 cpu                = 256
 requires_compatibilities = ["FARGATE" ]

 container_definitions = jsonencode([
   {
     name      = "dockergs"
     image     = "docker.io/baraamohamed/ems:frontend"
     cpu       = 256
     memory    = 512
     essential = true
     launch_type     = "FARGATE"
     portMappings = [
       {
         containerPort = 3000
         hostPort      = 3000
         protocol      = "tcp"
       }
     ]
     logConfiguration = {
      logDriver = "awslogs"  # 👈 Uses the CloudWatch Logs driver
      options = {
        "awslogs-group"         = var.awslogs_group          # Log group name
        "awslogs-stream-prefix" = var.awslogs_stream_prefix  # Stream prefix
        "awslogs-region"        = var.region             # Region
      }
    }
   },
   {
     name      = "dockergs"
     image     = "docker.io/baraamohamed/ems:backend"
     cpu       = 256
     memory    = 512
     essential = true
     launch_type     = "FARGATE"
     portMappings = [
       {
         containerPort = 5500
         hostPort      = 5500
         protocol      = "tcp"
       }
     ]
     logConfiguration = {
      logDriver = "awslogs"  # 👈 Uses the CloudWatch Logs driver
      options = {
        "awslogs-group"         = var.awslogs_group          # Log group name
        "awslogs-stream-prefix" = var.awslogs_stream_prefix  # Stream prefix
        "awslogs-region"        = var.region             # Region
      }
    }
   },
   {
     name      = "dockergs"
     image     = "docker.io/baraamohamed/ems:nginx"
     cpu       = 256
     memory    = 512
     essential = true
     launch_type     = "FARGATE"
     portMappings = [
       {
         containerPort = 80
         hostPort      = 80
         protocol      = "tcp"
       }
     ]
     logConfiguration = {
      logDriver = "awslogs"  # 👈 Uses the CloudWatch Logs driver
      options = {
        "awslogs-group"         = var.awslogs_group          # Log group name
        "awslogs-stream-prefix" = var.awslogs_stream_prefix  # Stream prefix
        "awslogs-region"        = var.region             # Region
      }
    }
   }
 ])
}


############### ECS Service ######################
resource "aws_ecs_service" "app" {
  name            = "my-app"
  cluster         = aws_ecs_cluster.main.id
  task_definition = aws_ecs_task_definition.app.arn
  desired_count   = 2  # Initial number of tasks
  launch_type     = "FARGATE"
}
