# Static tests for Moole Terraform AWS rules. Do not apply.

# MOOLE_CR_AWS_43 | 1/5 | noncompliant
# Expected FAIL for the target rule
resource "aws_kinesis_stream" "subject_43_1" {
  name = "example"
  shard_count = 1
  kms_key_id = "alias/aws/kinesis"
  encryption_type = "NONE"
}

# MOOLE_CR_AWS_43 | 2/5 | omitted
# Expected FAIL for the target rule
resource "aws_kinesis_stream" "subject_43_2" {
  name = "example"
  shard_count = 1
  kms_key_id = "alias/aws/kinesis"
}

# MOOLE_CR_AWS_43 | 3/5 | local noncompliant
# Expected FAIL for the target rule
locals {
  example_43_3 = "NONE"
}

resource "aws_kinesis_stream" "subject_43_3" {
  name = "example"
  shard_count = 1
  kms_key_id = "alias/aws/kinesis"
  encryption_type = local.example_43_3
}

# MOOLE_CR_AWS_43 | 4/5 | noncompliant single instance
# Expected FAIL for the target rule
resource "aws_kinesis_stream" "subject_43_4" {
  count = 1
  name = "example"
  shard_count = 1
  kms_key_id = "alias/aws/kinesis"
  encryption_type = "NONE"
}

# MOOLE_CR_AWS_43 | 5/5 | omitted keyed instance
# Expected FAIL for the target rule
resource "aws_kinesis_stream" "subject_43_5" {
  for_each = { primary = true }
  name = "example"
  shard_count = 1
  kms_key_id = "alias/aws/kinesis"
}

# MOOLE_CR_AWS_33 | 1/5 | everyone
# Expected FAIL for the target rule
resource "aws_kms_key" "subject_33_1" {
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "kms:Decrypt", "Resource" = "*", "Principal" = "*" }] })
}

# MOOLE_CR_AWS_33 | 2/5 | aws wildcard
# Expected FAIL for the target rule
resource "aws_kms_key" "subject_33_2" {
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "kms:Decrypt", "Resource" = "*", "Principal" = { "AWS" = "*" } }] })
}

# MOOLE_CR_AWS_33 | 3/5 | everyone single instance
# Expected FAIL for the target rule
resource "aws_kms_key" "subject_33_3" {
  count = 1
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "kms:Decrypt", "Resource" = "*", "Principal" = "*" }] })
}

# MOOLE_CR_AWS_33 | 4/5 | aws wildcard keyed instance
# Expected FAIL for the target rule
resource "aws_kms_key" "subject_33_4" {
  for_each = { primary = true }
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "kms:Decrypt", "Resource" = "*", "Principal" = { "AWS" = "*" } }] })
}

# MOOLE_CR_AWS_33 | 5/5 | everyone conditional instance
# Expected FAIL for the target rule
resource "aws_kms_key" "subject_33_5" {
  count = true ? 1 : 0
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "kms:Decrypt", "Resource" = "*", "Principal" = "*" }] })
}

# MOOLE_CR_AWS_7 | 1/5 | disabled
# Expected FAIL for the target rule
resource "aws_kms_key" "subject_7_1" {
  description = "example"
  key_usage = "ENCRYPT_DECRYPT"
  enable_key_rotation = false
}

# MOOLE_CR_AWS_7 | 2/5 | omitted
# Expected FAIL for the target rule
resource "aws_kms_key" "subject_7_2" {
  description = "example"
  key_usage = "ENCRYPT_DECRYPT"
}

# MOOLE_CR_AWS_7 | 3/5 | local disabled
# Expected FAIL for the target rule
locals {
  example_7_3 = false
}

resource "aws_kms_key" "subject_7_3" {
  description = "example"
  key_usage = "ENCRYPT_DECRYPT"
  enable_key_rotation = local.example_7_3
}

# MOOLE_CR_AWS_7 | 4/5 | disabled single instance
# Expected FAIL for the target rule
resource "aws_kms_key" "subject_7_4" {
  count = 1
  description = "example"
  key_usage = "ENCRYPT_DECRYPT"
  enable_key_rotation = false
}

# MOOLE_CR_AWS_7 | 5/5 | omitted keyed instance
# Expected FAIL for the target rule
resource "aws_kms_key" "subject_7_5" {
  for_each = { primary = true }
  description = "example"
  key_usage = "ENCRYPT_DECRYPT"
}

# MOOLE_CR_AWS_197 | 1/5 | disabled
# Expected FAIL for the target rule
resource "aws_mq_broker" "subject_197_1" {
  broker_name = "example"
  engine_type = "ActiveMQ"
  engine_version = "5.18"
  host_instance_type = "mq.m5.large"
  logs {
    audit = false
  }
}

# MOOLE_CR_AWS_197 | 2/5 | omitted
# Expected FAIL for the target rule
resource "aws_mq_broker" "subject_197_2" {
  broker_name = "example"
  engine_type = "ActiveMQ"
  engine_version = "5.18"
  host_instance_type = "mq.m5.large"
}

# MOOLE_CR_AWS_197 | 3/5 | local disabled
# Expected FAIL for the target rule
locals {
  example_197_3 = false
}

resource "aws_mq_broker" "subject_197_3" {
  broker_name = "example"
  engine_type = "ActiveMQ"
  engine_version = "5.18"
  host_instance_type = "mq.m5.large"
  logs {
    audit = local.example_197_3
  }
}

# MOOLE_CR_AWS_197 | 4/5 | disabled single instance
# Expected FAIL for the target rule
resource "aws_mq_broker" "subject_197_4" {
  count = 1
  broker_name = "example"
  engine_type = "ActiveMQ"
  engine_version = "5.18"
  host_instance_type = "mq.m5.large"
  logs {
    audit = false
  }
}

# MOOLE_CR_AWS_197 | 5/5 | omitted keyed instance
# Expected FAIL for the target rule
resource "aws_mq_broker" "subject_197_5" {
  for_each = { primary = true }
  broker_name = "example"
  engine_type = "ActiveMQ"
  engine_version = "5.18"
  host_instance_type = "mq.m5.large"
}

# MOOLE_CR_AWS_48 | 1/5 | disabled
# Expected FAIL for the target rule
resource "aws_mq_broker" "subject_48_1" {
  broker_name = "example"
  engine_type = "ActiveMQ"
  engine_version = "5.18"
  host_instance_type = "mq.m5.large"
  logs {
    general = false
  }
}

# MOOLE_CR_AWS_48 | 2/5 | omitted
# Expected FAIL for the target rule
resource "aws_mq_broker" "subject_48_2" {
  broker_name = "example"
  engine_type = "ActiveMQ"
  engine_version = "5.18"
  host_instance_type = "mq.m5.large"
}

# MOOLE_CR_AWS_48 | 3/5 | local disabled
# Expected FAIL for the target rule
locals {
  example_48_3 = false
}

resource "aws_mq_broker" "subject_48_3" {
  broker_name = "example"
  engine_type = "ActiveMQ"
  engine_version = "5.18"
  host_instance_type = "mq.m5.large"
  logs {
    general = local.example_48_3
  }
}

# MOOLE_CR_AWS_48 | 4/5 | disabled single instance
# Expected FAIL for the target rule
resource "aws_mq_broker" "subject_48_4" {
  count = 1
  broker_name = "example"
  engine_type = "ActiveMQ"
  engine_version = "5.18"
  host_instance_type = "mq.m5.large"
  logs {
    general = false
  }
}

# MOOLE_CR_AWS_48 | 5/5 | omitted keyed instance
# Expected FAIL for the target rule
resource "aws_mq_broker" "subject_48_5" {
  for_each = { primary = true }
  broker_name = "example"
  engine_type = "ActiveMQ"
  engine_version = "5.18"
  host_instance_type = "mq.m5.large"
}

# MOOLE_CR_AWS_69 | 1/5 | enabled
# Expected FAIL for the target rule
resource "aws_mq_broker" "subject_69_1" {
  broker_name = "example"
  engine_type = "ActiveMQ"
  engine_version = "5.18"
  host_instance_type = "mq.m5.large"
  publicly_accessible = true
}

# MOOLE_CR_AWS_69 | 2/5 | local enabled
# Expected FAIL for the target rule
locals {
  example_69_2 = true
}

resource "aws_mq_broker" "subject_69_2" {
  broker_name = "example"
  engine_type = "ActiveMQ"
  engine_version = "5.18"
  host_instance_type = "mq.m5.large"
  publicly_accessible = local.example_69_2
}

# MOOLE_CR_AWS_69 | 3/5 | enabled single instance
# Expected FAIL for the target rule
resource "aws_mq_broker" "subject_69_3" {
  count = 1
  broker_name = "example"
  engine_type = "ActiveMQ"
  engine_version = "5.18"
  host_instance_type = "mq.m5.large"
  publicly_accessible = true
}

# MOOLE_CR_AWS_69 | 4/5 | local enabled keyed instance
# Expected FAIL for the target rule
locals {
  example_69_4 = true
}

resource "aws_mq_broker" "subject_69_4" {
  for_each = { primary = true }
  broker_name = "example"
  engine_type = "ActiveMQ"
  engine_version = "5.18"
  host_instance_type = "mq.m5.large"
  publicly_accessible = local.example_69_4
}

# MOOLE_CR_AWS_69 | 5/5 | enabled conditional instance
# Expected FAIL for the target rule
resource "aws_mq_broker" "subject_69_5" {
  count = true ? 1 : 0
  broker_name = "example"
  engine_type = "ActiveMQ"
  engine_version = "5.18"
  host_instance_type = "mq.m5.large"
  publicly_accessible = true
}

# MOOLE_CR_AWS_80 | 1/5 | absent
# Expected FAIL for the target rule
resource "aws_msk_cluster" "subject_80_1" {
  cluster_name = "example"
  kafka_version = "3.6.0"
  number_of_broker_nodes = 2
}

# MOOLE_CR_AWS_80 | 2/5 | disabled
# Expected FAIL for the target rule
resource "aws_msk_cluster" "subject_80_2" {
  cluster_name = "example"
  kafka_version = "3.6.0"
  number_of_broker_nodes = 2
  logging_info {
    broker_logs {
      s3 {
        enabled = false
        bucket = "example-fixture-bucket"
      }
    }
  }
}

# MOOLE_CR_AWS_80 | 3/5 | absent single instance
# Expected FAIL for the target rule
resource "aws_msk_cluster" "subject_80_3" {
  count = 1
  cluster_name = "example"
  kafka_version = "3.6.0"
  number_of_broker_nodes = 2
}

# MOOLE_CR_AWS_80 | 4/5 | disabled keyed instance
# Expected FAIL for the target rule
resource "aws_msk_cluster" "subject_80_4" {
  for_each = { primary = true }
  cluster_name = "example"
  kafka_version = "3.6.0"
  number_of_broker_nodes = 2
  logging_info {
    broker_logs {
      s3 {
        enabled = false
        bucket = "example-fixture-bucket"
      }
    }
  }
}

# MOOLE_CR_AWS_80 | 5/5 | absent conditional instance
# Expected FAIL for the target rule
resource "aws_msk_cluster" "subject_80_5" {
  count = true ? 1 : 0
  cluster_name = "example"
  kafka_version = "3.6.0"
  number_of_broker_nodes = 2
}

# MOOLE_CR_AWS_291 | 1/5 | noncompliant
# Expected FAIL for the target rule
resource "aws_msk_cluster" "subject_291_1" {
  cluster_name = "example"
  kafka_version = "3.6.0"
  number_of_broker_nodes = 2
  broker_node_group_info {
    connectivity_info {
      public_access {
        type = "SERVICE_PROVIDED_EIPS"
      }
    }
  }
}

# MOOLE_CR_AWS_291 | 2/5 | local noncompliant
# Expected FAIL for the target rule
locals {
  example_291_2 = "SERVICE_PROVIDED_EIPS"
}

resource "aws_msk_cluster" "subject_291_2" {
  cluster_name = "example"
  kafka_version = "3.6.0"
  number_of_broker_nodes = 2
  broker_node_group_info {
    connectivity_info {
      public_access {
        type = local.example_291_2
      }
    }
  }
}

# MOOLE_CR_AWS_291 | 3/5 | noncompliant single instance
# Expected FAIL for the target rule
resource "aws_msk_cluster" "subject_291_3" {
  count = 1
  cluster_name = "example"
  kafka_version = "3.6.0"
  number_of_broker_nodes = 2
  broker_node_group_info {
    connectivity_info {
      public_access {
        type = "SERVICE_PROVIDED_EIPS"
      }
    }
  }
}

# MOOLE_CR_AWS_291 | 4/5 | local noncompliant keyed instance
# Expected FAIL for the target rule
locals {
  example_291_4 = "SERVICE_PROVIDED_EIPS"
}

resource "aws_msk_cluster" "subject_291_4" {
  for_each = { primary = true }
  cluster_name = "example"
  kafka_version = "3.6.0"
  number_of_broker_nodes = 2
  broker_node_group_info {
    connectivity_info {
      public_access {
        type = local.example_291_4
      }
    }
  }
}

# MOOLE_CR_AWS_291 | 5/5 | noncompliant conditional instance
# Expected FAIL for the target rule
resource "aws_msk_cluster" "subject_291_5" {
  count = true ? 1 : 0
  cluster_name = "example"
  kafka_version = "3.6.0"
  number_of_broker_nodes = 2
  broker_node_group_info {
    connectivity_info {
      public_access {
        type = "SERVICE_PROVIDED_EIPS"
      }
    }
  }
}

# MOOLE_CR_AWS_365 | 1/5 | noncompliant
# Expected FAIL for the target rule
resource "aws_ses_configuration_set" "subject_365_1" {
  name = "example"
  delivery_options {
    tls_policy = "Optional"
  }
}

# MOOLE_CR_AWS_365 | 2/5 | omitted
# Expected FAIL for the target rule
resource "aws_ses_configuration_set" "subject_365_2" {
  name = "example"
}

# MOOLE_CR_AWS_365 | 3/5 | local noncompliant
# Expected FAIL for the target rule
locals {
  example_365_3 = "Optional"
}

resource "aws_ses_configuration_set" "subject_365_3" {
  name = "example"
  delivery_options {
    tls_policy = local.example_365_3
  }
}

# MOOLE_CR_AWS_365 | 4/5 | noncompliant single instance
# Expected FAIL for the target rule
resource "aws_ses_configuration_set" "subject_365_4" {
  count = 1
  name = "example"
  delivery_options {
    tls_policy = "Optional"
  }
}

# MOOLE_CR_AWS_365 | 5/5 | omitted keyed instance
# Expected FAIL for the target rule
resource "aws_ses_configuration_set" "subject_365_5" {
  for_each = { primary = true }
  name = "example"
}

# MOOLE_CR_AWS_169 | 1/5 | everyone
# Expected FAIL for the target rule
resource "aws_sns_topic_policy" "subject_169_1" {
  arn = "arn:aws:sns:us-east-1:111122223333:example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "sns:Publish", "Resource" = "arn:aws:sns:us-east-1:111122223333:example", "Principal" = "*" }] })
}

# MOOLE_CR_AWS_169 | 2/5 | aws wildcard
# Expected FAIL for the target rule
resource "aws_sns_topic_policy" "subject_169_2" {
  arn = "arn:aws:sns:us-east-1:111122223333:example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "sns:Publish", "Resource" = "arn:aws:sns:us-east-1:111122223333:example", "Principal" = { "AWS" = "*" } }] })
}

# MOOLE_CR_AWS_169 | 3/5 | everyone single instance
# Expected FAIL for the target rule
resource "aws_sns_topic_policy" "subject_169_3" {
  count = 1
  arn = "arn:aws:sns:us-east-1:111122223333:example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "sns:Publish", "Resource" = "arn:aws:sns:us-east-1:111122223333:example", "Principal" = "*" }] })
}

# MOOLE_CR_AWS_169 | 4/5 | aws wildcard keyed instance
# Expected FAIL for the target rule
resource "aws_sns_topic_policy" "subject_169_4" {
  for_each = { primary = true }
  arn = "arn:aws:sns:us-east-1:111122223333:example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "sns:Publish", "Resource" = "arn:aws:sns:us-east-1:111122223333:example", "Principal" = { "AWS" = "*" } }] })
}

# MOOLE_CR_AWS_169 | 5/5 | everyone conditional instance
# Expected FAIL for the target rule
resource "aws_sns_topic_policy" "subject_169_5" {
  count = true ? 1 : 0
  arn = "arn:aws:sns:us-east-1:111122223333:example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "sns:Publish", "Resource" = "arn:aws:sns:us-east-1:111122223333:example", "Principal" = "*" }] })
}

# MOOLE_CR_AWS_168 | 1/5 | everyone
# Expected FAIL for the target rule
resource "aws_sqs_queue_policy" "subject_168_1" {
  queue_url = "https://sqs.us-east-1.amazonaws.com/111122223333/example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "sqs:SendMessage", "Resource" = "arn:aws:sqs:us-east-1:111122223333:example", "Principal" = "*" }] })
}

# MOOLE_CR_AWS_168 | 2/5 | aws wildcard
# Expected FAIL for the target rule
resource "aws_sqs_queue_policy" "subject_168_2" {
  queue_url = "https://sqs.us-east-1.amazonaws.com/111122223333/example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "sqs:SendMessage", "Resource" = "arn:aws:sqs:us-east-1:111122223333:example", "Principal" = { "AWS" = "*" } }] })
}

# MOOLE_CR_AWS_168 | 3/5 | everyone single instance
# Expected FAIL for the target rule
resource "aws_sqs_queue_policy" "subject_168_3" {
  count = 1
  queue_url = "https://sqs.us-east-1.amazonaws.com/111122223333/example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "sqs:SendMessage", "Resource" = "arn:aws:sqs:us-east-1:111122223333:example", "Principal" = "*" }] })
}

# MOOLE_CR_AWS_168 | 4/5 | aws wildcard keyed instance
# Expected FAIL for the target rule
resource "aws_sqs_queue_policy" "subject_168_4" {
  for_each = { primary = true }
  queue_url = "https://sqs.us-east-1.amazonaws.com/111122223333/example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "sqs:SendMessage", "Resource" = "arn:aws:sqs:us-east-1:111122223333:example", "Principal" = { "AWS" = "*" } }] })
}

# MOOLE_CR_AWS_168 | 5/5 | everyone conditional instance
# Expected FAIL for the target rule
resource "aws_sqs_queue_policy" "subject_168_5" {
  count = true ? 1 : 0
  queue_url = "https://sqs.us-east-1.amazonaws.com/111122223333/example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "sqs:SendMessage", "Resource" = "arn:aws:sqs:us-east-1:111122223333:example", "Principal" = "*" }] })
}

# MOOLE_CR_AWS_72 | 1/5 | service
# Expected FAIL for the target rule
resource "aws_sqs_queue_policy" "subject_72_1" {
  queue_url = "https://sqs.us-east-1.amazonaws.com/111122223333/example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "sqs:*", "Resource" = "arn:aws:sqs:us-east-1:111122223333:example", "Principal" = { "AWS" = "arn:aws:iam::111122223333:role/example" } }] })
}

# MOOLE_CR_AWS_72 | 2/5 | all
# Expected FAIL for the target rule
resource "aws_sqs_queue_policy" "subject_72_2" {
  queue_url = "https://sqs.us-east-1.amazonaws.com/111122223333/example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "*", "Resource" = "arn:aws:sqs:us-east-1:111122223333:example", "Principal" = { "AWS" = "arn:aws:iam::111122223333:role/example" } }] })
}

# MOOLE_CR_AWS_72 | 3/5 | mixed
# Expected FAIL for the target rule
resource "aws_sqs_queue_policy" "subject_72_3" {
  queue_url = "https://sqs.us-east-1.amazonaws.com/111122223333/example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = ["sqs:SendMessage", "sqs:*"], "Resource" = "arn:aws:sqs:us-east-1:111122223333:example", "Principal" = { "AWS" = "arn:aws:iam::111122223333:role/example" } }] })
}

# MOOLE_CR_AWS_72 | 4/5 | service single instance
# Expected FAIL for the target rule
resource "aws_sqs_queue_policy" "subject_72_4" {
  count = 1
  queue_url = "https://sqs.us-east-1.amazonaws.com/111122223333/example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "sqs:*", "Resource" = "arn:aws:sqs:us-east-1:111122223333:example", "Principal" = { "AWS" = "arn:aws:iam::111122223333:role/example" } }] })
}

# MOOLE_CR_AWS_72 | 5/5 | all keyed instance
# Expected FAIL for the target rule
resource "aws_sqs_queue_policy" "subject_72_5" {
  for_each = { primary = true }
  queue_url = "https://sqs.us-east-1.amazonaws.com/111122223333/example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "*", "Resource" = "arn:aws:sqs:us-east-1:111122223333:example", "Principal" = { "AWS" = "arn:aws:iam::111122223333:role/example" } }] })
}
