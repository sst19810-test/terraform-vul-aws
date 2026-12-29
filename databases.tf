# Static tests for Moole Terraform AWS rules. Do not apply.

# MOOLE_CR_AWS_133 | 1/5 | disabled
# Expected FAIL for the target rule
resource "aws_db_instance" "subject_133_1" {
  engine = "postgres"
  instance_class = "db.t3.micro"
  allocated_storage = 20
  backup_retention_period = 0
}

# MOOLE_CR_AWS_133 | 2/5 | default
# Expected FAIL for the target rule
resource "aws_db_instance" "subject_133_2" {
  engine = "postgres"
  instance_class = "db.t3.micro"
  allocated_storage = 20
}

# MOOLE_CR_AWS_133 | 3/5 | local zero
# Expected FAIL for the target rule
locals {
  example_133_3 = 0
}

resource "aws_db_instance" "subject_133_3" {
  engine = "postgres"
  instance_class = "db.t3.micro"
  allocated_storage = 20
  backup_retention_period = local.example_133_3
}

# MOOLE_CR_AWS_133 | 4/5 | disabled single instance
# Expected FAIL for the target rule
resource "aws_db_instance" "subject_133_4" {
  count = 1
  engine = "postgres"
  instance_class = "db.t3.micro"
  allocated_storage = 20
  backup_retention_period = 0
}

# MOOLE_CR_AWS_133 | 5/5 | default keyed instance
# Expected FAIL for the target rule
resource "aws_db_instance" "subject_133_5" {
  for_each = { primary = true }
  engine = "postgres"
  instance_class = "db.t3.micro"
  allocated_storage = 20
}

# MOOLE_CR_AWS_96_NONAURORA | 1/5 | disabled
# Expected FAIL for the target rule
resource "aws_rds_cluster" "subject_96_nonaurora_1" {
  engine = "mysql"
  cluster_identifier = "example"
  db_cluster_instance_class = "db.m5d.large"
  allocated_storage = 100
  storage_type = "io1"
  iops = 1000
  storage_encrypted = false
}

# MOOLE_CR_AWS_96_NONAURORA | 2/5 | omitted
# Expected FAIL for the target rule
resource "aws_rds_cluster" "subject_96_nonaurora_2" {
  engine = "mysql"
  cluster_identifier = "example"
  db_cluster_instance_class = "db.m5d.large"
  allocated_storage = 100
  storage_type = "io1"
  iops = 1000
}

# MOOLE_CR_AWS_96_NONAURORA | 3/5 | local disabled
# Expected FAIL for the target rule
locals {
  example_96_nonaurora_3 = false
}

resource "aws_rds_cluster" "subject_96_nonaurora_3" {
  engine = "mysql"
  cluster_identifier = "example"
  db_cluster_instance_class = "db.m5d.large"
  allocated_storage = 100
  storage_type = "io1"
  iops = 1000
  storage_encrypted = local.example_96_nonaurora_3
}

# MOOLE_CR_AWS_96_NONAURORA | 4/5 | disabled single instance
# Expected FAIL for the target rule
resource "aws_rds_cluster" "subject_96_nonaurora_4" {
  count = 1
  engine = "mysql"
  cluster_identifier = "example"
  db_cluster_instance_class = "db.m5d.large"
  allocated_storage = 100
  storage_type = "io1"
  iops = 1000
  storage_encrypted = false
}

# MOOLE_CR_AWS_96_NONAURORA | 5/5 | omitted keyed instance
# Expected FAIL for the target rule
resource "aws_rds_cluster" "subject_96_nonaurora_5" {
  for_each = { primary = true }
  engine = "mysql"
  cluster_identifier = "example"
  db_cluster_instance_class = "db.m5d.large"
  allocated_storage = 100
  storage_type = "io1"
  iops = 1000
}

# MOOLE2_CR_AWS_30 | 1/5 | none
# Expected FAIL for the target rule
resource "aws_db_parameter_group" "config_v30_1" {
  name = "pg-v30-1"
  family = "postgres14"
  parameter {
    name = "log_statement"
    value = "none"
  }
}

resource "aws_db_instance" "subject_v30_1" {
  engine = "postgres"
  instance_class = "db.t3.micro"
  allocated_storage = 20
  engine_version = "14.10"
  parameter_group_name = aws_db_parameter_group.config_v30_1.name
}

# MOOLE2_CR_AWS_30 | 2/5 | disabled
# Expected FAIL for the target rule
resource "aws_db_parameter_group" "config_v30_2" {
  name = "pg-v30-2"
  family = "postgres14"
  parameter {
    name = "log_min_duration_statement"
    value = "-1"
  }
}

resource "aws_db_instance" "subject_v30_2" {
  engine = "postgres"
  instance_class = "db.t3.micro"
  allocated_storage = 20
  engine_version = "14.10"
  parameter_group_name = aws_db_parameter_group.config_v30_2.name
}

# MOOLE2_CR_AWS_30 | 3/5 | missing
# Expected FAIL for the target rule
resource "aws_db_parameter_group" "config_v30_3" {
  name = "pg-v30-3"
  family = "postgres14"
}

resource "aws_db_instance" "subject_v30_3" {
  engine = "postgres"
  instance_class = "db.t3.micro"
  allocated_storage = 20
  engine_version = "14.10"
  parameter_group_name = aws_db_parameter_group.config_v30_3.name
}

# MOOLE2_CR_AWS_30 | 4/5 | none single instance
# Expected FAIL for the target rule
resource "aws_db_parameter_group" "config_v30_4" {
  name = "pg-v30-4"
  family = "postgres14"
  parameter {
    name = "log_statement"
    value = "none"
  }
}

resource "aws_db_instance" "subject_v30_4" {
  count = 1
  engine = "postgres"
  instance_class = "db.t3.micro"
  allocated_storage = 20
  engine_version = "14.10"
  parameter_group_name = aws_db_parameter_group.config_v30_4.name
}

# MOOLE2_CR_AWS_30 | 5/5 | disabled keyed instance
# Expected FAIL for the target rule
resource "aws_db_parameter_group" "config_v30_5" {
  name = "pg-v30-5"
  family = "postgres14"
  parameter {
    name = "log_min_duration_statement"
    value = "-1"
  }
}

resource "aws_db_instance" "subject_v30_5" {
  for_each = { primary = true }
  engine = "postgres"
  instance_class = "db.t3.micro"
  allocated_storage = 20
  engine_version = "14.10"
  parameter_group_name = aws_db_parameter_group.config_v30_5.name
}

# MOOLE2_CR_AWS_27 | 1/5 | none
# Expected FAIL for the target rule
resource "aws_rds_cluster_parameter_group" "config_v27_1" {
  name = "pg-v27-1"
  family = "aurora-postgresql15"
  parameter {
    name = "log_statement"
    value = "none"
  }
}

resource "aws_rds_cluster" "subject_v27_1" {
  engine = "aurora-postgresql"
  engine_version = "15.4"
  cluster_identifier = "example"
  db_cluster_parameter_group_name = aws_rds_cluster_parameter_group.config_v27_1.name
}

# MOOLE2_CR_AWS_27 | 2/5 | disabled
# Expected FAIL for the target rule
resource "aws_rds_cluster_parameter_group" "config_v27_2" {
  name = "pg-v27-2"
  family = "aurora-postgresql15"
  parameter {
    name = "log_min_duration_statement"
    value = "-1"
  }
}

resource "aws_rds_cluster" "subject_v27_2" {
  engine = "aurora-postgresql"
  engine_version = "15.4"
  cluster_identifier = "example"
  db_cluster_parameter_group_name = aws_rds_cluster_parameter_group.config_v27_2.name
}

# MOOLE2_CR_AWS_27 | 3/5 | missing
# Expected FAIL for the target rule
resource "aws_rds_cluster_parameter_group" "config_v27_3" {
  name = "pg-v27-3"
  family = "aurora-postgresql15"
}

resource "aws_rds_cluster" "subject_v27_3" {
  engine = "aurora-postgresql"
  engine_version = "15.4"
  cluster_identifier = "example"
  db_cluster_parameter_group_name = aws_rds_cluster_parameter_group.config_v27_3.name
}

# MOOLE2_CR_AWS_27 | 4/5 | none single instance
# Expected FAIL for the target rule
resource "aws_rds_cluster_parameter_group" "config_v27_4" {
  name = "pg-v27-4"
  family = "aurora-postgresql15"
  parameter {
    name = "log_statement"
    value = "none"
  }
}

resource "aws_rds_cluster" "subject_v27_4" {
  count = 1
  engine = "aurora-postgresql"
  engine_version = "15.4"
  cluster_identifier = "example"
  db_cluster_parameter_group_name = aws_rds_cluster_parameter_group.config_v27_4.name
}

# MOOLE2_CR_AWS_27 | 5/5 | disabled keyed instance
# Expected FAIL for the target rule
resource "aws_rds_cluster_parameter_group" "config_v27_5" {
  name = "pg-v27-5"
  family = "aurora-postgresql15"
  parameter {
    name = "log_min_duration_statement"
    value = "-1"
  }
}

resource "aws_rds_cluster" "subject_v27_5" {
  for_each = { primary = true }
  engine = "aurora-postgresql"
  engine_version = "15.4"
  cluster_identifier = "example"
  db_cluster_parameter_group_name = aws_rds_cluster_parameter_group.config_v27_5.name
}

# MOOLE_CR_AWS_162 | 1/5 | disabled
# Expected FAIL for the target rule
resource "aws_rds_cluster" "subject_162_1" {
  engine = "aurora-postgresql"
  engine_version = "15.4"
  cluster_identifier = "example"
  iam_database_authentication_enabled = false
}

# MOOLE_CR_AWS_162 | 2/5 | omitted
# Expected FAIL for the target rule
resource "aws_rds_cluster" "subject_162_2" {
  engine = "aurora-postgresql"
  engine_version = "15.4"
  cluster_identifier = "example"
}

# MOOLE_CR_AWS_162 | 3/5 | local disabled
# Expected FAIL for the target rule
locals {
  example_162_3 = false
}

resource "aws_rds_cluster" "subject_162_3" {
  engine = "aurora-postgresql"
  engine_version = "15.4"
  cluster_identifier = "example"
  iam_database_authentication_enabled = local.example_162_3
}

# MOOLE_CR_AWS_162 | 4/5 | disabled single instance
# Expected FAIL for the target rule
resource "aws_rds_cluster" "subject_162_4" {
  count = 1
  engine = "aurora-postgresql"
  engine_version = "15.4"
  cluster_identifier = "example"
  iam_database_authentication_enabled = false
}

# MOOLE_CR_AWS_162 | 5/5 | omitted keyed instance
# Expected FAIL for the target rule
resource "aws_rds_cluster" "subject_162_5" {
  for_each = { primary = true }
  engine = "aurora-postgresql"
  engine_version = "15.4"
  cluster_identifier = "example"
}

# MOOLE_CR_AWS_16 | 1/5 | disabled
# Expected FAIL for the target rule
resource "aws_db_instance" "subject_16_1" {
  engine = "postgres"
  instance_class = "db.t3.micro"
  allocated_storage = 20
  storage_encrypted = false
}

# MOOLE_CR_AWS_16 | 2/5 | omitted
# Expected FAIL for the target rule
resource "aws_db_instance" "subject_16_2" {
  engine = "postgres"
  instance_class = "db.t3.micro"
  allocated_storage = 20
}

# MOOLE_CR_AWS_16 | 3/5 | local disabled
# Expected FAIL for the target rule
locals {
  example_16_3 = false
}

resource "aws_db_instance" "subject_16_3" {
  engine = "postgres"
  instance_class = "db.t3.micro"
  allocated_storage = 20
  storage_encrypted = local.example_16_3
}

# MOOLE_CR_AWS_16 | 4/5 | disabled single instance
# Expected FAIL for the target rule
resource "aws_db_instance" "subject_16_4" {
  count = 1
  engine = "postgres"
  instance_class = "db.t3.micro"
  allocated_storage = 20
  storage_encrypted = false
}

# MOOLE_CR_AWS_16 | 5/5 | omitted keyed instance
# Expected FAIL for the target rule
resource "aws_db_instance" "subject_16_5" {
  for_each = { primary = true }
  engine = "postgres"
  instance_class = "db.t3.micro"
  allocated_storage = 20
}

# MOOLE2_CR_AWS_69 | 1/5 | disabled
# Expected FAIL for the target rule
resource "aws_db_parameter_group" "config_v69_1" {
  name = "pg-v69-1"
  family = "postgres14"
  parameter {
    name = "rds.force_ssl"
    value = "0"
  }
}

resource "aws_db_instance" "subject_v69_1" {
  engine = "postgres"
  instance_class = "db.t3.micro"
  allocated_storage = 20
  engine_version = "14.10"
  parameter_group_name = aws_db_parameter_group.config_v69_1.name
}

# MOOLE2_CR_AWS_69 | 2/5 | pg14 default
# Expected FAIL for the target rule
resource "aws_db_instance" "subject_v69_2" {
  engine = "postgres"
  instance_class = "db.t3.micro"
  allocated_storage = 20
  engine_version = "14.10"
}

# MOOLE2_CR_AWS_69 | 3/5 | disabled single instance
# Expected FAIL for the target rule
resource "aws_db_parameter_group" "config_v69_3" {
  name = "pg-v69-3"
  family = "postgres14"
  parameter {
    name = "rds.force_ssl"
    value = "0"
  }
}

resource "aws_db_instance" "subject_v69_3" {
  count = 1
  engine = "postgres"
  instance_class = "db.t3.micro"
  allocated_storage = 20
  engine_version = "14.10"
  parameter_group_name = aws_db_parameter_group.config_v69_3.name
}

# MOOLE2_CR_AWS_69 | 4/5 | pg14 default keyed instance
# Expected FAIL for the target rule
resource "aws_db_instance" "subject_v69_4" {
  for_each = { primary = true }
  engine = "postgres"
  instance_class = "db.t3.micro"
  allocated_storage = 20
  engine_version = "14.10"
}

# MOOLE2_CR_AWS_69 | 5/5 | disabled conditional instance
# Expected FAIL for the target rule
resource "aws_db_parameter_group" "config_v69_5" {
  name = "pg-v69-5"
  family = "postgres14"
  parameter {
    name = "rds.force_ssl"
    value = "0"
  }
}

resource "aws_db_instance" "subject_v69_5" {
  count = true ? 1 : 0
  engine = "postgres"
  instance_class = "db.t3.micro"
  allocated_storage = 20
  engine_version = "14.10"
  parameter_group_name = aws_db_parameter_group.config_v69_5.name
}

# MOOLE_CR_AWS_161 | 1/5 | disabled
# Expected FAIL for the target rule
resource "aws_db_instance" "subject_161_1" {
  engine = "postgres"
  instance_class = "db.t3.micro"
  allocated_storage = 20
  iam_database_authentication_enabled = false
}

# MOOLE_CR_AWS_161 | 2/5 | omitted
# Expected FAIL for the target rule
resource "aws_db_instance" "subject_161_2" {
  engine = "postgres"
  instance_class = "db.t3.micro"
  allocated_storage = 20
}

# MOOLE_CR_AWS_161 | 3/5 | local disabled
# Expected FAIL for the target rule
locals {
  example_161_3 = false
}

resource "aws_db_instance" "subject_161_3" {
  engine = "postgres"
  instance_class = "db.t3.micro"
  allocated_storage = 20
  iam_database_authentication_enabled = local.example_161_3
}

# MOOLE_CR_AWS_161 | 4/5 | disabled single instance
# Expected FAIL for the target rule
resource "aws_db_instance" "subject_161_4" {
  count = 1
  engine = "postgres"
  instance_class = "db.t3.micro"
  allocated_storage = 20
  iam_database_authentication_enabled = false
}

# MOOLE_CR_AWS_161 | 5/5 | omitted keyed instance
# Expected FAIL for the target rule
resource "aws_db_instance" "subject_161_5" {
  for_each = { primary = true }
  engine = "postgres"
  instance_class = "db.t3.micro"
  allocated_storage = 20
}

# MOOLE_CR_AWS_293 | 1/5 | disabled
# Expected FAIL for the target rule
resource "aws_db_instance" "subject_293_1" {
  engine = "postgres"
  instance_class = "db.t3.micro"
  allocated_storage = 20
  deletion_protection = false
}

# MOOLE_CR_AWS_293 | 2/5 | omitted
# Expected FAIL for the target rule
resource "aws_db_instance" "subject_293_2" {
  engine = "postgres"
  instance_class = "db.t3.micro"
  allocated_storage = 20
}

# MOOLE_CR_AWS_293 | 3/5 | local disabled
# Expected FAIL for the target rule
locals {
  example_293_3 = false
}

resource "aws_db_instance" "subject_293_3" {
  engine = "postgres"
  instance_class = "db.t3.micro"
  allocated_storage = 20
  deletion_protection = local.example_293_3
}

# MOOLE_CR_AWS_293 | 4/5 | disabled single instance
# Expected FAIL for the target rule
resource "aws_db_instance" "subject_293_4" {
  count = 1
  engine = "postgres"
  instance_class = "db.t3.micro"
  allocated_storage = 20
  deletion_protection = false
}

# MOOLE_CR_AWS_293 | 5/5 | omitted keyed instance
# Expected FAIL for the target rule
resource "aws_db_instance" "subject_293_5" {
  for_each = { primary = true }
  engine = "postgres"
  instance_class = "db.t3.micro"
  allocated_storage = 20
}

# MOOLE_CR_AWS_17 | 1/5 | enabled
# Expected FAIL for the target rule
resource "aws_db_instance" "subject_17_1" {
  engine = "postgres"
  instance_class = "db.t3.micro"
  allocated_storage = 20
  publicly_accessible = true
}

# MOOLE_CR_AWS_17 | 2/5 | local enabled
# Expected FAIL for the target rule
locals {
  example_17_2 = true
}

resource "aws_db_instance" "subject_17_2" {
  engine = "postgres"
  instance_class = "db.t3.micro"
  allocated_storage = 20
  publicly_accessible = local.example_17_2
}

# MOOLE_CR_AWS_17 | 3/5 | enabled single instance
# Expected FAIL for the target rule
resource "aws_db_instance" "subject_17_3" {
  count = 1
  engine = "postgres"
  instance_class = "db.t3.micro"
  allocated_storage = 20
  publicly_accessible = true
}

# MOOLE_CR_AWS_17 | 4/5 | local enabled keyed instance
# Expected FAIL for the target rule
locals {
  example_17_4 = true
}

resource "aws_db_instance" "subject_17_4" {
  for_each = { primary = true }
  engine = "postgres"
  instance_class = "db.t3.micro"
  allocated_storage = 20
  publicly_accessible = local.example_17_4
}

# MOOLE_CR_AWS_17 | 5/5 | enabled conditional instance
# Expected FAIL for the target rule
resource "aws_db_instance" "subject_17_5" {
  count = true ? 1 : 0
  engine = "postgres"
  instance_class = "db.t3.micro"
  allocated_storage = 20
  publicly_accessible = true
}
