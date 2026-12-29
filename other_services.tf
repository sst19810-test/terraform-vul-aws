# Static tests for Moole Terraform AWS rules. Do not apply.

# MOOLE_CR_AWS_304 | 1/5 | ninety one
# Expected FAIL for the target rule
resource "aws_secretsmanager_secret_rotation" "subject_304_1" {
  secret_id = "arn:aws:secretsmanager:us-east-1:111122223333:secret:example-ABCDEF"
  rotation_lambda_arn = "arn:aws:lambda:us-east-1:111122223333:function:example"
  rotation_rules {
    automatically_after_days = 91
  }
}

# MOOLE_CR_AWS_304 | 2/5 | annual
# Expected FAIL for the target rule
resource "aws_secretsmanager_secret_rotation" "subject_304_2" {
  secret_id = "arn:aws:secretsmanager:us-east-1:111122223333:secret:example-ABCDEF"
  rotation_lambda_arn = "arn:aws:lambda:us-east-1:111122223333:function:example"
  rotation_rules {
    automatically_after_days = 365
  }
}

# MOOLE_CR_AWS_304 | 3/5 | ninety one single instance
# Expected FAIL for the target rule
resource "aws_secretsmanager_secret_rotation" "subject_304_3" {
  count = 1
  secret_id = "arn:aws:secretsmanager:us-east-1:111122223333:secret:example-ABCDEF"
  rotation_lambda_arn = "arn:aws:lambda:us-east-1:111122223333:function:example"
  rotation_rules {
    automatically_after_days = 91
  }
}

# MOOLE_CR_AWS_304 | 4/5 | annual keyed instance
# Expected FAIL for the target rule
resource "aws_secretsmanager_secret_rotation" "subject_304_4" {
  for_each = { primary = true }
  secret_id = "arn:aws:secretsmanager:us-east-1:111122223333:secret:example-ABCDEF"
  rotation_lambda_arn = "arn:aws:lambda:us-east-1:111122223333:function:example"
  rotation_rules {
    automatically_after_days = 365
  }
}

# MOOLE_CR_AWS_304 | 5/5 | ninety one conditional instance
# Expected FAIL for the target rule
resource "aws_secretsmanager_secret_rotation" "subject_304_5" {
  count = true ? 1 : 0
  secret_id = "arn:aws:secretsmanager:us-east-1:111122223333:secret:example-ABCDEF"
  rotation_lambda_arn = "arn:aws:lambda:us-east-1:111122223333:function:example"
  rotation_rules {
    automatically_after_days = 91
  }
}

# MOOLE_CR_AWS_303 | 1/5 | public
# Expected FAIL for the target rule
resource "aws_ssm_document" "subject_303_1" {
  name = "example"
  document_type = "Command"
  content = jsonencode({ "schemaVersion" = "2.2", "description" = "Test document", "mainSteps" = [] })
  permissions = { type = "Share", account_ids = "All" }
}

# MOOLE_CR_AWS_303 | 2/5 | public single instance
# Expected FAIL for the target rule
resource "aws_ssm_document" "subject_303_2" {
  count = 1
  name = "example"
  document_type = "Command"
  content = jsonencode({ "schemaVersion" = "2.2", "description" = "Test document", "mainSteps" = [] })
  permissions = { type = "Share", account_ids = "All" }
}

# MOOLE_CR_AWS_303 | 3/5 | public keyed instance
# Expected FAIL for the target rule
resource "aws_ssm_document" "subject_303_3" {
  for_each = { primary = true }
  name = "example"
  document_type = "Command"
  content = jsonencode({ "schemaVersion" = "2.2", "description" = "Test document", "mainSteps" = [] })
  permissions = { type = "Share", account_ids = "All" }
}

# MOOLE_CR_AWS_303 | 4/5 | public conditional instance
# Expected FAIL for the target rule
resource "aws_ssm_document" "subject_303_4" {
  count = true ? 1 : 0
  name = "example"
  document_type = "Command"
  content = jsonencode({ "schemaVersion" = "2.2", "description" = "Test document", "mainSteps" = [] })
  permissions = { type = "Share", account_ids = "All" }
}

# MOOLE_CR_AWS_303 | 5/5 | public set instance
# Expected FAIL for the target rule
resource "aws_ssm_document" "subject_303_5" {
  for_each = toset(["primary"])
  name = "example"
  document_type = "Command"
  content = jsonencode({ "schemaVersion" = "2.2", "description" = "Test document", "mainSteps" = [] })
  permissions = { type = "Share", account_ids = "All" }
}

# MOOLE_CR_AWS_113 | 1/5 | none
# Expected FAIL for the target rule
resource "aws_ssm_document" "subject_113_1" {
  name = "SSM-SessionManagerRunShell"
  document_type = "Session"
  content = jsonencode({ "schemaVersion" = "1.0", "sessionType" = "Standard_Stream", "inputs" = {  } })
}

# MOOLE_CR_AWS_113 | 2/5 | empty
# Expected FAIL for the target rule
resource "aws_ssm_document" "subject_113_2" {
  name = "SSM-SessionManagerRunShell"
  document_type = "Session"
  content = jsonencode({ "schemaVersion" = "1.0", "sessionType" = "Standard_Stream", "inputs" = { "s3BucketName" = "", "cloudWatchLogGroupName" = "" } })
}

# MOOLE_CR_AWS_113 | 3/5 | none single instance
# Expected FAIL for the target rule
resource "aws_ssm_document" "subject_113_3" {
  count = 1
  name = "SSM-SessionManagerRunShell"
  document_type = "Session"
  content = jsonencode({ "schemaVersion" = "1.0", "sessionType" = "Standard_Stream", "inputs" = {  } })
}

# MOOLE_CR_AWS_113 | 4/5 | empty keyed instance
# Expected FAIL for the target rule
resource "aws_ssm_document" "subject_113_4" {
  for_each = { primary = true }
  name = "SSM-SessionManagerRunShell"
  document_type = "Session"
  content = jsonencode({ "schemaVersion" = "1.0", "sessionType" = "Standard_Stream", "inputs" = { "s3BucketName" = "", "cloudWatchLogGroupName" = "" } })
}

# MOOLE_CR_AWS_113 | 5/5 | none conditional instance
# Expected FAIL for the target rule
resource "aws_ssm_document" "subject_113_5" {
  count = true ? 1 : 0
  name = "SSM-SessionManagerRunShell"
  document_type = "Session"
  content = jsonencode({ "schemaVersion" = "1.0", "sessionType" = "Standard_Stream", "inputs" = {  } })
}

# MOOLE_CR_AWS_164 | 1/5 | public
# Expected FAIL for the target rule
resource "aws_transfer_server" "subject_164_1" {
  endpoint_type = "PUBLIC"
}

# MOOLE_CR_AWS_164 | 2/5 | default
# Expected FAIL for the target rule
resource "aws_transfer_server" "subject_164_2" {
}

# MOOLE_CR_AWS_164 | 3/5 | local public
# Expected FAIL for the target rule
locals {
  example_164_3 = "PUBLIC"
}

resource "aws_transfer_server" "subject_164_3" {
  endpoint_type = local.example_164_3
}

# MOOLE_CR_AWS_164 | 4/5 | public single instance
# Expected FAIL for the target rule
resource "aws_transfer_server" "subject_164_4" {
  count = 1
  endpoint_type = "PUBLIC"
}

# MOOLE_CR_AWS_164 | 5/5 | default keyed instance
# Expected FAIL for the target rule
resource "aws_transfer_server" "subject_164_5" {
  for_each = { primary = true }
}

# MOOLE_CR_AWS_357 | 1/5 | ftp
# Expected FAIL for the target rule
resource "aws_transfer_server" "subject_357_1" {
  endpoint_type = "VPC"
  protocols = ["FTP"]
}

# MOOLE_CR_AWS_357 | 2/5 | mixed
# Expected FAIL for the target rule
resource "aws_transfer_server" "subject_357_2" {
  endpoint_type = "VPC"
  protocols = ["SFTP", "FTP"]
}

# MOOLE_CR_AWS_357 | 3/5 | ftp single instance
# Expected FAIL for the target rule
resource "aws_transfer_server" "subject_357_3" {
  count = 1
  endpoint_type = "VPC"
  protocols = ["FTP"]
}

# MOOLE_CR_AWS_357 | 4/5 | mixed keyed instance
# Expected FAIL for the target rule
resource "aws_transfer_server" "subject_357_4" {
  for_each = { primary = true }
  endpoint_type = "VPC"
  protocols = ["SFTP", "FTP"]
}

# MOOLE_CR_AWS_357 | 5/5 | ftp conditional instance
# Expected FAIL for the target rule
resource "aws_transfer_server" "subject_357_5" {
  count = true ? 1 : 0
  endpoint_type = "VPC"
  protocols = ["FTP"]
}

# MOOLE_CR_AWS_380 | 1/5 | noncompliant
# Expected FAIL for the target rule
resource "aws_transfer_server" "subject_380_1" {
  security_policy_name = "TransferSecurityPolicy-2018-11"
}

# MOOLE_CR_AWS_380 | 2/5 | omitted
# Expected FAIL for the target rule
resource "aws_transfer_server" "subject_380_2" {
}

# MOOLE_CR_AWS_380 | 3/5 | local noncompliant
# Expected FAIL for the target rule
locals {
  example_380_3 = "TransferSecurityPolicy-2018-11"
}

resource "aws_transfer_server" "subject_380_3" {
  security_policy_name = local.example_380_3
}

# MOOLE_CR_AWS_380 | 4/5 | noncompliant single instance
# Expected FAIL for the target rule
resource "aws_transfer_server" "subject_380_4" {
  count = 1
  security_policy_name = "TransferSecurityPolicy-2018-11"
}

# MOOLE_CR_AWS_380 | 5/5 | omitted keyed instance
# Expected FAIL for the target rule
resource "aws_transfer_server" "subject_380_5" {
  for_each = { primary = true }
}

# MOOLE2_CR_AWS_31 | 1/5 | none
# Expected FAIL for the target rule
resource "aws_wafv2_web_acl" "subject_v31_1" {
  name = "example-v31-1"
  scope = "REGIONAL"
  default_action {
    allow {
    }
  }
  visibility_config {
    cloudwatch_metrics_enabled = true
    metric_name = "example-v31-1"
    sampled_requests_enabled = true
  }
}

# MOOLE2_CR_AWS_31 | 2/5 | none single instance
# Expected FAIL for the target rule
resource "aws_wafv2_web_acl" "subject_v31_2" {
  count = 1
  name = "example-v31-2"
  scope = "REGIONAL"
  default_action {
    allow {
    }
  }
  visibility_config {
    cloudwatch_metrics_enabled = true
    metric_name = "example-v31-2"
    sampled_requests_enabled = true
  }
}

# MOOLE2_CR_AWS_31 | 3/5 | none keyed instance
# Expected FAIL for the target rule
resource "aws_wafv2_web_acl" "subject_v31_3" {
  for_each = { primary = true }
  name = "example-v31-3"
  scope = "REGIONAL"
  default_action {
    allow {
    }
  }
  visibility_config {
    cloudwatch_metrics_enabled = true
    metric_name = "example-v31-3"
    sampled_requests_enabled = true
  }
}

# MOOLE2_CR_AWS_31 | 4/5 | none conditional instance
# Expected FAIL for the target rule
resource "aws_wafv2_web_acl" "subject_v31_4" {
  count = true ? 1 : 0
  name = "example-v31-4"
  scope = "REGIONAL"
  default_action {
    allow {
    }
  }
  visibility_config {
    cloudwatch_metrics_enabled = true
    metric_name = "example-v31-4"
    sampled_requests_enabled = true
  }
}

# MOOLE2_CR_AWS_31 | 5/5 | none set instance
# Expected FAIL for the target rule
resource "aws_wafv2_web_acl" "subject_v31_5" {
  for_each = toset(["primary"])
  name = "example-v31-5"
  scope = "REGIONAL"
  default_action {
    allow {
    }
  }
  visibility_config {
    cloudwatch_metrics_enabled = true
    metric_name = "example-v31-5"
    sampled_requests_enabled = true
  }
}

# MOOLE_CR_AWS_342 | 1/5 | empty
# Expected FAIL for the target rule
resource "aws_wafv2_web_acl" "subject_342_1" {
  name = "example"
  scope = "REGIONAL"
  default_action {
    allow {
    }
  }
  visibility_config {
    cloudwatch_metrics_enabled = true
    metric_name = "example"
    sampled_requests_enabled = true
  }
}

# MOOLE_CR_AWS_342 | 2/5 | empty single instance
# Expected FAIL for the target rule
resource "aws_wafv2_web_acl" "subject_342_2" {
  count = 1
  name = "example"
  scope = "REGIONAL"
  default_action {
    allow {
    }
  }
  visibility_config {
    cloudwatch_metrics_enabled = true
    metric_name = "example"
    sampled_requests_enabled = true
  }
}

# MOOLE_CR_AWS_342 | 3/5 | empty keyed instance
# Expected FAIL for the target rule
resource "aws_wafv2_web_acl" "subject_342_3" {
  for_each = { primary = true }
  name = "example"
  scope = "REGIONAL"
  default_action {
    allow {
    }
  }
  visibility_config {
    cloudwatch_metrics_enabled = true
    metric_name = "example"
    sampled_requests_enabled = true
  }
}

# MOOLE_CR_AWS_342 | 4/5 | empty conditional instance
# Expected FAIL for the target rule
resource "aws_wafv2_web_acl" "subject_342_4" {
  count = true ? 1 : 0
  name = "example"
  scope = "REGIONAL"
  default_action {
    allow {
    }
  }
  visibility_config {
    cloudwatch_metrics_enabled = true
    metric_name = "example"
    sampled_requests_enabled = true
  }
}

# MOOLE_CR_AWS_342 | 5/5 | empty set instance
# Expected FAIL for the target rule
resource "aws_wafv2_web_acl" "subject_342_5" {
  for_each = toset(["primary"])
  name = "example"
  scope = "REGIONAL"
  default_action {
    allow {
    }
  }
  visibility_config {
    cloudwatch_metrics_enabled = true
    metric_name = "example"
    sampled_requests_enabled = true
  }
}

# MOOLE_CR_AWS_156 | 1/5 | disabled
# Expected FAIL for the target rule
resource "aws_workspaces_workspace" "subject_156_1" {
  bundle_id = "wsb-123456789"
  directory_id = "d-1234567890"
  user_name = "example"
  volume_encryption_key = "arn:aws:kms:us-east-1:111122223333:key/12345678-1234-1234-1234-123456789abc"
  root_volume_encryption_enabled = false
}

# MOOLE_CR_AWS_156 | 2/5 | omitted
# Expected FAIL for the target rule
resource "aws_workspaces_workspace" "subject_156_2" {
  bundle_id = "wsb-123456789"
  directory_id = "d-1234567890"
  user_name = "example"
  volume_encryption_key = "arn:aws:kms:us-east-1:111122223333:key/12345678-1234-1234-1234-123456789abc"
}

# MOOLE_CR_AWS_156 | 3/5 | local disabled
# Expected FAIL for the target rule
locals {
  example_156_3 = false
}

resource "aws_workspaces_workspace" "subject_156_3" {
  bundle_id = "wsb-123456789"
  directory_id = "d-1234567890"
  user_name = "example"
  volume_encryption_key = "arn:aws:kms:us-east-1:111122223333:key/12345678-1234-1234-1234-123456789abc"
  root_volume_encryption_enabled = local.example_156_3
}

# MOOLE_CR_AWS_156 | 4/5 | disabled single instance
# Expected FAIL for the target rule
resource "aws_workspaces_workspace" "subject_156_4" {
  count = 1
  bundle_id = "wsb-123456789"
  directory_id = "d-1234567890"
  user_name = "example"
  volume_encryption_key = "arn:aws:kms:us-east-1:111122223333:key/12345678-1234-1234-1234-123456789abc"
  root_volume_encryption_enabled = false
}

# MOOLE_CR_AWS_156 | 5/5 | omitted keyed instance
# Expected FAIL for the target rule
resource "aws_workspaces_workspace" "subject_156_5" {
  for_each = { primary = true }
  bundle_id = "wsb-123456789"
  directory_id = "d-1234567890"
  user_name = "example"
  volume_encryption_key = "arn:aws:kms:us-east-1:111122223333:key/12345678-1234-1234-1234-123456789abc"
}

# MOOLE_CR_AWS_155 | 1/5 | disabled
# Expected FAIL for the target rule
resource "aws_workspaces_workspace" "subject_155_1" {
  bundle_id = "wsb-123456789"
  directory_id = "d-1234567890"
  user_name = "example"
  volume_encryption_key = "arn:aws:kms:us-east-1:111122223333:key/12345678-1234-1234-1234-123456789abc"
  user_volume_encryption_enabled = false
}

# MOOLE_CR_AWS_155 | 2/5 | omitted
# Expected FAIL for the target rule
resource "aws_workspaces_workspace" "subject_155_2" {
  bundle_id = "wsb-123456789"
  directory_id = "d-1234567890"
  user_name = "example"
  volume_encryption_key = "arn:aws:kms:us-east-1:111122223333:key/12345678-1234-1234-1234-123456789abc"
}

# MOOLE_CR_AWS_155 | 3/5 | local disabled
# Expected FAIL for the target rule
locals {
  example_155_3 = false
}

resource "aws_workspaces_workspace" "subject_155_3" {
  bundle_id = "wsb-123456789"
  directory_id = "d-1234567890"
  user_name = "example"
  volume_encryption_key = "arn:aws:kms:us-east-1:111122223333:key/12345678-1234-1234-1234-123456789abc"
  user_volume_encryption_enabled = local.example_155_3
}

# MOOLE_CR_AWS_155 | 4/5 | disabled single instance
# Expected FAIL for the target rule
resource "aws_workspaces_workspace" "subject_155_4" {
  count = 1
  bundle_id = "wsb-123456789"
  directory_id = "d-1234567890"
  user_name = "example"
  volume_encryption_key = "arn:aws:kms:us-east-1:111122223333:key/12345678-1234-1234-1234-123456789abc"
  user_volume_encryption_enabled = false
}

# MOOLE_CR_AWS_155 | 5/5 | omitted keyed instance
# Expected FAIL for the target rule
resource "aws_workspaces_workspace" "subject_155_5" {
  for_each = { primary = true }
  bundle_id = "wsb-123456789"
  directory_id = "d-1234567890"
  user_name = "example"
  volume_encryption_key = "arn:aws:kms:us-east-1:111122223333:key/12345678-1234-1234-1234-123456789abc"
}
