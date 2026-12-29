# Static tests for Moole Terraform AWS rules. Do not apply.

# MOOLE_CR_AWS_390 | 1/5 | disabled
# Expected FAIL for the target rule
resource "aws_emr_block_public_access_configuration" "subject_390_1" {
  block_public_security_group_rules = false
}

# MOOLE_CR_AWS_390 | 2/5 | https
# Expected FAIL for the target rule
resource "aws_emr_block_public_access_configuration" "subject_390_2" {
  block_public_security_group_rules = true
  permitted_public_security_group_rule_range {
    min_range = 443
    max_range = 443
  }
}

# MOOLE_CR_AWS_390 | 3/5 | range
# Expected FAIL for the target rule
resource "aws_emr_block_public_access_configuration" "subject_390_3" {
  block_public_security_group_rules = true
  permitted_public_security_group_rule_range {
    min_range = 22
    max_range = 23
  }
}

# MOOLE_CR_AWS_390 | 4/5 | disabled single instance
# Expected FAIL for the target rule
resource "aws_emr_block_public_access_configuration" "subject_390_4" {
  count = 1
  block_public_security_group_rules = false
}

# MOOLE_CR_AWS_390 | 5/5 | https keyed instance
# Expected FAIL for the target rule
resource "aws_emr_block_public_access_configuration" "subject_390_5" {
  for_each = { primary = true }
  block_public_security_group_rules = true
  permitted_public_security_group_rule_range {
    min_range = 443
    max_range = 443
  }
}

# MOOLE_CR_AWS_114 | 1/5 | empty
# Expected FAIL for the target rule
resource "aws_emr_cluster" "subject_114_1" {
  name = "example"
  release_label = "emr-6.15.0"
  service_role = "arn:aws:iam::111122223333:role/example"
  kerberos_attributes {
    realm = ""
    kdc_admin_password = "TEST_only_not_a_real_credential_29"
  }
}

# MOOLE_CR_AWS_114 | 2/5 | spaces
# Expected FAIL for the target rule
resource "aws_emr_cluster" "subject_114_2" {
  name = "example"
  release_label = "emr-6.15.0"
  service_role = "arn:aws:iam::111122223333:role/example"
  kerberos_attributes {
    realm = "  "
    kdc_admin_password = "TEST_only_not_a_real_credential_29"
  }
}

# MOOLE_CR_AWS_114 | 3/5 | missing
# Expected FAIL for the target rule
resource "aws_emr_cluster" "subject_114_3" {
  name = "example"
  release_label = "emr-6.15.0"
  service_role = "arn:aws:iam::111122223333:role/example"
  kerberos_attributes {
    kdc_admin_password = "TEST_only_not_a_real_credential_29"
  }
}

# MOOLE_CR_AWS_114 | 4/5 | empty single instance
# Expected FAIL for the target rule
resource "aws_emr_cluster" "subject_114_4" {
  count = 1
  name = "example"
  release_label = "emr-6.15.0"
  service_role = "arn:aws:iam::111122223333:role/example"
  kerberos_attributes {
    realm = ""
    kdc_admin_password = "TEST_only_not_a_real_credential_29"
  }
}

# MOOLE_CR_AWS_114 | 5/5 | spaces keyed instance
# Expected FAIL for the target rule
resource "aws_emr_cluster" "subject_114_5" {
  for_each = { primary = true }
  name = "example"
  release_label = "emr-6.15.0"
  service_role = "arn:aws:iam::111122223333:role/example"
  kerberos_attributes {
    realm = "  "
    kdc_admin_password = "TEST_only_not_a_real_credential_29"
  }
}

# MOOLE_CR_AWS_350 | 1/5 | disabled
# Expected FAIL for the target rule
resource "aws_emr_security_configuration" "subject_350_1" {
  name = "example"
  configuration = jsonencode({ "EncryptionConfiguration" = { "EnableAtRestEncryption" = true, "AtRestEncryptionConfiguration" = { "LocalDiskEncryptionConfiguration" = { "EncryptionKeyProviderType" = "AwsKms", "AwsKmsKey" = "arn:aws:kms:us-east-1:111122223333:key/12345678-1234-1234-1234-123456789abc", "EnableEbsEncryption" = false } } } })
}

# MOOLE_CR_AWS_350 | 2/5 | omitted
# Expected FAIL for the target rule
resource "aws_emr_security_configuration" "subject_350_2" {
  name = "example"
  configuration = jsonencode({ "EncryptionConfiguration" = { "EnableAtRestEncryption" = true, "AtRestEncryptionConfiguration" = { "LocalDiskEncryptionConfiguration" = { "EncryptionKeyProviderType" = "AwsKms", "AwsKmsKey" = "arn:aws:kms:us-east-1:111122223333:key/12345678-1234-1234-1234-123456789abc" } } } })
}

# MOOLE_CR_AWS_350 | 3/5 | local disabled
# Expected FAIL for the target rule
locals {
  example_350_3 = false
}

resource "aws_emr_security_configuration" "subject_350_3" {
  name = "example"
  configuration = jsonencode({ "EncryptionConfiguration" = { "EnableAtRestEncryption" = true, "AtRestEncryptionConfiguration" = { "LocalDiskEncryptionConfiguration" = { "EncryptionKeyProviderType" = "AwsKms", "AwsKmsKey" = "arn:aws:kms:us-east-1:111122223333:key/12345678-1234-1234-1234-123456789abc", "EnableEbsEncryption" = local.example_350_3 } } } })
}

# MOOLE_CR_AWS_350 | 4/5 | disabled single instance
# Expected FAIL for the target rule
resource "aws_emr_security_configuration" "subject_350_4" {
  count = 1
  name = "example"
  configuration = jsonencode({ "EncryptionConfiguration" = { "EnableAtRestEncryption" = true, "AtRestEncryptionConfiguration" = { "LocalDiskEncryptionConfiguration" = { "EncryptionKeyProviderType" = "AwsKms", "AwsKmsKey" = "arn:aws:kms:us-east-1:111122223333:key/12345678-1234-1234-1234-123456789abc", "EnableEbsEncryption" = false } } } })
}

# MOOLE_CR_AWS_350 | 5/5 | omitted keyed instance
# Expected FAIL for the target rule
resource "aws_emr_security_configuration" "subject_350_5" {
  for_each = { primary = true }
  name = "example"
  configuration = jsonencode({ "EncryptionConfiguration" = { "EnableAtRestEncryption" = true, "AtRestEncryptionConfiguration" = { "LocalDiskEncryptionConfiguration" = { "EncryptionKeyProviderType" = "AwsKms", "AwsKmsKey" = "arn:aws:kms:us-east-1:111122223333:key/12345678-1234-1234-1234-123456789abc" } } } })
}

# MOOLE_CR_AWS_351 | 1/5 | disabled
# Expected FAIL for the target rule
resource "aws_emr_security_configuration" "subject_351_1" {
  name = "example"
  configuration = jsonencode({ "EncryptionConfiguration" = { "EnableAtRestEncryption" = true, "AtRestEncryptionConfiguration" = { "LocalDiskEncryptionConfiguration" = { "EncryptionKeyProviderType" = "AwsKms", "AwsKmsKey" = "arn:aws:kms:us-east-1:111122223333:key/12345678-1234-1234-1234-123456789abc" } }, "EnableInTransitEncryption" = false } })
}

# MOOLE_CR_AWS_351 | 2/5 | omitted
# Expected FAIL for the target rule
resource "aws_emr_security_configuration" "subject_351_2" {
  name = "example"
  configuration = jsonencode({ "EncryptionConfiguration" = { "EnableAtRestEncryption" = true, "AtRestEncryptionConfiguration" = { "LocalDiskEncryptionConfiguration" = { "EncryptionKeyProviderType" = "AwsKms", "AwsKmsKey" = "arn:aws:kms:us-east-1:111122223333:key/12345678-1234-1234-1234-123456789abc" } } } })
}

# MOOLE_CR_AWS_351 | 3/5 | local disabled
# Expected FAIL for the target rule
locals {
  example_351_3 = false
}

resource "aws_emr_security_configuration" "subject_351_3" {
  name = "example"
  configuration = jsonencode({ "EncryptionConfiguration" = { "EnableAtRestEncryption" = true, "AtRestEncryptionConfiguration" = { "LocalDiskEncryptionConfiguration" = { "EncryptionKeyProviderType" = "AwsKms", "AwsKmsKey" = "arn:aws:kms:us-east-1:111122223333:key/12345678-1234-1234-1234-123456789abc" } }, "EnableInTransitEncryption" = local.example_351_3 } })
}

# MOOLE_CR_AWS_351 | 4/5 | disabled single instance
# Expected FAIL for the target rule
resource "aws_emr_security_configuration" "subject_351_4" {
  count = 1
  name = "example"
  configuration = jsonencode({ "EncryptionConfiguration" = { "EnableAtRestEncryption" = true, "AtRestEncryptionConfiguration" = { "LocalDiskEncryptionConfiguration" = { "EncryptionKeyProviderType" = "AwsKms", "AwsKmsKey" = "arn:aws:kms:us-east-1:111122223333:key/12345678-1234-1234-1234-123456789abc" } }, "EnableInTransitEncryption" = false } })
}

# MOOLE_CR_AWS_351 | 5/5 | omitted keyed instance
# Expected FAIL for the target rule
resource "aws_emr_security_configuration" "subject_351_5" {
  for_each = { primary = true }
  name = "example"
  configuration = jsonencode({ "EncryptionConfiguration" = { "EnableAtRestEncryption" = true, "AtRestEncryptionConfiguration" = { "LocalDiskEncryptionConfiguration" = { "EncryptionKeyProviderType" = "AwsKms", "AwsKmsKey" = "arn:aws:kms:us-east-1:111122223333:key/12345678-1234-1234-1234-123456789abc" } } } })
}

# MOOLE_CR_AWS_349 | 1/5 | disabled
# Expected FAIL for the target rule
resource "aws_emr_security_configuration" "subject_349_1" {
  name = "example"
  configuration = jsonencode({ "EncryptionConfiguration" = { "EnableAtRestEncryption" = false, "AtRestEncryptionConfiguration" = { "LocalDiskEncryptionConfiguration" = { "EncryptionKeyProviderType" = "AwsKms", "AwsKmsKey" = "arn:aws:kms:us-east-1:111122223333:key/12345678-1234-1234-1234-123456789abc" } } } })
}

# MOOLE_CR_AWS_349 | 2/5 | omitted
# Expected FAIL for the target rule
resource "aws_emr_security_configuration" "subject_349_2" {
  name = "example"
  configuration = jsonencode({ "EncryptionConfiguration" = { "AtRestEncryptionConfiguration" = { "LocalDiskEncryptionConfiguration" = { "EncryptionKeyProviderType" = "AwsKms", "AwsKmsKey" = "arn:aws:kms:us-east-1:111122223333:key/12345678-1234-1234-1234-123456789abc" } } } })
}

# MOOLE_CR_AWS_349 | 3/5 | local disabled
# Expected FAIL for the target rule
locals {
  example_349_3 = false
}

resource "aws_emr_security_configuration" "subject_349_3" {
  name = "example"
  configuration = jsonencode({ "EncryptionConfiguration" = { "EnableAtRestEncryption" = local.example_349_3, "AtRestEncryptionConfiguration" = { "LocalDiskEncryptionConfiguration" = { "EncryptionKeyProviderType" = "AwsKms", "AwsKmsKey" = "arn:aws:kms:us-east-1:111122223333:key/12345678-1234-1234-1234-123456789abc" } } } })
}

# MOOLE_CR_AWS_349 | 4/5 | disabled single instance
# Expected FAIL for the target rule
resource "aws_emr_security_configuration" "subject_349_4" {
  count = 1
  name = "example"
  configuration = jsonencode({ "EncryptionConfiguration" = { "EnableAtRestEncryption" = false, "AtRestEncryptionConfiguration" = { "LocalDiskEncryptionConfiguration" = { "EncryptionKeyProviderType" = "AwsKms", "AwsKmsKey" = "arn:aws:kms:us-east-1:111122223333:key/12345678-1234-1234-1234-123456789abc" } } } })
}

# MOOLE_CR_AWS_349 | 5/5 | omitted keyed instance
# Expected FAIL for the target rule
resource "aws_emr_security_configuration" "subject_349_5" {
  for_each = { primary = true }
  name = "example"
  configuration = jsonencode({ "EncryptionConfiguration" = { "AtRestEncryptionConfiguration" = { "LocalDiskEncryptionConfiguration" = { "EncryptionKeyProviderType" = "AwsKms", "AwsKmsKey" = "arn:aws:kms:us-east-1:111122223333:key/12345678-1234-1234-1234-123456789abc" } } } })
}

# MOOLE_CR_AWS_94 | 1/5 | metadata off
# Expected FAIL for the target rule
resource "aws_glue_data_catalog_encryption_settings" "subject_94_1" {
  data_catalog_encryption_settings {
    encryption_at_rest {
      catalog_encryption_mode = "DISABLED"
    }
    connection_password_encryption {
      return_connection_password_encrypted = true
      aws_kms_key_id = "arn:aws:kms:us-east-1:111122223333:key/12345678-1234-1234-1234-123456789abc"
    }
  }
}

# MOOLE_CR_AWS_94 | 2/5 | passwords off
# Expected FAIL for the target rule
resource "aws_glue_data_catalog_encryption_settings" "subject_94_2" {
  data_catalog_encryption_settings {
    encryption_at_rest {
      catalog_encryption_mode = "SSE-KMS"
      sse_aws_kms_key_id = "arn:aws:kms:us-east-1:111122223333:key/12345678-1234-1234-1234-123456789abc"
    }
    connection_password_encryption {
      return_connection_password_encrypted = false
    }
  }
}

# MOOLE_CR_AWS_94 | 3/5 | both off
# Expected FAIL for the target rule
resource "aws_glue_data_catalog_encryption_settings" "subject_94_3" {
  data_catalog_encryption_settings {
    encryption_at_rest {
      catalog_encryption_mode = "DISABLED"
    }
    connection_password_encryption {
      return_connection_password_encrypted = false
    }
  }
}

# MOOLE_CR_AWS_94 | 4/5 | metadata off single instance
# Expected FAIL for the target rule
resource "aws_glue_data_catalog_encryption_settings" "subject_94_4" {
  count = 1
  data_catalog_encryption_settings {
    encryption_at_rest {
      catalog_encryption_mode = "DISABLED"
    }
    connection_password_encryption {
      return_connection_password_encrypted = true
      aws_kms_key_id = "arn:aws:kms:us-east-1:111122223333:key/12345678-1234-1234-1234-123456789abc"
    }
  }
}

# MOOLE_CR_AWS_94 | 5/5 | passwords off keyed instance
# Expected FAIL for the target rule
resource "aws_glue_data_catalog_encryption_settings" "subject_94_5" {
  for_each = { primary = true }
  data_catalog_encryption_settings {
    encryption_at_rest {
      catalog_encryption_mode = "SSE-KMS"
      sse_aws_kms_key_id = "arn:aws:kms:us-east-1:111122223333:key/12345678-1234-1234-1234-123456789abc"
    }
    connection_password_encryption {
      return_connection_password_encrypted = false
    }
  }
}

# MOOLE_CR_AWS_99 | 1/5 | disabled
# Expected FAIL for the target rule
resource "aws_glue_security_configuration" "subject_99_1" {
  name = "example"
  encryption_configuration {
    s3_encryption {
      s3_encryption_mode = "DISABLED"
    }
    cloudwatch_encryption {
      cloudwatch_encryption_mode = "DISABLED"
    }
    job_bookmarks_encryption {
      job_bookmarks_encryption_mode = "DISABLED"
    }
  }
}

# MOOLE_CR_AWS_99 | 2/5 | disabled single instance
# Expected FAIL for the target rule
resource "aws_glue_security_configuration" "subject_99_2" {
  count = 1
  name = "example"
  encryption_configuration {
    s3_encryption {
      s3_encryption_mode = "DISABLED"
    }
    cloudwatch_encryption {
      cloudwatch_encryption_mode = "DISABLED"
    }
    job_bookmarks_encryption {
      job_bookmarks_encryption_mode = "DISABLED"
    }
  }
}

# MOOLE_CR_AWS_99 | 3/5 | disabled keyed instance
# Expected FAIL for the target rule
resource "aws_glue_security_configuration" "subject_99_3" {
  for_each = { primary = true }
  name = "example"
  encryption_configuration {
    s3_encryption {
      s3_encryption_mode = "DISABLED"
    }
    cloudwatch_encryption {
      cloudwatch_encryption_mode = "DISABLED"
    }
    job_bookmarks_encryption {
      job_bookmarks_encryption_mode = "DISABLED"
    }
  }
}

# MOOLE_CR_AWS_99 | 4/5 | disabled conditional instance
# Expected FAIL for the target rule
resource "aws_glue_security_configuration" "subject_99_4" {
  count = true ? 1 : 0
  name = "example"
  encryption_configuration {
    s3_encryption {
      s3_encryption_mode = "DISABLED"
    }
    cloudwatch_encryption {
      cloudwatch_encryption_mode = "DISABLED"
    }
    job_bookmarks_encryption {
      job_bookmarks_encryption_mode = "DISABLED"
    }
  }
}

# MOOLE_CR_AWS_99 | 5/5 | disabled set instance
# Expected FAIL for the target rule
resource "aws_glue_security_configuration" "subject_99_5" {
  for_each = toset(["primary"])
  name = "example"
  encryption_configuration {
    s3_encryption {
      s3_encryption_mode = "DISABLED"
    }
    cloudwatch_encryption {
      cloudwatch_encryption_mode = "DISABLED"
    }
    job_bookmarks_encryption {
      job_bookmarks_encryption_mode = "DISABLED"
    }
  }
}

# MOOLE2_CR_AWS_3 | 1/5 | none
# Expected FAIL for the target rule
resource "aws_guardduty_detector" "subject_v3_1" {
  enable = true
}

resource "aws_guardduty_organization_configuration" "org_v3_1" {
  detector_id = aws_guardduty_detector.subject_v3_1.id
  auto_enable_organization_members = "NONE"
}

# MOOLE2_CR_AWS_3 | 2/5 | detector off
# Expected FAIL for the target rule
resource "aws_guardduty_detector" "subject_v3_2" {
  enable = false
}

resource "aws_guardduty_organization_configuration" "org_v3_2" {
  detector_id = aws_guardduty_detector.subject_v3_2.id
  auto_enable_organization_members = "ALL"
}

# MOOLE2_CR_AWS_3 | 3/5 | none single instance
# Expected FAIL for the target rule
resource "aws_guardduty_detector" "subject_v3_3" {
  count = 1
  enable = true
}

resource "aws_guardduty_organization_configuration" "org_v3_3" {
  detector_id = aws_guardduty_detector.subject_v3_3[0].id
  auto_enable_organization_members = "NONE"
}

# MOOLE2_CR_AWS_3 | 4/5 | detector off keyed instance
# Expected FAIL for the target rule
resource "aws_guardduty_detector" "subject_v3_4" {
  for_each = { primary = true }
  enable = false
}

resource "aws_guardduty_organization_configuration" "org_v3_4" {
  detector_id = aws_guardduty_detector.subject_v3_4["primary"].id
  auto_enable_organization_members = "ALL"
}

# MOOLE2_CR_AWS_3 | 5/5 | none conditional instance
# Expected FAIL for the target rule
resource "aws_guardduty_detector" "subject_v3_5" {
  count = true ? 1 : 0
  enable = true
}

resource "aws_guardduty_organization_configuration" "org_v3_5" {
  detector_id = aws_guardduty_detector.subject_v3_5[0].id
  auto_enable_organization_members = "NONE"
}

# MOOLE_CR_AWS_238 | 1/5 | disabled
# Expected FAIL for the target rule
resource "aws_guardduty_detector" "subject_238_1" {
  enable = false
}

# MOOLE_CR_AWS_238 | 2/5 | local disabled
# Expected FAIL for the target rule
locals {
  example_238_2 = false
}

resource "aws_guardduty_detector" "subject_238_2" {
  enable = local.example_238_2
}

# MOOLE_CR_AWS_238 | 3/5 | disabled single instance
# Expected FAIL for the target rule
resource "aws_guardduty_detector" "subject_238_3" {
  count = 1
  enable = false
}

# MOOLE_CR_AWS_238 | 4/5 | local disabled keyed instance
# Expected FAIL for the target rule
locals {
  example_238_4 = false
}

resource "aws_guardduty_detector" "subject_238_4" {
  for_each = { primary = true }
  enable = local.example_238_4
}

# MOOLE_CR_AWS_238 | 5/5 | disabled conditional instance
# Expected FAIL for the target rule
resource "aws_guardduty_detector" "subject_238_5" {
  count = true ? 1 : 0
  enable = false
}
