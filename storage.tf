# Static tests for Moole Terraform AWS rules. Do not apply.

# MOOLE_CR_AWS_392 | 1/5 | allow acl
# Expected FAIL for the target rule
resource "aws_s3_access_point" "subject_392_1" {
  bucket = "fixture-bucket-392-1"
  name = "example"
  public_access_block_configuration {
    block_public_acls = false
    block_public_policy = true
    ignore_public_acls = true
    restrict_public_buckets = true
  }
}

# MOOLE_CR_AWS_392 | 2/5 | honor acl
# Expected FAIL for the target rule
resource "aws_s3_access_point" "subject_392_2" {
  bucket = "fixture-bucket-392-2"
  name = "example"
  public_access_block_configuration {
    block_public_acls = true
    block_public_policy = true
    ignore_public_acls = false
    restrict_public_buckets = true
  }
}

# MOOLE_CR_AWS_392 | 3/5 | allow public buckets
# Expected FAIL for the target rule
resource "aws_s3_access_point" "subject_392_3" {
  bucket = "fixture-bucket-392-3"
  name = "example"
  public_access_block_configuration {
    block_public_acls = true
    block_public_policy = true
    ignore_public_acls = true
    restrict_public_buckets = false
  }
}

# MOOLE_CR_AWS_392 | 4/5 | allow acl single instance
# Expected FAIL for the target rule
resource "aws_s3_access_point" "subject_392_4" {
  count = 1
  bucket = "fixture-bucket-392-4"
  name = "example"
  public_access_block_configuration {
    block_public_acls = false
    block_public_policy = true
    ignore_public_acls = true
    restrict_public_buckets = true
  }
}

# MOOLE_CR_AWS_392 | 5/5 | honor acl keyed instance
# Expected FAIL for the target rule
resource "aws_s3_access_point" "subject_392_5" {
  for_each = { primary = true }
  bucket = "fixture-bucket-392-5"
  name = "example"
  public_access_block_configuration {
    block_public_acls = true
    block_public_policy = true
    ignore_public_acls = false
    restrict_public_buckets = true
  }
}

# MOOLE_CR_AWS_18 | 1/5 | absent
# Expected FAIL for the target rule
resource "aws_s3_bucket" "subject_18_1" {
  bucket = "fixture-bucket-18-1"
}

# MOOLE_CR_AWS_18 | 2/5 | absent single instance
# Expected FAIL for the target rule
resource "aws_s3_bucket" "subject_18_2" {
  count = 1
  bucket = "fixture-bucket-18-2"
}

# MOOLE_CR_AWS_18 | 3/5 | absent keyed instance
# Expected FAIL for the target rule
resource "aws_s3_bucket" "subject_18_3" {
  for_each = { primary = true }
  bucket = "fixture-bucket-18-3"
}

# MOOLE_CR_AWS_18 | 4/5 | absent conditional instance
# Expected FAIL for the target rule
resource "aws_s3_bucket" "subject_18_4" {
  count = true ? 1 : 0
  bucket = "fixture-bucket-18-4"
}

# MOOLE_CR_AWS_18 | 5/5 | absent set instance
# Expected FAIL for the target rule
resource "aws_s3_bucket" "subject_18_5" {
  for_each = toset(["primary"])
  bucket = "fixture-bucket-18-5"
}

# MOOLE2_CR_AWS_65 | 1/5 | noncompliant
# Expected FAIL for the target rule
resource "aws_s3_bucket_ownership_controls" "subject_v65_1" {
  bucket = "fixture-bucket-v65-1"
  rule {
    object_ownership = "ObjectWriter"
  }
}

# MOOLE2_CR_AWS_65 | 2/5 | owner preferred
# Expected FAIL for the target rule
locals {
  example_v65_2 = "BucketOwnerPreferred"
}

resource "aws_s3_bucket_ownership_controls" "subject_v65_2" {
  bucket = "fixture-bucket-v65-2"
  rule {
    object_ownership = local.example_v65_2
  }
}

# MOOLE2_CR_AWS_65 | 3/5 | noncompliant single instance
# Expected FAIL for the target rule
resource "aws_s3_bucket_ownership_controls" "subject_v65_3" {
  count = 1
  bucket = "fixture-bucket-v65-3"
  rule {
    object_ownership = "ObjectWriter"
  }
}

# MOOLE2_CR_AWS_65 | 4/5 | local noncompliant keyed instance
# Expected FAIL for the target rule
locals {
  example_v65_4 = "ObjectWriter"
}

resource "aws_s3_bucket_ownership_controls" "subject_v65_4" {
  for_each = { primary = true }
  bucket = "fixture-bucket-v65-4"
  rule {
    object_ownership = local.example_v65_4
  }
}

# MOOLE2_CR_AWS_65 | 5/5 | noncompliant conditional instance
# Expected FAIL for the target rule
resource "aws_s3_bucket_ownership_controls" "subject_v65_5" {
  count = true ? 1 : 0
  bucket = "fixture-bucket-v65-5"
  rule {
    object_ownership = "ObjectWriter"
  }
}

# MOOLE_CR_AWS_70 | 1/5 | everyone
# Expected FAIL for the target rule
resource "aws_s3_bucket_policy" "subject_70_1" {
  bucket = "fixture-bucket-70-1"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "s3:GetObject", "Resource" = "arn:aws:s3:::fixture-bucket-70-1/*", "Principal" = "*" }] })
}

# MOOLE_CR_AWS_70 | 2/5 | aws wildcard
# Expected FAIL for the target rule
resource "aws_s3_bucket_policy" "subject_70_2" {
  bucket = "fixture-bucket-70-2"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "s3:GetObject", "Resource" = "arn:aws:s3:::fixture-bucket-70-2/*", "Principal" = { "AWS" = "*" } }] })
}

# MOOLE_CR_AWS_70 | 3/5 | everyone single instance
# Expected FAIL for the target rule
resource "aws_s3_bucket_policy" "subject_70_3" {
  count = 1
  bucket = "fixture-bucket-70-3"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "s3:GetObject", "Resource" = "arn:aws:s3:::fixture-bucket-70-3/*", "Principal" = "*" }] })
}

# MOOLE_CR_AWS_70 | 4/5 | aws wildcard keyed instance
# Expected FAIL for the target rule
resource "aws_s3_bucket_policy" "subject_70_4" {
  for_each = { primary = true }
  bucket = "fixture-bucket-70-4"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "s3:GetObject", "Resource" = "arn:aws:s3:::fixture-bucket-70-4/*", "Principal" = { "AWS" = "*" } }] })
}

# MOOLE_CR_AWS_70 | 5/5 | everyone conditional instance
# Expected FAIL for the target rule
resource "aws_s3_bucket_policy" "subject_70_5" {
  count = true ? 1 : 0
  bucket = "fixture-bucket-70-5"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "s3:GetObject", "Resource" = "arn:aws:s3:::fixture-bucket-70-5/*", "Principal" = "*" }] })
}

# MOOLE2_CR_AWS_6 | 1/5 | none
# Expected FAIL for the target rule
resource "aws_s3_bucket" "subject_v6_1" {
  bucket = "fixture-bucket-v6-1"
}

# MOOLE2_CR_AWS_6 | 2/5 | none single instance
# Expected FAIL for the target rule
resource "aws_s3_bucket" "subject_v6_2" {
  count = 1
  bucket = "fixture-bucket-v6-2"
}

# MOOLE2_CR_AWS_6 | 3/5 | none keyed instance
# Expected FAIL for the target rule
resource "aws_s3_bucket" "subject_v6_3" {
  for_each = { primary = true }
  bucket = "fixture-bucket-v6-3"
}

# MOOLE2_CR_AWS_6 | 4/5 | none conditional instance
# Expected FAIL for the target rule
resource "aws_s3_bucket" "subject_v6_4" {
  count = true ? 1 : 0
  bucket = "fixture-bucket-v6-4"
}

# MOOLE2_CR_AWS_6 | 5/5 | none set instance
# Expected FAIL for the target rule
resource "aws_s3_bucket" "subject_v6_5" {
  for_each = toset(["primary"])
  bucket = "fixture-bucket-v6-5"
}

# MOOLE_CR_AWS_53 | 1/5 | allow acl
# Expected FAIL for the target rule
resource "aws_s3_bucket_public_access_block" "subject_53_1" {
  bucket = "fixture-bucket-53-1"
  block_public_acls = false
  block_public_policy = true
  ignore_public_acls = true
  restrict_public_buckets = true
}

# MOOLE_CR_AWS_53 | 2/5 | honor acl
# Expected FAIL for the target rule
resource "aws_s3_bucket_public_access_block" "subject_53_2" {
  bucket = "fixture-bucket-53-2"
  block_public_acls = true
  block_public_policy = true
  ignore_public_acls = false
  restrict_public_buckets = true
}

# MOOLE_CR_AWS_53 | 3/5 | allow public buckets
# Expected FAIL for the target rule
resource "aws_s3_bucket_public_access_block" "subject_53_3" {
  bucket = "fixture-bucket-53-3"
  block_public_acls = true
  block_public_policy = true
  ignore_public_acls = true
  restrict_public_buckets = false
}

# MOOLE_CR_AWS_53 | 4/5 | defaults
# Expected FAIL for the target rule
resource "aws_s3_bucket_public_access_block" "subject_53_4" {
  bucket = "fixture-bucket-53-4"
}

# MOOLE_CR_AWS_53 | 5/5 | allow acl single instance
# Expected FAIL for the target rule
resource "aws_s3_bucket_public_access_block" "subject_53_5" {
  count = 1
  bucket = "fixture-bucket-53-5"
  block_public_acls = false
  block_public_policy = true
  ignore_public_acls = true
  restrict_public_buckets = true
}

# MOOLE_CR_AWS_20 | 1/5 | public read
# Expected FAIL for the target rule
resource "aws_s3_bucket" "subject_20_1" {
  bucket = "fixture-bucket-20-1"
  acl = "public-read"
}

resource "aws_s3_bucket_ownership_controls" "ownership_20_1" {
  bucket = aws_s3_bucket.subject_20_1.id
  rule {
    object_ownership = "ObjectWriter"
  }
}

resource "aws_s3_bucket_public_access_block" "controls_20_1" {
  block_public_acls = false
  block_public_policy = true
  ignore_public_acls = false
  restrict_public_buckets = true
  bucket = aws_s3_bucket.subject_20_1.id
}

# MOOLE_CR_AWS_20 | 2/5 | public write
# Expected FAIL for the target rule
resource "aws_s3_bucket" "subject_20_2" {
  bucket = "fixture-bucket-20-2"
  acl = "public-read-write"
}

resource "aws_s3_bucket_ownership_controls" "ownership_20_2" {
  bucket = aws_s3_bucket.subject_20_2.id
  rule {
    object_ownership = "ObjectWriter"
  }
}

resource "aws_s3_bucket_public_access_block" "controls_20_2" {
  block_public_acls = false
  block_public_policy = true
  ignore_public_acls = false
  restrict_public_buckets = true
  bucket = aws_s3_bucket.subject_20_2.id
}

# MOOLE_CR_AWS_20 | 3/5 | public read single instance
# Expected FAIL for the target rule
resource "aws_s3_bucket" "subject_20_3" {
  count = 1
  bucket = "fixture-bucket-20-3"
  acl = "public-read"
}

resource "aws_s3_bucket_ownership_controls" "ownership_20_3" {
  bucket = aws_s3_bucket.subject_20_3[0].id
  rule {
    object_ownership = "ObjectWriter"
  }
}

resource "aws_s3_bucket_public_access_block" "controls_20_3" {
  block_public_acls = false
  block_public_policy = true
  ignore_public_acls = false
  restrict_public_buckets = true
  bucket = aws_s3_bucket.subject_20_3[0].id
}

# MOOLE_CR_AWS_20 | 4/5 | public write keyed instance
# Expected FAIL for the target rule
resource "aws_s3_bucket" "subject_20_4" {
  for_each = { primary = true }
  bucket = "fixture-bucket-20-4"
  acl = "public-read-write"
}

resource "aws_s3_bucket_ownership_controls" "ownership_20_4" {
  bucket = aws_s3_bucket.subject_20_4["primary"].id
  rule {
    object_ownership = "ObjectWriter"
  }
}

resource "aws_s3_bucket_public_access_block" "controls_20_4" {
  block_public_acls = false
  block_public_policy = true
  ignore_public_acls = false
  restrict_public_buckets = true
  bucket = aws_s3_bucket.subject_20_4["primary"].id
}

# MOOLE_CR_AWS_20 | 5/5 | public read conditional instance
# Expected FAIL for the target rule
resource "aws_s3_bucket" "subject_20_5" {
  count = true ? 1 : 0
  bucket = "fixture-bucket-20-5"
  acl = "public-read"
}

resource "aws_s3_bucket_ownership_controls" "ownership_20_5" {
  bucket = aws_s3_bucket.subject_20_5[0].id
  rule {
    object_ownership = "ObjectWriter"
  }
}

resource "aws_s3_bucket_public_access_block" "controls_20_5" {
  block_public_acls = false
  block_public_policy = true
  ignore_public_acls = false
  restrict_public_buckets = true
  bucket = aws_s3_bucket.subject_20_5[0].id
}

# MOOLE_CR_AWS_57 | 1/5 | public write
# Expected FAIL for the target rule
resource "aws_s3_bucket" "subject_57_1" {
  bucket = "fixture-bucket-57-1"
  acl = "public-read-write"
}

resource "aws_s3_bucket_ownership_controls" "ownership_57_1" {
  bucket = aws_s3_bucket.subject_57_1.id
  rule {
    object_ownership = "ObjectWriter"
  }
}

resource "aws_s3_bucket_public_access_block" "controls_57_1" {
  block_public_acls = false
  block_public_policy = true
  ignore_public_acls = false
  restrict_public_buckets = true
  bucket = aws_s3_bucket.subject_57_1.id
}

# MOOLE_CR_AWS_57 | 2/5 | public write single instance
# Expected FAIL for the target rule
resource "aws_s3_bucket" "subject_57_2" {
  count = 1
  bucket = "fixture-bucket-57-2"
  acl = "public-read-write"
}

resource "aws_s3_bucket_ownership_controls" "ownership_57_2" {
  bucket = aws_s3_bucket.subject_57_2[0].id
  rule {
    object_ownership = "ObjectWriter"
  }
}

resource "aws_s3_bucket_public_access_block" "controls_57_2" {
  block_public_acls = false
  block_public_policy = true
  ignore_public_acls = false
  restrict_public_buckets = true
  bucket = aws_s3_bucket.subject_57_2[0].id
}

# MOOLE_CR_AWS_57 | 3/5 | public write keyed instance
# Expected FAIL for the target rule
resource "aws_s3_bucket" "subject_57_3" {
  for_each = { primary = true }
  bucket = "fixture-bucket-57-3"
  acl = "public-read-write"
}

resource "aws_s3_bucket_ownership_controls" "ownership_57_3" {
  bucket = aws_s3_bucket.subject_57_3["primary"].id
  rule {
    object_ownership = "ObjectWriter"
  }
}

resource "aws_s3_bucket_public_access_block" "controls_57_3" {
  block_public_acls = false
  block_public_policy = true
  ignore_public_acls = false
  restrict_public_buckets = true
  bucket = aws_s3_bucket.subject_57_3["primary"].id
}

# MOOLE_CR_AWS_57 | 4/5 | public write conditional instance
# Expected FAIL for the target rule
resource "aws_s3_bucket" "subject_57_4" {
  count = true ? 1 : 0
  bucket = "fixture-bucket-57-4"
  acl = "public-read-write"
}

resource "aws_s3_bucket_ownership_controls" "ownership_57_4" {
  bucket = aws_s3_bucket.subject_57_4[0].id
  rule {
    object_ownership = "ObjectWriter"
  }
}

resource "aws_s3_bucket_public_access_block" "controls_57_4" {
  block_public_acls = false
  block_public_policy = true
  ignore_public_acls = false
  restrict_public_buckets = true
  bucket = aws_s3_bucket.subject_57_4[0].id
}

# MOOLE_CR_AWS_57 | 5/5 | public write set instance
# Expected FAIL for the target rule
resource "aws_s3_bucket" "subject_57_5" {
  for_each = toset(["primary"])
  bucket = "fixture-bucket-57-5"
  acl = "public-read-write"
}

resource "aws_s3_bucket_ownership_controls" "ownership_57_5" {
  bucket = aws_s3_bucket.subject_57_5["primary"].id
  rule {
    object_ownership = "ObjectWriter"
  }
}

resource "aws_s3_bucket_public_access_block" "controls_57_5" {
  block_public_acls = false
  block_public_policy = true
  ignore_public_acls = false
  restrict_public_buckets = true
  bucket = aws_s3_bucket.subject_57_5["primary"].id
}

# MOOLE_CR_AWS_379 | 1/5 | objects only
# Expected FAIL for the target rule
resource "aws_s3_bucket" "subject_379_1" {
  bucket = "fixture-bucket-379-1"
}

resource "aws_s3_bucket_policy" "transport_379_1" {
  bucket = aws_s3_bucket.subject_379_1.id
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Deny", "Action" = "s3:*", "Resource" = "arn:aws:s3:::fixture-bucket-379-1/*", "Principal" = "*", "Condition" = { "Bool" = { "aws:SecureTransport" = "false" } } }] })
}

# MOOLE_CR_AWS_379 | 2/5 | bucket only
# Expected FAIL for the target rule
resource "aws_s3_bucket" "subject_379_2" {
  bucket = "fixture-bucket-379-2"
}

resource "aws_s3_bucket_policy" "transport_379_2" {
  bucket = aws_s3_bucket.subject_379_2.id
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Deny", "Action" = "s3:*", "Resource" = "arn:aws:s3:::fixture-bucket-379-2", "Principal" = "*", "Condition" = { "Bool" = { "aws:SecureTransport" = "false" } } }] })
}

# MOOLE_CR_AWS_379 | 3/5 | reversed
# Expected FAIL for the target rule
resource "aws_s3_bucket" "subject_379_3" {
  bucket = "fixture-bucket-379-3"
}

resource "aws_s3_bucket_policy" "transport_379_3" {
  bucket = aws_s3_bucket.subject_379_3.id
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Deny", "Action" = "s3:*", "Resource" = ["arn:aws:s3:::fixture-bucket-379-3", "arn:aws:s3:::fixture-bucket-379-3/*"], "Principal" = "*", "Condition" = { "Bool" = { "aws:SecureTransport" = "true" } } }] })
}

# MOOLE_CR_AWS_379 | 4/5 | objects only single instance
# Expected FAIL for the target rule
resource "aws_s3_bucket" "subject_379_4" {
  count = 1
  bucket = "fixture-bucket-379-4"
}

resource "aws_s3_bucket_policy" "transport_379_4" {
  bucket = aws_s3_bucket.subject_379_4[0].id
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Deny", "Action" = "s3:*", "Resource" = "arn:aws:s3:::fixture-bucket-379-4/*", "Principal" = "*", "Condition" = { "Bool" = { "aws:SecureTransport" = "false" } } }] })
}

# MOOLE_CR_AWS_379 | 5/5 | bucket only keyed instance
# Expected FAIL for the target rule
resource "aws_s3_bucket" "subject_379_5" {
  for_each = { primary = true }
  bucket = "fixture-bucket-379-5"
}

resource "aws_s3_bucket_policy" "transport_379_5" {
  bucket = aws_s3_bucket.subject_379_5["primary"].id
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Deny", "Action" = "s3:*", "Resource" = "arn:aws:s3:::fixture-bucket-379-5", "Principal" = "*", "Condition" = { "Bool" = { "aws:SecureTransport" = "false" } } }] })
}

# MOOLE_CR_AWS_21 | 1/5 | omitted
# Expected FAIL for the target rule
resource "aws_s3_bucket" "subject_21_1" {
  bucket = "fixture-bucket-21-1"
}

# MOOLE_CR_AWS_21 | 2/5 | disabled
# Expected FAIL for the target rule
resource "aws_s3_bucket" "subject_21_2" {
  bucket = "fixture-bucket-21-2"
  versioning {
    enabled = false
  }
}

# MOOLE_CR_AWS_21 | 3/5 | suspended
# Expected FAIL for the target rule
resource "aws_s3_bucket" "subject_21_3" {
  bucket = "fixture-bucket-21-3"
}

resource "aws_s3_bucket_versioning" "protection_21_3" {
  bucket = aws_s3_bucket.subject_21_3.id
  versioning_configuration {
    status = "Suspended"
  }
}

# MOOLE_CR_AWS_21 | 4/5 | omitted single instance
# Expected FAIL for the target rule
resource "aws_s3_bucket" "subject_21_4" {
  count = 1
  bucket = "fixture-bucket-21-4"
}

# MOOLE_CR_AWS_21 | 5/5 | disabled keyed instance
# Expected FAIL for the target rule
resource "aws_s3_bucket" "subject_21_5" {
  for_each = { primary = true }
  bucket = "fixture-bucket-21-5"
  versioning {
    enabled = false
  }
}
