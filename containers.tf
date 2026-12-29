# Static tests for Moole Terraform AWS rules. Do not apply.

# MOOLE_CR_AWS_163 | 1/5 | disabled
# Expected FAIL for the target rule
resource "aws_ecr_repository" "subject_163_1" {
  name = "example"
  image_scanning_configuration {
    scan_on_push = false
  }
}

# MOOLE_CR_AWS_163 | 2/5 | omitted
# Expected FAIL for the target rule
resource "aws_ecr_repository" "subject_163_2" {
  name = "example"
}

# MOOLE_CR_AWS_163 | 3/5 | local disabled
# Expected FAIL for the target rule
locals {
  example_163_3 = false
}

resource "aws_ecr_repository" "subject_163_3" {
  name = "example"
  image_scanning_configuration {
    scan_on_push = local.example_163_3
  }
}

# MOOLE_CR_AWS_163 | 4/5 | disabled single instance
# Expected FAIL for the target rule
resource "aws_ecr_repository" "subject_163_4" {
  count = 1
  name = "example"
  image_scanning_configuration {
    scan_on_push = false
  }
}

# MOOLE_CR_AWS_163 | 5/5 | omitted keyed instance
# Expected FAIL for the target rule
resource "aws_ecr_repository" "subject_163_5" {
  for_each = { primary = true }
  name = "example"
}

# MOOLE_CR_AWS_32 | 1/5 | everyone
# Expected FAIL for the target rule
resource "aws_ecr_repository_policy" "subject_32_1" {
  repository = "example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "ecr:GetDownloadUrlForLayer", "Resource" = "*", "Principal" = "*" }] })
}

# MOOLE_CR_AWS_32 | 2/5 | aws wildcard
# Expected FAIL for the target rule
resource "aws_ecr_repository_policy" "subject_32_2" {
  repository = "example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "ecr:GetDownloadUrlForLayer", "Resource" = "*", "Principal" = { "AWS" = "*" } }] })
}

# MOOLE_CR_AWS_32 | 3/5 | everyone single instance
# Expected FAIL for the target rule
resource "aws_ecr_repository_policy" "subject_32_3" {
  count = 1
  repository = "example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "ecr:GetDownloadUrlForLayer", "Resource" = "*", "Principal" = "*" }] })
}

# MOOLE_CR_AWS_32 | 4/5 | aws wildcard keyed instance
# Expected FAIL for the target rule
resource "aws_ecr_repository_policy" "subject_32_4" {
  for_each = { primary = true }
  repository = "example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "ecr:GetDownloadUrlForLayer", "Resource" = "*", "Principal" = { "AWS" = "*" } }] })
}

# MOOLE_CR_AWS_32 | 5/5 | everyone conditional instance
# Expected FAIL for the target rule
resource "aws_ecr_repository_policy" "subject_32_5" {
  count = true ? 1 : 0
  repository = "example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "ecr:GetDownloadUrlForLayer", "Resource" = "*", "Principal" = "*" }] })
}

# MOOLE_CR_AWS_65 | 1/5 | disabled
# Expected FAIL for the target rule
resource "aws_ecs_cluster" "subject_65_1" {
  name = "example"
  setting {
    name = "containerInsights"
    value = "disabled"
  }
}

# MOOLE_CR_AWS_65 | 2/5 | omitted
# Expected FAIL for the target rule
resource "aws_ecs_cluster" "subject_65_2" {
  name = "example"
}

# MOOLE_CR_AWS_65 | 3/5 | local disabled
# Expected FAIL for the target rule
locals {
  example_65_3 = "disabled"
}

resource "aws_ecs_cluster" "subject_65_3" {
  name = "example"
  setting {
    name = "containerInsights"
    value = local.example_65_3
  }
}

# MOOLE_CR_AWS_65 | 4/5 | disabled single instance
# Expected FAIL for the target rule
resource "aws_ecs_cluster" "subject_65_4" {
  count = 1
  name = "example"
  setting {
    name = "containerInsights"
    value = "disabled"
  }
}

# MOOLE_CR_AWS_65 | 5/5 | omitted keyed instance
# Expected FAIL for the target rule
resource "aws_ecs_cluster" "subject_65_5" {
  for_each = { primary = true }
  name = "example"
}

# MOOLE_CR_AWS_223 | 1/5 | none
# Expected FAIL for the target rule
resource "aws_ecs_cluster" "subject_223_1" {
  name = "example-223-1"
  configuration {
    execute_command_configuration {
      logging = "NONE"
    }
  }
}

resource "aws_ecs_service" "workload_223_1" {
  name = "example-223-1"
  cluster = aws_ecs_cluster.subject_223_1.arn
  enable_execute_command = true
  task_definition = "example:1"
}

# MOOLE_CR_AWS_223 | 2/5 | none single instance
# Expected FAIL for the target rule
resource "aws_ecs_cluster" "subject_223_2" {
  count = 1
  name = "example-223-2"
  configuration {
    execute_command_configuration {
      logging = "NONE"
    }
  }
}

resource "aws_ecs_service" "workload_223_2" {
  name = "example-223-2"
  cluster = aws_ecs_cluster.subject_223_2[0].arn
  enable_execute_command = true
  task_definition = "example:1"
}

# MOOLE_CR_AWS_223 | 3/5 | none keyed instance
# Expected FAIL for the target rule
resource "aws_ecs_cluster" "subject_223_3" {
  for_each = { primary = true }
  name = "example-223-3"
  configuration {
    execute_command_configuration {
      logging = "NONE"
    }
  }
}

resource "aws_ecs_service" "workload_223_3" {
  name = "example-223-3"
  cluster = aws_ecs_cluster.subject_223_3["primary"].arn
  enable_execute_command = true
  task_definition = "example:1"
}

# MOOLE_CR_AWS_223 | 4/5 | none conditional instance
# Expected FAIL for the target rule
resource "aws_ecs_cluster" "subject_223_4" {
  count = true ? 1 : 0
  name = "example-223-4"
  configuration {
    execute_command_configuration {
      logging = "NONE"
    }
  }
}

resource "aws_ecs_service" "workload_223_4" {
  name = "example-223-4"
  cluster = aws_ecs_cluster.subject_223_4[0].arn
  enable_execute_command = true
  task_definition = "example:1"
}

# MOOLE_CR_AWS_223 | 5/5 | none set instance
# Expected FAIL for the target rule
resource "aws_ecs_cluster" "subject_223_5" {
  for_each = toset(["primary"])
  name = "example-223-5"
  configuration {
    execute_command_configuration {
      logging = "NONE"
    }
  }
}

resource "aws_ecs_service" "workload_223_5" {
  name = "example-223-5"
  cluster = aws_ecs_cluster.subject_223_5["primary"].arn
  enable_execute_command = true
  task_definition = "example:1"
}

# MOOLE_CR_AWS_334 | 1/5 | insecure
# Expected FAIL for the target rule
resource "aws_ecs_task_definition" "subject_334_1" {
  family = "test"
  container_definitions = jsonencode([{ "name" = "service", "image" = "example.invalid/test:1", "memory" = 256, "privileged" = true }])
}

# MOOLE_CR_AWS_334 | 2/5 | mixed
# Expected FAIL for the target rule
resource "aws_ecs_task_definition" "subject_334_2" {
  family = "test"
  container_definitions = jsonencode([{ "name" = "service", "image" = "example.invalid/test:1", "memory" = 256, "privileged" = false }, { "name" = "sidecar", "image" = "example.invalid/test:1", "memory" = 256, "privileged" = true }])
}

# MOOLE_CR_AWS_334 | 3/5 | insecure single instance
# Expected FAIL for the target rule
resource "aws_ecs_task_definition" "subject_334_3" {
  count = 1
  family = "test"
  container_definitions = jsonencode([{ "name" = "service", "image" = "example.invalid/test:1", "memory" = 256, "privileged" = true }])
}

# MOOLE_CR_AWS_334 | 4/5 | mixed keyed instance
# Expected FAIL for the target rule
resource "aws_ecs_task_definition" "subject_334_4" {
  for_each = { primary = true }
  family = "test"
  container_definitions = jsonencode([{ "name" = "service", "image" = "example.invalid/test:1", "memory" = 256, "privileged" = false }, { "name" = "sidecar", "image" = "example.invalid/test:1", "memory" = 256, "privileged" = true }])
}

# MOOLE_CR_AWS_334 | 5/5 | insecure conditional instance
# Expected FAIL for the target rule
resource "aws_ecs_task_definition" "subject_334_5" {
  count = true ? 1 : 0
  family = "test"
  container_definitions = jsonencode([{ "name" = "service", "image" = "example.invalid/test:1", "memory" = 256, "privileged" = true }])
}

# MOOLE_CR_AWS_336 | 1/5 | insecure
# Expected FAIL for the target rule
resource "aws_ecs_task_definition" "subject_336_1" {
  family = "test"
  container_definitions = jsonencode([{ "name" = "service", "image" = "example.invalid/test:1", "memory" = 256, "readonlyRootFilesystem" = false }])
}

# MOOLE_CR_AWS_336 | 2/5 | omitted
# Expected FAIL for the target rule
resource "aws_ecs_task_definition" "subject_336_2" {
  family = "test"
  container_definitions = jsonencode([{ "name" = "service", "image" = "example.invalid/test:1", "memory" = 256 }])
}

# MOOLE_CR_AWS_336 | 3/5 | mixed
# Expected FAIL for the target rule
resource "aws_ecs_task_definition" "subject_336_3" {
  family = "test"
  container_definitions = jsonencode([{ "name" = "service", "image" = "example.invalid/test:1", "memory" = 256, "readonlyRootFilesystem" = true }, { "name" = "sidecar", "image" = "example.invalid/test:1", "memory" = 256, "readonlyRootFilesystem" = false }])
}

# MOOLE_CR_AWS_336 | 4/5 | insecure single instance
# Expected FAIL for the target rule
resource "aws_ecs_task_definition" "subject_336_4" {
  count = 1
  family = "test"
  container_definitions = jsonencode([{ "name" = "service", "image" = "example.invalid/test:1", "memory" = 256, "readonlyRootFilesystem" = false }])
}

# MOOLE_CR_AWS_336 | 5/5 | omitted keyed instance
# Expected FAIL for the target rule
resource "aws_ecs_task_definition" "subject_336_5" {
  for_each = { primary = true }
  family = "test"
  container_definitions = jsonencode([{ "name" = "service", "image" = "example.invalid/test:1", "memory" = 256 }])
}

# MOOLE_CR_AWS_333 | 1/5 | public
# Expected FAIL for the target rule
resource "aws_ecs_service" "subject_333_1" {
  name = "example"
  task_definition = "test:1"
  network_configuration {
    assign_public_ip = true
    subnets = ["subnet-00000000000000001"]
  }
}

# MOOLE_CR_AWS_333 | 2/5 | local public
# Expected FAIL for the target rule
locals {
  example_333_2 = true
}

resource "aws_ecs_service" "subject_333_2" {
  name = "example"
  task_definition = "test:1"
  network_configuration {
    assign_public_ip = local.example_333_2
    subnets = ["subnet-00000000000000001"]
  }
}

# MOOLE_CR_AWS_333 | 3/5 | public single instance
# Expected FAIL for the target rule
resource "aws_ecs_service" "subject_333_3" {
  count = 1
  name = "example"
  task_definition = "test:1"
  network_configuration {
    assign_public_ip = true
    subnets = ["subnet-00000000000000001"]
  }
}

# MOOLE_CR_AWS_333 | 4/5 | local public keyed instance
# Expected FAIL for the target rule
locals {
  example_333_4 = true
}

resource "aws_ecs_service" "subject_333_4" {
  for_each = { primary = true }
  name = "example"
  task_definition = "test:1"
  network_configuration {
    assign_public_ip = local.example_333_4
    subnets = ["subnet-00000000000000001"]
  }
}

# MOOLE_CR_AWS_333 | 5/5 | public conditional instance
# Expected FAIL for the target rule
resource "aws_ecs_service" "subject_333_5" {
  count = true ? 1 : 0
  name = "example"
  task_definition = "test:1"
  network_configuration {
    assign_public_ip = true
    subnets = ["subnet-00000000000000001"]
  }
}

# MOOLE_CR_AWS_97 | 1/5 | disabled
# Expected FAIL for the target rule
resource "aws_ecs_task_definition" "subject_97_1" {
  family = "test"
  container_definitions = jsonencode([{ "name" = "service", "image" = "example.invalid/test:1", "memory" = 256 }])
  volume {
    name = "efs"
    efs_volume_configuration {
      file_system_id = "fs-00000000000000001"
      transit_encryption = "DISABLED"
    }
  }
}

# MOOLE_CR_AWS_97 | 2/5 | default
# Expected FAIL for the target rule
resource "aws_ecs_task_definition" "subject_97_2" {
  family = "test"
  container_definitions = jsonencode([{ "name" = "service", "image" = "example.invalid/test:1", "memory" = 256 }])
  volume {
    name = "efs"
    efs_volume_configuration {
      file_system_id = "fs-00000000000000001"
    }
  }
}

# MOOLE_CR_AWS_97 | 3/5 | local disabled
# Expected FAIL for the target rule
locals {
  example_97_3 = "DISABLED"
}

resource "aws_ecs_task_definition" "subject_97_3" {
  family = "test"
  container_definitions = jsonencode([{ "name" = "service", "image" = "example.invalid/test:1", "memory" = 256 }])
  volume {
    name = "efs"
    efs_volume_configuration {
      file_system_id = "fs-00000000000000001"
      transit_encryption = local.example_97_3
    }
  }
}

# MOOLE_CR_AWS_97 | 4/5 | disabled single instance
# Expected FAIL for the target rule
resource "aws_ecs_task_definition" "subject_97_4" {
  count = 1
  family = "test"
  container_definitions = jsonencode([{ "name" = "service", "image" = "example.invalid/test:1", "memory" = 256 }])
  volume {
    name = "efs"
    efs_volume_configuration {
      file_system_id = "fs-00000000000000001"
      transit_encryption = "DISABLED"
    }
  }
}

# MOOLE_CR_AWS_97 | 5/5 | default keyed instance
# Expected FAIL for the target rule
resource "aws_ecs_task_definition" "subject_97_5" {
  for_each = { primary = true }
  family = "test"
  container_definitions = jsonencode([{ "name" = "service", "image" = "example.invalid/test:1", "memory" = 256 }])
  volume {
    name = "efs"
    efs_volume_configuration {
      file_system_id = "fs-00000000000000001"
    }
  }
}

# MOOLE_CR_AWS_335 | 1/5 | noncompliant
# Expected FAIL for the target rule
resource "aws_ecs_task_definition" "subject_335_1" {
  family = "test"
  container_definitions = jsonencode([{ "name" = "service", "image" = "example.invalid/test:1", "memory" = 256 }])
  pid_mode = "host"
}

# MOOLE_CR_AWS_335 | 2/5 | local noncompliant
# Expected FAIL for the target rule
locals {
  example_335_2 = "host"
}

resource "aws_ecs_task_definition" "subject_335_2" {
  family = "test"
  container_definitions = jsonencode([{ "name" = "service", "image" = "example.invalid/test:1", "memory" = 256 }])
  pid_mode = local.example_335_2
}

# MOOLE_CR_AWS_335 | 3/5 | noncompliant single instance
# Expected FAIL for the target rule
resource "aws_ecs_task_definition" "subject_335_3" {
  count = 1
  family = "test"
  container_definitions = jsonencode([{ "name" = "service", "image" = "example.invalid/test:1", "memory" = 256 }])
  pid_mode = "host"
}

# MOOLE_CR_AWS_335 | 4/5 | local noncompliant keyed instance
# Expected FAIL for the target rule
locals {
  example_335_4 = "host"
}

resource "aws_ecs_task_definition" "subject_335_4" {
  for_each = { primary = true }
  family = "test"
  container_definitions = jsonencode([{ "name" = "service", "image" = "example.invalid/test:1", "memory" = 256 }])
  pid_mode = local.example_335_4
}

# MOOLE_CR_AWS_335 | 5/5 | noncompliant conditional instance
# Expected FAIL for the target rule
resource "aws_ecs_task_definition" "subject_335_5" {
  count = true ? 1 : 0
  family = "test"
  container_definitions = jsonencode([{ "name" = "service", "image" = "example.invalid/test:1", "memory" = 256 }])
  pid_mode = "host"
}

# MOOLE_CR_AWS_329 | 1/5 | root
# Expected FAIL for the target rule
resource "aws_efs_access_point" "subject_329_1" {
  file_system_id = "fs-00000000000000001"
  root_directory {
    path = "/"
  }
}

# MOOLE_CR_AWS_329 | 2/5 | default
# Expected FAIL for the target rule
resource "aws_efs_access_point" "subject_329_2" {
  file_system_id = "fs-00000000000000001"
}

# MOOLE_CR_AWS_329 | 3/5 | local root
# Expected FAIL for the target rule
locals {
  example_329_3 = "/"
}

resource "aws_efs_access_point" "subject_329_3" {
  file_system_id = "fs-00000000000000001"
  root_directory {
    path = local.example_329_3
  }
}

# MOOLE_CR_AWS_329 | 4/5 | root single instance
# Expected FAIL for the target rule
resource "aws_efs_access_point" "subject_329_4" {
  count = 1
  file_system_id = "fs-00000000000000001"
  root_directory {
    path = "/"
  }
}

# MOOLE_CR_AWS_329 | 5/5 | default keyed instance
# Expected FAIL for the target rule
resource "aws_efs_access_point" "subject_329_5" {
  for_each = { primary = true }
  file_system_id = "fs-00000000000000001"
}

# MOOLE_CR_AWS_330 | 1/5 | missing
# Expected FAIL for the target rule
resource "aws_efs_access_point" "subject_330_1" {
  file_system_id = "fs-00000000000000001"
}

# MOOLE_CR_AWS_330 | 2/5 | missing single instance
# Expected FAIL for the target rule
resource "aws_efs_access_point" "subject_330_2" {
  count = 1
  file_system_id = "fs-00000000000000001"
}

# MOOLE_CR_AWS_330 | 3/5 | missing keyed instance
# Expected FAIL for the target rule
resource "aws_efs_access_point" "subject_330_3" {
  for_each = { primary = true }
  file_system_id = "fs-00000000000000001"
}

# MOOLE_CR_AWS_330 | 4/5 | missing conditional instance
# Expected FAIL for the target rule
resource "aws_efs_access_point" "subject_330_4" {
  count = true ? 1 : 0
  file_system_id = "fs-00000000000000001"
}

# MOOLE_CR_AWS_330 | 5/5 | missing set instance
# Expected FAIL for the target rule
resource "aws_efs_access_point" "subject_330_5" {
  for_each = toset(["primary"])
  file_system_id = "fs-00000000000000001"
}

# MOOLE_CR_AWS_42 | 1/5 | disabled
# Expected FAIL for the target rule
resource "aws_efs_file_system" "subject_42_1" {
  creation_token = "example"
  encrypted = false
}

# MOOLE_CR_AWS_42 | 2/5 | omitted
# Expected FAIL for the target rule
resource "aws_efs_file_system" "subject_42_2" {
  creation_token = "example"
}

# MOOLE_CR_AWS_42 | 3/5 | local disabled
# Expected FAIL for the target rule
locals {
  example_42_3 = false
}

resource "aws_efs_file_system" "subject_42_3" {
  creation_token = "example"
  encrypted = local.example_42_3
}

# MOOLE_CR_AWS_42 | 4/5 | disabled single instance
# Expected FAIL for the target rule
resource "aws_efs_file_system" "subject_42_4" {
  count = 1
  creation_token = "example"
  encrypted = false
}

# MOOLE_CR_AWS_42 | 5/5 | omitted keyed instance
# Expected FAIL for the target rule
resource "aws_efs_file_system" "subject_42_5" {
  for_each = { primary = true }
  creation_token = "example"
}

# MOOLE_CR_AWS_37 | 1/5 | omitted
# Expected FAIL for the target rule
resource "aws_eks_cluster" "subject_37_1" {
  name = "example"
  role_arn = "arn:aws:iam::111122223333:role/example"
  vpc_config {
    subnet_ids = ["subnet-00000000000000001", "subnet-00000000000000002"]
  }
}

# MOOLE_CR_AWS_37 | 2/5 | api
# Expected FAIL for the target rule
resource "aws_eks_cluster" "subject_37_2" {
  name = "example"
  role_arn = "arn:aws:iam::111122223333:role/example"
  vpc_config {
    subnet_ids = ["subnet-00000000000000001", "subnet-00000000000000002"]
  }
  enabled_cluster_log_types = ["api"]
}

# MOOLE_CR_AWS_37 | 3/5 | empty
# Expected FAIL for the target rule
resource "aws_eks_cluster" "subject_37_3" {
  name = "example"
  role_arn = "arn:aws:iam::111122223333:role/example"
  vpc_config {
    subnet_ids = ["subnet-00000000000000001", "subnet-00000000000000002"]
  }
  enabled_cluster_log_types = []
}

# MOOLE_CR_AWS_37 | 4/5 | omitted single instance
# Expected FAIL for the target rule
resource "aws_eks_cluster" "subject_37_4" {
  count = 1
  name = "example"
  role_arn = "arn:aws:iam::111122223333:role/example"
  vpc_config {
    subnet_ids = ["subnet-00000000000000001", "subnet-00000000000000002"]
  }
}

# MOOLE_CR_AWS_37 | 5/5 | api keyed instance
# Expected FAIL for the target rule
resource "aws_eks_cluster" "subject_37_5" {
  for_each = { primary = true }
  name = "example"
  role_arn = "arn:aws:iam::111122223333:role/example"
  vpc_config {
    subnet_ids = ["subnet-00000000000000001", "subnet-00000000000000002"]
  }
  enabled_cluster_log_types = ["api"]
}

# MOOLE_CR_AWS_100 | 1/5 | no sources
# Expected FAIL for the target rule
resource "aws_eks_node_group" "subject_100_1" {
  cluster_name = "example"
  node_group_name = "test"
  node_role_arn = "arn:aws:iam::111122223333:role/example"
  subnet_ids = ["subnet-00000000000000001"]
  remote_access {
    ec2_ssh_key = "example"
  }
}

# MOOLE_CR_AWS_100 | 2/5 | empty
# Expected FAIL for the target rule
resource "aws_eks_node_group" "subject_100_2" {
  cluster_name = "example"
  node_group_name = "test"
  node_role_arn = "arn:aws:iam::111122223333:role/example"
  subnet_ids = ["subnet-00000000000000001"]
  remote_access {
    ec2_ssh_key = "example"
    source_security_group_ids = []
  }
}

# MOOLE_CR_AWS_100 | 3/5 | no sources single instance
# Expected FAIL for the target rule
resource "aws_eks_node_group" "subject_100_3" {
  count = 1
  cluster_name = "example"
  node_group_name = "test"
  node_role_arn = "arn:aws:iam::111122223333:role/example"
  subnet_ids = ["subnet-00000000000000001"]
  remote_access {
    ec2_ssh_key = "example"
  }
}

# MOOLE_CR_AWS_100 | 4/5 | empty keyed instance
# Expected FAIL for the target rule
resource "aws_eks_node_group" "subject_100_4" {
  for_each = { primary = true }
  cluster_name = "example"
  node_group_name = "test"
  node_role_arn = "arn:aws:iam::111122223333:role/example"
  subnet_ids = ["subnet-00000000000000001"]
  remote_access {
    ec2_ssh_key = "example"
    source_security_group_ids = []
  }
}

# MOOLE_CR_AWS_100 | 5/5 | no sources conditional instance
# Expected FAIL for the target rule
resource "aws_eks_node_group" "subject_100_5" {
  count = true ? 1 : 0
  cluster_name = "example"
  node_group_name = "test"
  node_role_arn = "arn:aws:iam::111122223333:role/example"
  subnet_ids = ["subnet-00000000000000001"]
  remote_access {
    ec2_ssh_key = "example"
  }
}

# MOOLE_CR_AWS_39 | 1/5 | public
# Expected FAIL for the target rule
resource "aws_eks_cluster" "subject_39_1" {
  name = "example"
  role_arn = "arn:aws:iam::111122223333:role/example"
  vpc_config {
    subnet_ids = ["subnet-00000000000000001", "subnet-00000000000000002"]
    endpoint_public_access = true
    endpoint_private_access = true
  }
}

# MOOLE_CR_AWS_39 | 2/5 | default
# Expected FAIL for the target rule
resource "aws_eks_cluster" "subject_39_2" {
  name = "example"
  role_arn = "arn:aws:iam::111122223333:role/example"
  vpc_config {
    subnet_ids = ["subnet-00000000000000001", "subnet-00000000000000002"]
    endpoint_private_access = true
  }
}

# MOOLE_CR_AWS_39 | 3/5 | restricted
# Expected FAIL for the target rule
resource "aws_eks_cluster" "subject_39_3" {
  name = "example"
  role_arn = "arn:aws:iam::111122223333:role/example"
  vpc_config {
    subnet_ids = ["subnet-00000000000000001", "subnet-00000000000000002"]
    endpoint_public_access = true
    endpoint_private_access = true
    public_access_cidrs = ["10.0.0.0/8"]
  }
}

# MOOLE_CR_AWS_39 | 4/5 | public single instance
# Expected FAIL for the target rule
resource "aws_eks_cluster" "subject_39_4" {
  count = 1
  name = "example"
  role_arn = "arn:aws:iam::111122223333:role/example"
  vpc_config {
    subnet_ids = ["subnet-00000000000000001", "subnet-00000000000000002"]
    endpoint_public_access = true
    endpoint_private_access = true
  }
}

# MOOLE_CR_AWS_39 | 5/5 | default keyed instance
# Expected FAIL for the target rule
resource "aws_eks_cluster" "subject_39_5" {
  for_each = { primary = true }
  name = "example"
  role_arn = "arn:aws:iam::111122223333:role/example"
  vpc_config {
    subnet_ids = ["subnet-00000000000000001", "subnet-00000000000000002"]
    endpoint_private_access = true
  }
}

# MOOLE_CR_AWS_38 | 1/5 | public
# Expected FAIL for the target rule
resource "aws_eks_cluster" "subject_38_1" {
  name = "example"
  role_arn = "arn:aws:iam::111122223333:role/example"
  vpc_config {
    subnet_ids = ["subnet-00000000000000001", "subnet-00000000000000002"]
    endpoint_public_access = true
    endpoint_private_access = true
    public_access_cidrs = ["0.0.0.0/0"]
  }
}

# MOOLE_CR_AWS_38 | 2/5 | default
# Expected FAIL for the target rule
resource "aws_eks_cluster" "subject_38_2" {
  name = "example"
  role_arn = "arn:aws:iam::111122223333:role/example"
  vpc_config {
    subnet_ids = ["subnet-00000000000000001", "subnet-00000000000000002"]
    endpoint_public_access = true
    endpoint_private_access = true
  }
}

# MOOLE_CR_AWS_38 | 3/5 | mixed
# Expected FAIL for the target rule
resource "aws_eks_cluster" "subject_38_3" {
  name = "example"
  role_arn = "arn:aws:iam::111122223333:role/example"
  vpc_config {
    subnet_ids = ["subnet-00000000000000001", "subnet-00000000000000002"]
    endpoint_public_access = true
    endpoint_private_access = true
    public_access_cidrs = ["10.0.0.0/8", "0.0.0.0/0"]
  }
}

# MOOLE_CR_AWS_38 | 4/5 | public single instance
# Expected FAIL for the target rule
resource "aws_eks_cluster" "subject_38_4" {
  count = 1
  name = "example"
  role_arn = "arn:aws:iam::111122223333:role/example"
  vpc_config {
    subnet_ids = ["subnet-00000000000000001", "subnet-00000000000000002"]
    endpoint_public_access = true
    endpoint_private_access = true
    public_access_cidrs = ["0.0.0.0/0"]
  }
}

# MOOLE_CR_AWS_38 | 5/5 | default keyed instance
# Expected FAIL for the target rule
resource "aws_eks_cluster" "subject_38_5" {
  for_each = { primary = true }
  name = "example"
  role_arn = "arn:aws:iam::111122223333:role/example"
  vpc_config {
    subnet_ids = ["subnet-00000000000000001", "subnet-00000000000000002"]
    endpoint_public_access = true
    endpoint_private_access = true
  }
}
