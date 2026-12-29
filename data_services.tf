# Static tests for Moole Terraform AWS rules. Do not apply.

# MOOLE_CR_AWS_47 | 1/5 | disabled
# Expected FAIL for the target rule
resource "aws_dax_cluster" "subject_47_1" {
  cluster_name = "example"
  iam_role_arn = "arn:aws:iam::111122223333:role/example"
  node_type = "dax.r5.large"
  replication_factor = 3
  server_side_encryption {
    enabled = false
  }
}

# MOOLE_CR_AWS_47 | 2/5 | omitted
# Expected FAIL for the target rule
resource "aws_dax_cluster" "subject_47_2" {
  cluster_name = "example"
  iam_role_arn = "arn:aws:iam::111122223333:role/example"
  node_type = "dax.r5.large"
  replication_factor = 3
}

# MOOLE_CR_AWS_47 | 3/5 | local disabled
# Expected FAIL for the target rule
locals {
  example_47_3 = false
}

resource "aws_dax_cluster" "subject_47_3" {
  cluster_name = "example"
  iam_role_arn = "arn:aws:iam::111122223333:role/example"
  node_type = "dax.r5.large"
  replication_factor = 3
  server_side_encryption {
    enabled = local.example_47_3
  }
}

# MOOLE_CR_AWS_47 | 4/5 | disabled single instance
# Expected FAIL for the target rule
resource "aws_dax_cluster" "subject_47_4" {
  count = 1
  cluster_name = "example"
  iam_role_arn = "arn:aws:iam::111122223333:role/example"
  node_type = "dax.r5.large"
  replication_factor = 3
  server_side_encryption {
    enabled = false
  }
}

# MOOLE_CR_AWS_47 | 5/5 | omitted keyed instance
# Expected FAIL for the target rule
resource "aws_dax_cluster" "subject_47_5" {
  for_each = { primary = true }
  cluster_name = "example"
  iam_role_arn = "arn:aws:iam::111122223333:role/example"
  node_type = "dax.r5.large"
  replication_factor = 3
}

# MOOLE_CR_AWS_239 | 1/5 | noncompliant
# Expected FAIL for the target rule
resource "aws_dax_cluster" "subject_239_1" {
  cluster_name = "example"
  iam_role_arn = "arn:aws:iam::111122223333:role/example"
  node_type = "dax.r5.large"
  replication_factor = 3
  cluster_endpoint_encryption_type = "NONE"
}

# MOOLE_CR_AWS_239 | 2/5 | omitted
# Expected FAIL for the target rule
resource "aws_dax_cluster" "subject_239_2" {
  cluster_name = "example"
  iam_role_arn = "arn:aws:iam::111122223333:role/example"
  node_type = "dax.r5.large"
  replication_factor = 3
}

# MOOLE_CR_AWS_239 | 3/5 | local noncompliant
# Expected FAIL for the target rule
locals {
  example_239_3 = "NONE"
}

resource "aws_dax_cluster" "subject_239_3" {
  cluster_name = "example"
  iam_role_arn = "arn:aws:iam::111122223333:role/example"
  node_type = "dax.r5.large"
  replication_factor = 3
  cluster_endpoint_encryption_type = local.example_239_3
}

# MOOLE_CR_AWS_239 | 4/5 | noncompliant single instance
# Expected FAIL for the target rule
resource "aws_dax_cluster" "subject_239_4" {
  count = 1
  cluster_name = "example"
  iam_role_arn = "arn:aws:iam::111122223333:role/example"
  node_type = "dax.r5.large"
  replication_factor = 3
  cluster_endpoint_encryption_type = "NONE"
}

# MOOLE_CR_AWS_239 | 5/5 | omitted keyed instance
# Expected FAIL for the target rule
resource "aws_dax_cluster" "subject_239_5" {
  for_each = { primary = true }
  cluster_name = "example"
  iam_role_arn = "arn:aws:iam::111122223333:role/example"
  node_type = "dax.r5.large"
  replication_factor = 3
}

# MOOLE_CR_AWS_302 | 1/5 | public
# Expected FAIL for the target rule
resource "aws_db_snapshot" "subject_302_1" {
  db_instance_identifier = "example"
  db_snapshot_identifier = "example-snapshot"
  shared_accounts = ["all"]
}

# MOOLE_CR_AWS_302 | 2/5 | mixed
# Expected FAIL for the target rule
resource "aws_db_snapshot" "subject_302_2" {
  db_instance_identifier = "example"
  db_snapshot_identifier = "example-snapshot"
  shared_accounts = ["111122223333", "all"]
}

# MOOLE_CR_AWS_302 | 3/5 | public single instance
# Expected FAIL for the target rule
resource "aws_db_snapshot" "subject_302_3" {
  count = 1
  db_instance_identifier = "example"
  db_snapshot_identifier = "example-snapshot"
  shared_accounts = ["all"]
}

# MOOLE_CR_AWS_302 | 4/5 | mixed keyed instance
# Expected FAIL for the target rule
resource "aws_db_snapshot" "subject_302_4" {
  for_each = { primary = true }
  db_instance_identifier = "example"
  db_snapshot_identifier = "example-snapshot"
  shared_accounts = ["111122223333", "all"]
}

# MOOLE_CR_AWS_302 | 5/5 | public conditional instance
# Expected FAIL for the target rule
resource "aws_db_snapshot" "subject_302_5" {
  count = true ? 1 : 0
  db_instance_identifier = "example"
  db_snapshot_identifier = "example-snapshot"
  shared_accounts = ["all"]
}

# MOOLE2_CR_AWS_49 | 1/5 | none
# Expected FAIL for the target rule
resource "aws_dms_endpoint" "subject_v49_1" {
  engine_name = "postgres"
  endpoint_id = "example"
  endpoint_type = "source"
  ssl_mode = "none"
}

# MOOLE2_CR_AWS_49 | 2/5 | omitted
# Expected FAIL for the target rule
resource "aws_dms_endpoint" "subject_v49_2" {
  engine_name = "postgres"
  endpoint_id = "example"
  endpoint_type = "source"
}

# MOOLE2_CR_AWS_49 | 3/5 | none single instance
# Expected FAIL for the target rule
resource "aws_dms_endpoint" "subject_v49_3" {
  count = 1
  engine_name = "postgres"
  endpoint_id = "example"
  endpoint_type = "source"
  ssl_mode = "none"
}

# MOOLE2_CR_AWS_49 | 4/5 | omitted keyed instance
# Expected FAIL for the target rule
resource "aws_dms_endpoint" "subject_v49_4" {
  for_each = { primary = true }
  engine_name = "postgres"
  endpoint_id = "example"
  endpoint_type = "source"
}

# MOOLE2_CR_AWS_49 | 5/5 | none conditional instance
# Expected FAIL for the target rule
resource "aws_dms_endpoint" "subject_v49_5" {
  count = true ? 1 : 0
  engine_name = "postgres"
  endpoint_id = "example"
  endpoint_type = "source"
  ssl_mode = "none"
}

# MOOLE_CR_AWS_89 | 1/5 | enabled
# Expected FAIL for the target rule
resource "aws_dms_replication_instance" "subject_89_1" {
  replication_instance_class = "dms.t3.medium"
  replication_instance_id = "example"
  publicly_accessible = true
}

# MOOLE_CR_AWS_89 | 2/5 | local enabled
# Expected FAIL for the target rule
locals {
  example_89_2 = true
}

resource "aws_dms_replication_instance" "subject_89_2" {
  replication_instance_class = "dms.t3.medium"
  replication_instance_id = "example"
  publicly_accessible = local.example_89_2
}

# MOOLE_CR_AWS_89 | 3/5 | enabled single instance
# Expected FAIL for the target rule
resource "aws_dms_replication_instance" "subject_89_3" {
  count = 1
  replication_instance_class = "dms.t3.medium"
  replication_instance_id = "example"
  publicly_accessible = true
}

# MOOLE_CR_AWS_89 | 4/5 | local enabled keyed instance
# Expected FAIL for the target rule
locals {
  example_89_4 = true
}

resource "aws_dms_replication_instance" "subject_89_4" {
  for_each = { primary = true }
  replication_instance_class = "dms.t3.medium"
  replication_instance_id = "example"
  publicly_accessible = local.example_89_4
}

# MOOLE_CR_AWS_89 | 5/5 | enabled conditional instance
# Expected FAIL for the target rule
resource "aws_dms_replication_instance" "subject_89_5" {
  count = true ? 1 : 0
  replication_instance_class = "dms.t3.medium"
  replication_instance_id = "example"
  publicly_accessible = true
}

# MOOLE_CR_AWS_104 | 1/5 | disabled
# Expected FAIL for the target rule
resource "aws_docdb_cluster_parameter_group" "subject_104_1" {
  family = "docdb5.0"
  name = "example"
  parameter {
    name = "audit_logs"
    value = "disabled"
  }
}

# MOOLE_CR_AWS_104 | 2/5 | missing
# Expected FAIL for the target rule
resource "aws_docdb_cluster_parameter_group" "subject_104_2" {
  family = "docdb5.0"
  name = "example"
}

# MOOLE_CR_AWS_104 | 3/5 | disabled single instance
# Expected FAIL for the target rule
resource "aws_docdb_cluster_parameter_group" "subject_104_3" {
  count = 1
  family = "docdb5.0"
  name = "example"
  parameter {
    name = "audit_logs"
    value = "disabled"
  }
}

# MOOLE_CR_AWS_104 | 4/5 | missing keyed instance
# Expected FAIL for the target rule
resource "aws_docdb_cluster_parameter_group" "subject_104_4" {
  for_each = { primary = true }
  family = "docdb5.0"
  name = "example"
}

# MOOLE_CR_AWS_104 | 5/5 | disabled conditional instance
# Expected FAIL for the target rule
resource "aws_docdb_cluster_parameter_group" "subject_104_5" {
  count = true ? 1 : 0
  family = "docdb5.0"
  name = "example"
  parameter {
    name = "audit_logs"
    value = "disabled"
  }
}

# MOOLE_CR_AWS_292 | 1/5 | disabled
# Expected FAIL for the target rule
resource "aws_docdb_global_cluster" "subject_292_1" {
  global_cluster_identifier = "example"
  engine = "docdb"
  storage_encrypted = false
}

# MOOLE_CR_AWS_292 | 2/5 | omitted
# Expected FAIL for the target rule
resource "aws_docdb_global_cluster" "subject_292_2" {
  global_cluster_identifier = "example"
  engine = "docdb"
}

# MOOLE_CR_AWS_292 | 3/5 | local disabled
# Expected FAIL for the target rule
locals {
  example_292_3 = false
}

resource "aws_docdb_global_cluster" "subject_292_3" {
  global_cluster_identifier = "example"
  engine = "docdb"
  storage_encrypted = local.example_292_3
}

# MOOLE_CR_AWS_292 | 4/5 | disabled single instance
# Expected FAIL for the target rule
resource "aws_docdb_global_cluster" "subject_292_4" {
  count = 1
  global_cluster_identifier = "example"
  engine = "docdb"
  storage_encrypted = false
}

# MOOLE_CR_AWS_292 | 5/5 | omitted keyed instance
# Expected FAIL for the target rule
resource "aws_docdb_global_cluster" "subject_292_5" {
  for_each = { primary = true }
  global_cluster_identifier = "example"
  engine = "docdb"
}

# MOOLE_CR_AWS_85 | 1/5 | empty
# Expected FAIL for the target rule
resource "aws_docdb_cluster" "subject_85_1" {
  cluster_identifier = "example"
  engine = "docdb"
  enabled_cloudwatch_logs_exports = []
}

# MOOLE_CR_AWS_85 | 2/5 | omitted
# Expected FAIL for the target rule
resource "aws_docdb_cluster" "subject_85_2" {
  cluster_identifier = "example"
  engine = "docdb"
}

# MOOLE_CR_AWS_85 | 3/5 | empty single instance
# Expected FAIL for the target rule
resource "aws_docdb_cluster" "subject_85_3" {
  count = 1
  cluster_identifier = "example"
  engine = "docdb"
  enabled_cloudwatch_logs_exports = []
}

# MOOLE_CR_AWS_85 | 4/5 | omitted keyed instance
# Expected FAIL for the target rule
resource "aws_docdb_cluster" "subject_85_4" {
  for_each = { primary = true }
  cluster_identifier = "example"
  engine = "docdb"
}

# MOOLE_CR_AWS_85 | 5/5 | empty conditional instance
# Expected FAIL for the target rule
resource "aws_docdb_cluster" "subject_85_5" {
  count = true ? 1 : 0
  cluster_identifier = "example"
  engine = "docdb"
  enabled_cloudwatch_logs_exports = []
}

# MOOLE_CR_AWS_74 | 1/5 | disabled
# Expected FAIL for the target rule
resource "aws_docdb_cluster" "subject_74_1" {
  cluster_identifier = "example"
  engine = "docdb"
  storage_encrypted = false
}

# MOOLE_CR_AWS_74 | 2/5 | omitted
# Expected FAIL for the target rule
resource "aws_docdb_cluster" "subject_74_2" {
  cluster_identifier = "example"
  engine = "docdb"
}

# MOOLE_CR_AWS_74 | 3/5 | local disabled
# Expected FAIL for the target rule
locals {
  example_74_3 = false
}

resource "aws_docdb_cluster" "subject_74_3" {
  cluster_identifier = "example"
  engine = "docdb"
  storage_encrypted = local.example_74_3
}

# MOOLE_CR_AWS_74 | 4/5 | disabled single instance
# Expected FAIL for the target rule
resource "aws_docdb_cluster" "subject_74_4" {
  count = 1
  cluster_identifier = "example"
  engine = "docdb"
  storage_encrypted = false
}

# MOOLE_CR_AWS_74 | 5/5 | omitted keyed instance
# Expected FAIL for the target rule
resource "aws_docdb_cluster" "subject_74_5" {
  for_each = { primary = true }
  cluster_identifier = "example"
  engine = "docdb"
}

# MOOLE_CR_AWS_90 | 1/5 | disabled
# Expected FAIL for the target rule
resource "aws_docdb_cluster_parameter_group" "subject_90_1" {
  family = "docdb5.0"
  name = "example"
  parameter {
    name = "tls"
    value = "disabled"
  }
}

# MOOLE_CR_AWS_90 | 2/5 | local disabled
# Expected FAIL for the target rule
locals {
  example_90_2 = "disabled"
}

resource "aws_docdb_cluster_parameter_group" "subject_90_2" {
  family = "docdb5.0"
  name = "example"
  parameter {
    name = "tls"
    value = local.example_90_2
  }
}

# MOOLE_CR_AWS_90 | 3/5 | disabled single instance
# Expected FAIL for the target rule
resource "aws_docdb_cluster_parameter_group" "subject_90_3" {
  count = 1
  family = "docdb5.0"
  name = "example"
  parameter {
    name = "tls"
    value = "disabled"
  }
}

# MOOLE_CR_AWS_90 | 4/5 | local disabled keyed instance
# Expected FAIL for the target rule
locals {
  example_90_4 = "disabled"
}

resource "aws_docdb_cluster_parameter_group" "subject_90_4" {
  for_each = { primary = true }
  family = "docdb5.0"
  name = "example"
  parameter {
    name = "tls"
    value = local.example_90_4
  }
}

# MOOLE_CR_AWS_90 | 5/5 | disabled conditional instance
# Expected FAIL for the target rule
resource "aws_docdb_cluster_parameter_group" "subject_90_5" {
  count = true ? 1 : 0
  family = "docdb5.0"
  name = "example"
  parameter {
    name = "tls"
    value = "disabled"
  }
}

# MOOLE_CR_AWS_31 | 1/5 | absent
# Expected FAIL for the target rule
resource "aws_elasticache_replication_group" "subject_31_1" {
  replication_group_id = "sample"
  description = "test"
  engine = "redis"
  engine_version = "7.1"
  node_type = "cache.t3.small"
  transit_encryption_enabled = true
}

# MOOLE_CR_AWS_31 | 2/5 | empty
# Expected FAIL for the target rule
resource "aws_elasticache_replication_group" "subject_31_2" {
  replication_group_id = "sample"
  description = "test"
  engine = "redis"
  engine_version = "7.1"
  node_type = "cache.t3.small"
  transit_encryption_enabled = true
  auth_token = ""
}

# MOOLE_CR_AWS_31 | 3/5 | local empty
# Expected FAIL for the target rule
locals {
  example_31_3 = ""
}

resource "aws_elasticache_replication_group" "subject_31_3" {
  replication_group_id = "sample"
  description = "test"
  engine = "redis"
  engine_version = "7.1"
  node_type = "cache.t3.small"
  transit_encryption_enabled = true
  auth_token = local.example_31_3
}

# MOOLE_CR_AWS_31 | 4/5 | absent single instance
# Expected FAIL for the target rule
resource "aws_elasticache_replication_group" "subject_31_4" {
  count = 1
  replication_group_id = "sample"
  description = "test"
  engine = "redis"
  engine_version = "7.1"
  node_type = "cache.t3.small"
  transit_encryption_enabled = true
}

# MOOLE_CR_AWS_31 | 5/5 | empty keyed instance
# Expected FAIL for the target rule
resource "aws_elasticache_replication_group" "subject_31_5" {
  for_each = { primary = true }
  replication_group_id = "sample"
  description = "test"
  engine = "redis"
  engine_version = "7.1"
  node_type = "cache.t3.small"
  transit_encryption_enabled = true
  auth_token = ""
}

# MOOLE_CR_AWS_29 | 1/5 | disabled
# Expected FAIL for the target rule
resource "aws_elasticache_replication_group" "subject_29_1" {
  replication_group_id = "sample"
  description = "test"
  engine = "redis"
  engine_version = "7.1"
  node_type = "cache.t3.small"
  at_rest_encryption_enabled = false
}

# MOOLE_CR_AWS_29 | 2/5 | omitted
# Expected FAIL for the target rule
resource "aws_elasticache_replication_group" "subject_29_2" {
  replication_group_id = "sample"
  description = "test"
  engine = "redis"
  engine_version = "7.1"
  node_type = "cache.t3.small"
}

# MOOLE_CR_AWS_29 | 3/5 | local disabled
# Expected FAIL for the target rule
locals {
  example_29_3 = false
}

resource "aws_elasticache_replication_group" "subject_29_3" {
  replication_group_id = "sample"
  description = "test"
  engine = "redis"
  engine_version = "7.1"
  node_type = "cache.t3.small"
  at_rest_encryption_enabled = local.example_29_3
}

# MOOLE_CR_AWS_29 | 4/5 | disabled single instance
# Expected FAIL for the target rule
resource "aws_elasticache_replication_group" "subject_29_4" {
  count = 1
  replication_group_id = "sample"
  description = "test"
  engine = "redis"
  engine_version = "7.1"
  node_type = "cache.t3.small"
  at_rest_encryption_enabled = false
}

# MOOLE_CR_AWS_29 | 5/5 | omitted keyed instance
# Expected FAIL for the target rule
resource "aws_elasticache_replication_group" "subject_29_5" {
  for_each = { primary = true }
  replication_group_id = "sample"
  description = "test"
  engine = "redis"
  engine_version = "7.1"
  node_type = "cache.t3.small"
}

# MOOLE_CR_AWS_30 | 1/5 | disabled
# Expected FAIL for the target rule
resource "aws_elasticache_replication_group" "subject_30_1" {
  replication_group_id = "sample"
  description = "test"
  engine = "redis"
  engine_version = "7.1"
  node_type = "cache.t3.small"
  transit_encryption_enabled = false
}

# MOOLE_CR_AWS_30 | 2/5 | omitted
# Expected FAIL for the target rule
resource "aws_elasticache_replication_group" "subject_30_2" {
  replication_group_id = "sample"
  description = "test"
  engine = "redis"
  engine_version = "7.1"
  node_type = "cache.t3.small"
}

# MOOLE_CR_AWS_30 | 3/5 | local disabled
# Expected FAIL for the target rule
locals {
  example_30_3 = false
}

resource "aws_elasticache_replication_group" "subject_30_3" {
  replication_group_id = "sample"
  description = "test"
  engine = "redis"
  engine_version = "7.1"
  node_type = "cache.t3.small"
  transit_encryption_enabled = local.example_30_3
}

# MOOLE_CR_AWS_30 | 4/5 | disabled single instance
# Expected FAIL for the target rule
resource "aws_elasticache_replication_group" "subject_30_4" {
  count = 1
  replication_group_id = "sample"
  description = "test"
  engine = "redis"
  engine_version = "7.1"
  node_type = "cache.t3.small"
  transit_encryption_enabled = false
}

# MOOLE_CR_AWS_30 | 5/5 | omitted keyed instance
# Expected FAIL for the target rule
resource "aws_elasticache_replication_group" "subject_30_5" {
  for_each = { primary = true }
  replication_group_id = "sample"
  description = "test"
  engine = "redis"
  engine_version = "7.1"
  node_type = "cache.t3.small"
}

# MOOLE_CR_AWS_102 | 1/5 | enabled
# Expected FAIL for the target rule
resource "aws_neptune_cluster_instance" "subject_102_1" {
  cluster_identifier = "example"
  instance_class = "db.r5.large"
  publicly_accessible = true
}

# MOOLE_CR_AWS_102 | 2/5 | local enabled
# Expected FAIL for the target rule
locals {
  example_102_2 = true
}

resource "aws_neptune_cluster_instance" "subject_102_2" {
  cluster_identifier = "example"
  instance_class = "db.r5.large"
  publicly_accessible = local.example_102_2
}

# MOOLE_CR_AWS_102 | 3/5 | enabled single instance
# Expected FAIL for the target rule
resource "aws_neptune_cluster_instance" "subject_102_3" {
  count = 1
  cluster_identifier = "example"
  instance_class = "db.r5.large"
  publicly_accessible = true
}

# MOOLE_CR_AWS_102 | 4/5 | local enabled keyed instance
# Expected FAIL for the target rule
locals {
  example_102_4 = true
}

resource "aws_neptune_cluster_instance" "subject_102_4" {
  for_each = { primary = true }
  cluster_identifier = "example"
  instance_class = "db.r5.large"
  publicly_accessible = local.example_102_4
}

# MOOLE_CR_AWS_102 | 5/5 | enabled conditional instance
# Expected FAIL for the target rule
resource "aws_neptune_cluster_instance" "subject_102_5" {
  count = true ? 1 : 0
  cluster_identifier = "example"
  instance_class = "db.r5.large"
  publicly_accessible = true
}

# MOOLE_CR_AWS_101 | 1/5 | disabled
# Expected FAIL for the target rule
resource "aws_neptune_cluster_parameter_group" "audit_101_1" {
  name = "pg-101-1"
  family = "neptune1.3"
  parameter {
    name = "neptune_enable_audit_log"
    value = "0"
  }
}

resource "aws_neptune_cluster" "subject_101_1" {
  cluster_identifier = "example"
  engine = "neptune"
  neptune_cluster_parameter_group_name = aws_neptune_cluster_parameter_group.audit_101_1.name
}

# MOOLE_CR_AWS_101 | 2/5 | default
# Expected FAIL for the target rule
resource "aws_neptune_cluster_parameter_group" "audit_101_2" {
  name = "pg-101-2"
  family = "neptune1.3"
}

resource "aws_neptune_cluster" "subject_101_2" {
  cluster_identifier = "example"
  engine = "neptune"
  neptune_cluster_parameter_group_name = aws_neptune_cluster_parameter_group.audit_101_2.name
}

# MOOLE_CR_AWS_101 | 3/5 | implicit group
# Expected FAIL for the target rule
resource "aws_neptune_cluster" "subject_101_3" {
  cluster_identifier = "example"
  engine = "neptune"
}

# MOOLE_CR_AWS_101 | 4/5 | disabled single instance
# Expected FAIL for the target rule
resource "aws_neptune_cluster_parameter_group" "audit_101_4" {
  name = "pg-101-4"
  family = "neptune1.3"
  parameter {
    name = "neptune_enable_audit_log"
    value = "0"
  }
}

resource "aws_neptune_cluster" "subject_101_4" {
  count = 1
  cluster_identifier = "example"
  engine = "neptune"
  neptune_cluster_parameter_group_name = aws_neptune_cluster_parameter_group.audit_101_4.name
}

# MOOLE_CR_AWS_101 | 5/5 | default keyed instance
# Expected FAIL for the target rule
resource "aws_neptune_cluster_parameter_group" "audit_101_5" {
  name = "pg-101-5"
  family = "neptune1.3"
}

resource "aws_neptune_cluster" "subject_101_5" {
  for_each = { primary = true }
  cluster_identifier = "example"
  engine = "neptune"
  neptune_cluster_parameter_group_name = aws_neptune_cluster_parameter_group.audit_101_5.name
}

# MOOLE_CR_AWS_44 | 1/5 | disabled
# Expected FAIL for the target rule
resource "aws_neptune_cluster" "subject_44_1" {
  cluster_identifier = "example"
  engine = "neptune"
  storage_encrypted = false
}

# MOOLE_CR_AWS_44 | 2/5 | omitted
# Expected FAIL for the target rule
resource "aws_neptune_cluster" "subject_44_2" {
  cluster_identifier = "example"
  engine = "neptune"
}

# MOOLE_CR_AWS_44 | 3/5 | local disabled
# Expected FAIL for the target rule
locals {
  example_44_3 = false
}

resource "aws_neptune_cluster" "subject_44_3" {
  cluster_identifier = "example"
  engine = "neptune"
  storage_encrypted = local.example_44_3
}

# MOOLE_CR_AWS_44 | 4/5 | disabled single instance
# Expected FAIL for the target rule
resource "aws_neptune_cluster" "subject_44_4" {
  count = 1
  cluster_identifier = "example"
  engine = "neptune"
  storage_encrypted = false
}

# MOOLE_CR_AWS_44 | 5/5 | omitted keyed instance
# Expected FAIL for the target rule
resource "aws_neptune_cluster" "subject_44_5" {
  for_each = { primary = true }
  cluster_identifier = "example"
  engine = "neptune"
}

# MOOLE_CR_AWS_359 | 1/5 | disabled
# Expected FAIL for the target rule
resource "aws_neptune_cluster" "subject_359_1" {
  cluster_identifier = "example"
  engine = "neptune"
  iam_database_authentication_enabled = false
}

# MOOLE_CR_AWS_359 | 2/5 | omitted
# Expected FAIL for the target rule
resource "aws_neptune_cluster" "subject_359_2" {
  cluster_identifier = "example"
  engine = "neptune"
}

# MOOLE_CR_AWS_359 | 3/5 | local disabled
# Expected FAIL for the target rule
locals {
  example_359_3 = false
}

resource "aws_neptune_cluster" "subject_359_3" {
  cluster_identifier = "example"
  engine = "neptune"
  iam_database_authentication_enabled = local.example_359_3
}

# MOOLE_CR_AWS_359 | 4/5 | disabled single instance
# Expected FAIL for the target rule
resource "aws_neptune_cluster" "subject_359_4" {
  count = 1
  cluster_identifier = "example"
  engine = "neptune"
  iam_database_authentication_enabled = false
}

# MOOLE_CR_AWS_359 | 5/5 | omitted keyed instance
# Expected FAIL for the target rule
resource "aws_neptune_cluster" "subject_359_5" {
  for_each = { primary = true }
  cluster_identifier = "example"
  engine = "neptune"
}

# MOOLE_CR_AWS_105 | 1/5 | legacy default
# Expected FAIL for the target rule
resource "aws_redshift_parameter_group" "subject_105_1" {
  name = "example"
  family = "redshift-1.0"
}

# MOOLE_CR_AWS_105 | 2/5 | explicit false
# Expected FAIL for the target rule
resource "aws_redshift_parameter_group" "subject_105_2" {
  name = "example"
  family = "redshift-2.0"
  parameter {
    name = "require_ssl"
    value = "false"
  }
}

# MOOLE_CR_AWS_105 | 3/5 | legacy default single instance
# Expected FAIL for the target rule
resource "aws_redshift_parameter_group" "subject_105_3" {
  count = 1
  name = "example"
  family = "redshift-1.0"
}

# MOOLE_CR_AWS_105 | 4/5 | explicit false keyed instance
# Expected FAIL for the target rule
resource "aws_redshift_parameter_group" "subject_105_4" {
  for_each = { primary = true }
  name = "example"
  family = "redshift-2.0"
  parameter {
    name = "require_ssl"
    value = "false"
  }
}

# MOOLE_CR_AWS_105 | 5/5 | legacy default conditional instance
# Expected FAIL for the target rule
resource "aws_redshift_parameter_group" "subject_105_5" {
  count = true ? 1 : 0
  name = "example"
  family = "redshift-1.0"
}

# MOOLE_CR_AWS_71 | 1/5 | missing
# Expected FAIL for the target rule
resource "aws_redshift_cluster" "subject_71_1" {
  cluster_identifier = "example"
  node_type = "ra3.xlplus"
  cluster_type = "single-node"
}

# MOOLE_CR_AWS_71 | 2/5 | disabled
# Expected FAIL for the target rule
resource "aws_redshift_cluster" "subject_71_2" {
  cluster_identifier = "example"
  node_type = "ra3.xlplus"
  cluster_type = "single-node"
  logging {
    enable = false
    bucket_name = "example-fixture-bucket"
  }
}

# MOOLE_CR_AWS_71 | 3/5 | missing single instance
# Expected FAIL for the target rule
resource "aws_redshift_cluster" "subject_71_3" {
  count = 1
  cluster_identifier = "example"
  node_type = "ra3.xlplus"
  cluster_type = "single-node"
}

# MOOLE_CR_AWS_71 | 4/5 | disabled keyed instance
# Expected FAIL for the target rule
resource "aws_redshift_cluster" "subject_71_4" {
  for_each = { primary = true }
  cluster_identifier = "example"
  node_type = "ra3.xlplus"
  cluster_type = "single-node"
  logging {
    enable = false
    bucket_name = "example-fixture-bucket"
  }
}

# MOOLE_CR_AWS_71 | 5/5 | missing conditional instance
# Expected FAIL for the target rule
resource "aws_redshift_cluster" "subject_71_5" {
  count = true ? 1 : 0
  cluster_identifier = "example"
  node_type = "ra3.xlplus"
  cluster_type = "single-node"
}

# MOOLE_CR_AWS_87 | 1/5 | enabled
# Expected FAIL for the target rule
resource "aws_redshift_cluster" "subject_87_1" {
  cluster_identifier = "example"
  node_type = "ra3.xlplus"
  cluster_type = "single-node"
  publicly_accessible = true
}

# MOOLE_CR_AWS_87 | 2/5 | local enabled
# Expected FAIL for the target rule
locals {
  example_87_2 = true
}

resource "aws_redshift_cluster" "subject_87_2" {
  cluster_identifier = "example"
  node_type = "ra3.xlplus"
  cluster_type = "single-node"
  publicly_accessible = local.example_87_2
}

# MOOLE_CR_AWS_87 | 3/5 | enabled single instance
# Expected FAIL for the target rule
resource "aws_redshift_cluster" "subject_87_3" {
  count = 1
  cluster_identifier = "example"
  node_type = "ra3.xlplus"
  cluster_type = "single-node"
  publicly_accessible = true
}

# MOOLE_CR_AWS_87 | 4/5 | local enabled keyed instance
# Expected FAIL for the target rule
locals {
  example_87_4 = true
}

resource "aws_redshift_cluster" "subject_87_4" {
  for_each = { primary = true }
  cluster_identifier = "example"
  node_type = "ra3.xlplus"
  cluster_type = "single-node"
  publicly_accessible = local.example_87_4
}

# MOOLE_CR_AWS_87 | 5/5 | enabled conditional instance
# Expected FAIL for the target rule
resource "aws_redshift_cluster" "subject_87_5" {
  count = true ? 1 : 0
  cluster_identifier = "example"
  node_type = "ra3.xlplus"
  cluster_type = "single-node"
  publicly_accessible = true
}

# MOOLE_CR_AWS_377 | 1/5 | disabled
# Expected FAIL for the target rule
resource "aws_route53domains_registered_domain" "subject_377_1" {
  domain_name = "example.com"
  transfer_lock = false
}

# MOOLE_CR_AWS_377 | 2/5 | local disabled
# Expected FAIL for the target rule
locals {
  example_377_2 = false
}

resource "aws_route53domains_registered_domain" "subject_377_2" {
  domain_name = "example.com"
  transfer_lock = local.example_377_2
}

# MOOLE_CR_AWS_377 | 3/5 | disabled single instance
# Expected FAIL for the target rule
resource "aws_route53domains_registered_domain" "subject_377_3" {
  count = 1
  domain_name = "example.com"
  transfer_lock = false
}

# MOOLE_CR_AWS_377 | 4/5 | local disabled keyed instance
# Expected FAIL for the target rule
locals {
  example_377_4 = false
}

resource "aws_route53domains_registered_domain" "subject_377_4" {
  for_each = { primary = true }
  domain_name = "example.com"
  transfer_lock = local.example_377_4
}

# MOOLE_CR_AWS_377 | 5/5 | disabled conditional instance
# Expected FAIL for the target rule
resource "aws_route53domains_registered_domain" "subject_377_5" {
  count = true ? 1 : 0
  domain_name = "example.com"
  transfer_lock = false
}

# MOOLE2_CR_AWS_39 | 1/5 | public
# Expected FAIL for the target rule
resource "aws_route53_zone" "subject_v39_1" {
  name = "zone1.example.org"
}

# MOOLE2_CR_AWS_39 | 2/5 | public single instance
# Expected FAIL for the target rule
resource "aws_route53_zone" "subject_v39_2" {
  count = 1
  name = "zone2.example.org"
}

# MOOLE2_CR_AWS_39 | 3/5 | public keyed instance
# Expected FAIL for the target rule
resource "aws_route53_zone" "subject_v39_3" {
  for_each = { primary = true }
  name = "zone3.example.org"
}

# MOOLE2_CR_AWS_39 | 4/5 | public conditional instance
# Expected FAIL for the target rule
resource "aws_route53_zone" "subject_v39_4" {
  count = true ? 1 : 0
  name = "zone4.example.org"
}

# MOOLE2_CR_AWS_39 | 5/5 | public set instance
# Expected FAIL for the target rule
resource "aws_route53_zone" "subject_v39_5" {
  for_each = toset(["primary"])
  name = "zone5.example.org"
}
