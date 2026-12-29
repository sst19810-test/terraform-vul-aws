# Static tests for Moole Terraform AWS rules. Do not apply.

# MOOLE_CR_AWS_220 | 1/5 | disabled
# Expected FAIL for the target rule
resource "aws_cloudsearch_domain" "subject_220_1" {
  name = "example"
  endpoint_options {
    enforce_https = false
  }
}

# MOOLE_CR_AWS_220 | 2/5 | omitted
# Expected FAIL for the target rule
resource "aws_cloudsearch_domain" "subject_220_2" {
  name = "example"
}

# MOOLE_CR_AWS_220 | 3/5 | local disabled
# Expected FAIL for the target rule
locals {
  example_220_3 = false
}

resource "aws_cloudsearch_domain" "subject_220_3" {
  name = "example"
  endpoint_options {
    enforce_https = local.example_220_3
  }
}

# MOOLE_CR_AWS_220 | 4/5 | disabled single instance
# Expected FAIL for the target rule
resource "aws_cloudsearch_domain" "subject_220_4" {
  count = 1
  name = "example"
  endpoint_options {
    enforce_https = false
  }
}

# MOOLE_CR_AWS_220 | 5/5 | omitted keyed instance
# Expected FAIL for the target rule
resource "aws_cloudsearch_domain" "subject_220_5" {
  for_each = { primary = true }
  name = "example"
}

# MOOLE_CR_AWS_218 | 1/5 | noncompliant
# Expected FAIL for the target rule
resource "aws_cloudsearch_domain" "subject_218_1" {
  name = "example"
  endpoint_options {
    tls_security_policy = "Policy-Min-TLS-1-0-2019-07"
  }
}

# MOOLE_CR_AWS_218 | 2/5 | omitted
# Expected FAIL for the target rule
resource "aws_cloudsearch_domain" "subject_218_2" {
  name = "example"
}

# MOOLE_CR_AWS_218 | 3/5 | local noncompliant
# Expected FAIL for the target rule
locals {
  example_218_3 = "Policy-Min-TLS-1-0-2019-07"
}

resource "aws_cloudsearch_domain" "subject_218_3" {
  name = "example"
  endpoint_options {
    tls_security_policy = local.example_218_3
  }
}

# MOOLE_CR_AWS_218 | 4/5 | noncompliant single instance
# Expected FAIL for the target rule
resource "aws_cloudsearch_domain" "subject_218_4" {
  count = 1
  name = "example"
  endpoint_options {
    tls_security_policy = "Policy-Min-TLS-1-0-2019-07"
  }
}

# MOOLE_CR_AWS_218 | 5/5 | omitted keyed instance
# Expected FAIL for the target rule
resource "aws_cloudsearch_domain" "subject_218_5" {
  for_each = { primary = true }
  name = "example"
}

# MOOLE_CR_AWS_36 | 1/5 | disabled
# Expected FAIL for the target rule
resource "aws_cloudtrail" "subject_36_1" {
  name = "example"
  s3_bucket_name = "example-fixture-bucket"
  enable_log_file_validation = false
}

# MOOLE_CR_AWS_36 | 2/5 | omitted
# Expected FAIL for the target rule
resource "aws_cloudtrail" "subject_36_2" {
  name = "example"
  s3_bucket_name = "example-fixture-bucket"
}

# MOOLE_CR_AWS_36 | 3/5 | local disabled
# Expected FAIL for the target rule
locals {
  example_36_3 = false
}

resource "aws_cloudtrail" "subject_36_3" {
  name = "example"
  s3_bucket_name = "example-fixture-bucket"
  enable_log_file_validation = local.example_36_3
}

# MOOLE_CR_AWS_36 | 4/5 | disabled single instance
# Expected FAIL for the target rule
resource "aws_cloudtrail" "subject_36_4" {
  count = 1
  name = "example"
  s3_bucket_name = "example-fixture-bucket"
  enable_log_file_validation = false
}

# MOOLE_CR_AWS_36 | 5/5 | omitted keyed instance
# Expected FAIL for the target rule
resource "aws_cloudtrail" "subject_36_5" {
  for_each = { primary = true }
  name = "example"
  s3_bucket_name = "example-fixture-bucket"
}

# MOOLE_CR_AWS_366 | 1/5 | enabled
# Expected FAIL for the target rule
resource "aws_cognito_identity_pool" "subject_366_1" {
  identity_pool_name = "example"
  allow_unauthenticated_identities = true
}

# MOOLE_CR_AWS_366 | 2/5 | local enabled
# Expected FAIL for the target rule
locals {
  example_366_2 = true
}

resource "aws_cognito_identity_pool" "subject_366_2" {
  identity_pool_name = "example"
  allow_unauthenticated_identities = local.example_366_2
}

# MOOLE_CR_AWS_366 | 3/5 | enabled single instance
# Expected FAIL for the target rule
resource "aws_cognito_identity_pool" "subject_366_3" {
  count = 1
  identity_pool_name = "example"
  allow_unauthenticated_identities = true
}

# MOOLE_CR_AWS_366 | 4/5 | local enabled keyed instance
# Expected FAIL for the target rule
locals {
  example_366_4 = true
}

resource "aws_cognito_identity_pool" "subject_366_4" {
  for_each = { primary = true }
  identity_pool_name = "example"
  allow_unauthenticated_identities = local.example_366_4
}

# MOOLE_CR_AWS_366 | 5/5 | enabled conditional instance
# Expected FAIL for the target rule
resource "aws_cognito_identity_pool" "subject_366_5" {
  count = true ? 1 : 0
  identity_pool_name = "example"
  allow_unauthenticated_identities = true
}

# MOOLE_CR_AWS_295 | 1/5 | literal
# Expected FAIL for the target rule
resource "aws_datasync_location_object_storage" "subject_295_1" {
  bucket_name = "example-fixture-bucket"
  access_key = "example-identifier"
  server_hostname = "storage.example.org"
  agent_arns = ["arn:aws:datasync:us-east-1:111122223333:agent/agent-00000000000000000"]
  secret_key = "TEST_only_not_a_real_credential_29"
}

# MOOLE_CR_AWS_295 | 2/5 | local literal
# Expected FAIL for the target rule
locals {
  example_295_2 = "TEST_only_not_a_real_credential_29"
}

resource "aws_datasync_location_object_storage" "subject_295_2" {
  bucket_name = "example-fixture-bucket"
  access_key = "example-identifier"
  server_hostname = "storage.example.org"
  agent_arns = ["arn:aws:datasync:us-east-1:111122223333:agent/agent-00000000000000000"]
  secret_key = local.example_295_2
}

# MOOLE_CR_AWS_295 | 3/5 | literal single instance
# Expected FAIL for the target rule
resource "aws_datasync_location_object_storage" "subject_295_3" {
  count = 1
  bucket_name = "example-fixture-bucket"
  access_key = "example-identifier"
  server_hostname = "storage.example.org"
  agent_arns = ["arn:aws:datasync:us-east-1:111122223333:agent/agent-00000000000000000"]
  secret_key = "TEST_only_not_a_real_credential_29"
}

# MOOLE_CR_AWS_295 | 4/5 | local literal keyed instance
# Expected FAIL for the target rule
locals {
  example_295_4 = "TEST_only_not_a_real_credential_29"
}

resource "aws_datasync_location_object_storage" "subject_295_4" {
  for_each = { primary = true }
  bucket_name = "example-fixture-bucket"
  access_key = "example-identifier"
  server_hostname = "storage.example.org"
  agent_arns = ["arn:aws:datasync:us-east-1:111122223333:agent/agent-00000000000000000"]
  secret_key = local.example_295_4
}

# MOOLE_CR_AWS_295 | 5/5 | literal conditional instance
# Expected FAIL for the target rule
resource "aws_datasync_location_object_storage" "subject_295_5" {
  count = true ? 1 : 0
  bucket_name = "example-fixture-bucket"
  access_key = "example-identifier"
  server_hostname = "storage.example.org"
  agent_arns = ["arn:aws:datasync:us-east-1:111122223333:agent/agent-00000000000000000"]
  secret_key = "TEST_only_not_a_real_credential_29"
}

# MOOLE_CR_AWS_317 | 1/5 | omitted
# Expected FAIL for the target rule
resource "aws_opensearch_domain" "subject_317_1" {
  domain_name = "example"
  engine_version = "OpenSearch_2.11"
  cluster_config {
    instance_type = "m6g.large.search"
  }
  advanced_security_options {
    enabled = true
    internal_user_database_enabled = false
    master_user_options {
      master_user_arn = "arn:aws:iam::111122223333:role/example"
    }
  }
}

# MOOLE_CR_AWS_317 | 2/5 | disabled
# Expected FAIL for the target rule
resource "aws_opensearch_domain" "subject_317_2" {
  domain_name = "example"
  engine_version = "OpenSearch_2.11"
  cluster_config {
    instance_type = "m6g.large.search"
  }
  advanced_security_options {
    enabled = true
    internal_user_database_enabled = false
    master_user_options {
      master_user_arn = "arn:aws:iam::111122223333:role/example"
    }
  }
  log_publishing_options {
    log_type = "AUDIT_LOGS"
    enabled = false
    cloudwatch_log_group_arn = "arn:aws:logs:us-east-1:111122223333:log-group:example"
  }
}

# MOOLE_CR_AWS_317 | 3/5 | slow only
# Expected FAIL for the target rule
resource "aws_opensearch_domain" "subject_317_3" {
  domain_name = "example"
  engine_version = "OpenSearch_2.11"
  cluster_config {
    instance_type = "m6g.large.search"
  }
  advanced_security_options {
    enabled = true
    internal_user_database_enabled = false
    master_user_options {
      master_user_arn = "arn:aws:iam::111122223333:role/example"
    }
  }
  log_publishing_options {
    log_type = "INDEX_SLOW_LOGS"
    enabled = true
    cloudwatch_log_group_arn = "arn:aws:logs:us-east-1:111122223333:log-group:example"
  }
}

# MOOLE_CR_AWS_317 | 4/5 | omitted single instance
# Expected FAIL for the target rule
resource "aws_opensearch_domain" "subject_317_4" {
  count = 1
  domain_name = "example"
  engine_version = "OpenSearch_2.11"
  cluster_config {
    instance_type = "m6g.large.search"
  }
  advanced_security_options {
    enabled = true
    internal_user_database_enabled = false
    master_user_options {
      master_user_arn = "arn:aws:iam::111122223333:role/example"
    }
  }
}

# MOOLE_CR_AWS_317 | 5/5 | disabled keyed instance
# Expected FAIL for the target rule
resource "aws_opensearch_domain" "subject_317_5" {
  for_each = { primary = true }
  domain_name = "example"
  engine_version = "OpenSearch_2.11"
  cluster_config {
    instance_type = "m6g.large.search"
  }
  advanced_security_options {
    enabled = true
    internal_user_database_enabled = false
    master_user_options {
      master_user_arn = "arn:aws:iam::111122223333:role/example"
    }
  }
  log_publishing_options {
    log_type = "AUDIT_LOGS"
    enabled = false
    cloudwatch_log_group_arn = "arn:aws:logs:us-east-1:111122223333:log-group:example"
  }
}

# MOOLE_CR_AWS_5 | 1/5 | disabled
# Expected FAIL for the target rule
resource "aws_opensearch_domain" "subject_5_1" {
  domain_name = "example"
  engine_version = "OpenSearch_2.11"
  cluster_config {
    instance_type = "m6g.large.search"
  }
  encrypt_at_rest {
    enabled = false
  }
}

# MOOLE_CR_AWS_5 | 2/5 | omitted
# Expected FAIL for the target rule
resource "aws_opensearch_domain" "subject_5_2" {
  domain_name = "example"
  engine_version = "OpenSearch_2.11"
  cluster_config {
    instance_type = "m6g.large.search"
  }
}

# MOOLE_CR_AWS_5 | 3/5 | local disabled
# Expected FAIL for the target rule
locals {
  example_5_3 = false
}

resource "aws_opensearch_domain" "subject_5_3" {
  domain_name = "example"
  engine_version = "OpenSearch_2.11"
  cluster_config {
    instance_type = "m6g.large.search"
  }
  encrypt_at_rest {
    enabled = local.example_5_3
  }
}

# MOOLE_CR_AWS_5 | 4/5 | disabled single instance
# Expected FAIL for the target rule
resource "aws_opensearch_domain" "subject_5_4" {
  count = 1
  domain_name = "example"
  engine_version = "OpenSearch_2.11"
  cluster_config {
    instance_type = "m6g.large.search"
  }
  encrypt_at_rest {
    enabled = false
  }
}

# MOOLE_CR_AWS_5 | 5/5 | omitted keyed instance
# Expected FAIL for the target rule
resource "aws_opensearch_domain" "subject_5_5" {
  for_each = { primary = true }
  domain_name = "example"
  engine_version = "OpenSearch_2.11"
  cluster_config {
    instance_type = "m6g.large.search"
  }
}

# MOOLE_CR_AWS_6 | 1/5 | disabled
# Expected FAIL for the target rule
resource "aws_opensearch_domain" "subject_6_1" {
  domain_name = "example"
  engine_version = "OpenSearch_2.11"
  cluster_config {
    instance_type = "m6g.large.search"
  }
  node_to_node_encryption {
    enabled = false
  }
}

# MOOLE_CR_AWS_6 | 2/5 | omitted
# Expected FAIL for the target rule
resource "aws_opensearch_domain" "subject_6_2" {
  domain_name = "example"
  engine_version = "OpenSearch_2.11"
  cluster_config {
    instance_type = "m6g.large.search"
  }
}

# MOOLE_CR_AWS_6 | 3/5 | local disabled
# Expected FAIL for the target rule
locals {
  example_6_3 = false
}

resource "aws_opensearch_domain" "subject_6_3" {
  domain_name = "example"
  engine_version = "OpenSearch_2.11"
  cluster_config {
    instance_type = "m6g.large.search"
  }
  node_to_node_encryption {
    enabled = local.example_6_3
  }
}

# MOOLE_CR_AWS_6 | 4/5 | disabled single instance
# Expected FAIL for the target rule
resource "aws_opensearch_domain" "subject_6_4" {
  count = 1
  domain_name = "example"
  engine_version = "OpenSearch_2.11"
  cluster_config {
    instance_type = "m6g.large.search"
  }
  node_to_node_encryption {
    enabled = false
  }
}

# MOOLE_CR_AWS_6 | 5/5 | omitted keyed instance
# Expected FAIL for the target rule
resource "aws_opensearch_domain" "subject_6_5" {
  for_each = { primary = true }
  domain_name = "example"
  engine_version = "OpenSearch_2.11"
  cluster_config {
    instance_type = "m6g.large.search"
  }
}

# MOOLE_CR_AWS_228 | 1/5 | noncompliant
# Expected FAIL for the target rule
resource "aws_opensearch_domain" "subject_228_1" {
  domain_name = "example"
  engine_version = "OpenSearch_2.11"
  cluster_config {
    instance_type = "m6g.large.search"
  }
  domain_endpoint_options {
    tls_security_policy = "Policy-Min-TLS-1-0-2019-07"
  }
}

# MOOLE_CR_AWS_228 | 2/5 | omitted
# Expected FAIL for the target rule
resource "aws_opensearch_domain" "subject_228_2" {
  domain_name = "example"
  engine_version = "OpenSearch_2.11"
  cluster_config {
    instance_type = "m6g.large.search"
  }
}

# MOOLE_CR_AWS_228 | 3/5 | local noncompliant
# Expected FAIL for the target rule
locals {
  example_228_3 = "Policy-Min-TLS-1-0-2019-07"
}

resource "aws_opensearch_domain" "subject_228_3" {
  domain_name = "example"
  engine_version = "OpenSearch_2.11"
  cluster_config {
    instance_type = "m6g.large.search"
  }
  domain_endpoint_options {
    tls_security_policy = local.example_228_3
  }
}

# MOOLE_CR_AWS_228 | 4/5 | noncompliant single instance
# Expected FAIL for the target rule
resource "aws_opensearch_domain" "subject_228_4" {
  count = 1
  domain_name = "example"
  engine_version = "OpenSearch_2.11"
  cluster_config {
    instance_type = "m6g.large.search"
  }
  domain_endpoint_options {
    tls_security_policy = "Policy-Min-TLS-1-0-2019-07"
  }
}

# MOOLE_CR_AWS_228 | 5/5 | omitted keyed instance
# Expected FAIL for the target rule
resource "aws_opensearch_domain" "subject_228_5" {
  for_each = { primary = true }
  domain_name = "example"
  engine_version = "OpenSearch_2.11"
  cluster_config {
    instance_type = "m6g.large.search"
  }
}

# MOOLE_CR_AWS_83 | 1/5 | disabled
# Expected FAIL for the target rule
resource "aws_opensearch_domain" "subject_83_1" {
  domain_name = "example"
  engine_version = "OpenSearch_2.11"
  cluster_config {
    instance_type = "m6g.large.search"
  }
  domain_endpoint_options {
    enforce_https = false
  }
}

# MOOLE_CR_AWS_83 | 2/5 | omitted
# Expected FAIL for the target rule
resource "aws_opensearch_domain" "subject_83_2" {
  domain_name = "example"
  engine_version = "OpenSearch_2.11"
  cluster_config {
    instance_type = "m6g.large.search"
  }
}

# MOOLE_CR_AWS_83 | 3/5 | local disabled
# Expected FAIL for the target rule
locals {
  example_83_3 = false
}

resource "aws_opensearch_domain" "subject_83_3" {
  domain_name = "example"
  engine_version = "OpenSearch_2.11"
  cluster_config {
    instance_type = "m6g.large.search"
  }
  domain_endpoint_options {
    enforce_https = local.example_83_3
  }
}

# MOOLE_CR_AWS_83 | 4/5 | disabled single instance
# Expected FAIL for the target rule
resource "aws_opensearch_domain" "subject_83_4" {
  count = 1
  domain_name = "example"
  engine_version = "OpenSearch_2.11"
  cluster_config {
    instance_type = "m6g.large.search"
  }
  domain_endpoint_options {
    enforce_https = false
  }
}

# MOOLE_CR_AWS_83 | 5/5 | omitted keyed instance
# Expected FAIL for the target rule
resource "aws_opensearch_domain" "subject_83_5" {
  for_each = { primary = true }
  domain_name = "example"
  engine_version = "OpenSearch_2.11"
  cluster_config {
    instance_type = "m6g.large.search"
  }
}

# MOOLE_CR_AWS_84 | 1/5 | omitted
# Expected FAIL for the target rule
resource "aws_opensearch_domain" "subject_84_1" {
  domain_name = "example"
  engine_version = "OpenSearch_2.11"
  cluster_config {
    instance_type = "m6g.large.search"
  }
  advanced_security_options {
    enabled = true
    internal_user_database_enabled = false
    master_user_options {
      master_user_arn = "arn:aws:iam::111122223333:role/example"
    }
  }
}

# MOOLE_CR_AWS_84 | 2/5 | disabled
# Expected FAIL for the target rule
resource "aws_opensearch_domain" "subject_84_2" {
  domain_name = "example"
  engine_version = "OpenSearch_2.11"
  cluster_config {
    instance_type = "m6g.large.search"
  }
  advanced_security_options {
    enabled = true
    internal_user_database_enabled = false
    master_user_options {
      master_user_arn = "arn:aws:iam::111122223333:role/example"
    }
  }
  log_publishing_options {
    log_type = "ES_APPLICATION_LOGS"
    enabled = false
    cloudwatch_log_group_arn = "arn:aws:logs:us-east-1:111122223333:log-group:example"
  }
}

# MOOLE_CR_AWS_84 | 3/5 | default flag
# Expected FAIL for the target rule
resource "aws_opensearch_domain" "subject_84_3" {
  domain_name = "example"
  engine_version = "OpenSearch_2.11"
  cluster_config {
    instance_type = "m6g.large.search"
  }
  advanced_security_options {
    enabled = true
    internal_user_database_enabled = false
    master_user_options {
      master_user_arn = "arn:aws:iam::111122223333:role/example"
    }
  }
  log_publishing_options {
    log_type = "ES_APPLICATION_LOGS"
    cloudwatch_log_group_arn = "arn:aws:logs:us-east-1:111122223333:log-group:example"
  }
}

# MOOLE_CR_AWS_84 | 4/5 | omitted single instance
# Expected FAIL for the target rule
resource "aws_opensearch_domain" "subject_84_4" {
  count = 1
  domain_name = "example"
  engine_version = "OpenSearch_2.11"
  cluster_config {
    instance_type = "m6g.large.search"
  }
  advanced_security_options {
    enabled = true
    internal_user_database_enabled = false
    master_user_options {
      master_user_arn = "arn:aws:iam::111122223333:role/example"
    }
  }
}

# MOOLE_CR_AWS_84 | 5/5 | disabled keyed instance
# Expected FAIL for the target rule
resource "aws_opensearch_domain" "subject_84_5" {
  for_each = { primary = true }
  domain_name = "example"
  engine_version = "OpenSearch_2.11"
  cluster_config {
    instance_type = "m6g.large.search"
  }
  advanced_security_options {
    enabled = true
    internal_user_database_enabled = false
    master_user_options {
      master_user_arn = "arn:aws:iam::111122223333:role/example"
    }
  }
  log_publishing_options {
    log_type = "ES_APPLICATION_LOGS"
    enabled = false
    cloudwatch_log_group_arn = "arn:aws:logs:us-east-1:111122223333:log-group:example"
  }
}

# MOOLE2_CR_AWS_52 | 1/5 | disabled
# Expected FAIL for the target rule
resource "aws_opensearch_domain" "subject_v52_1" {
  domain_name = "example"
  engine_version = "OpenSearch_2.11"
  cluster_config {
    instance_type = "m6g.large.search"
  }
  advanced_security_options {
    enabled = false
  }
}

# MOOLE2_CR_AWS_52 | 2/5 | omitted
# Expected FAIL for the target rule
resource "aws_opensearch_domain" "subject_v52_2" {
  domain_name = "example"
  engine_version = "OpenSearch_2.11"
  cluster_config {
    instance_type = "m6g.large.search"
  }
}

# MOOLE2_CR_AWS_52 | 3/5 | local disabled
# Expected FAIL for the target rule
locals {
  example_v52_3 = false
}

resource "aws_opensearch_domain" "subject_v52_3" {
  domain_name = "example"
  engine_version = "OpenSearch_2.11"
  cluster_config {
    instance_type = "m6g.large.search"
  }
  advanced_security_options {
    enabled = local.example_v52_3
  }
}

# MOOLE2_CR_AWS_52 | 4/5 | disabled single instance
# Expected FAIL for the target rule
resource "aws_opensearch_domain" "subject_v52_4" {
  count = 1
  domain_name = "example"
  engine_version = "OpenSearch_2.11"
  cluster_config {
    instance_type = "m6g.large.search"
  }
  advanced_security_options {
    enabled = false
  }
}

# MOOLE2_CR_AWS_52 | 5/5 | omitted keyed instance
# Expected FAIL for the target rule
resource "aws_opensearch_domain" "subject_v52_5" {
  for_each = { primary = true }
  domain_name = "example"
  engine_version = "OpenSearch_2.11"
  cluster_config {
    instance_type = "m6g.large.search"
  }
}
