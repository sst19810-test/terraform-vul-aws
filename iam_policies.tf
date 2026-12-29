# Static tests for Moole Terraform AWS rules. Do not apply.

# MOOLE_CR_AWS_287 | 1/5 | broad allow
# Expected FAIL for the target rule
resource "aws_iam_policy" "subject_287_1" {
  name = "example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "iam:CreateAccessKey", "Resource" = "*" }] })
}

# MOOLE_CR_AWS_287 | 2/5 | mixed actions
# Expected FAIL for the target rule
resource "aws_iam_policy" "subject_287_2" {
  name = "example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = ["iam:CreateAccessKey", "sts:GetCallerIdentity"], "Resource" = "*" }] })
}

# MOOLE_CR_AWS_287 | 3/5 | broad allow single instance
# Expected FAIL for the target rule
resource "aws_iam_policy" "subject_287_3" {
  count = 1
  name = "example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "iam:CreateAccessKey", "Resource" = "*" }] })
}

# MOOLE_CR_AWS_287 | 4/5 | mixed actions keyed instance
# Expected FAIL for the target rule
resource "aws_iam_policy" "subject_287_4" {
  for_each = { primary = true }
  name = "example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = ["iam:CreateAccessKey", "sts:GetCallerIdentity"], "Resource" = "*" }] })
}

# MOOLE_CR_AWS_287 | 5/5 | broad allow conditional instance
# Expected FAIL for the target rule
resource "aws_iam_policy" "subject_287_5" {
  count = true ? 1 : 0
  name = "example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "iam:CreateAccessKey", "Resource" = "*" }] })
}

# MOOLE_CR_AWS_288 | 1/5 | broad allow
# Expected FAIL for the target rule
resource "aws_iam_policy" "subject_288_1" {
  name = "example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "s3:GetObject", "Resource" = "*" }] })
}

# MOOLE_CR_AWS_288 | 2/5 | mixed actions
# Expected FAIL for the target rule
resource "aws_iam_policy" "subject_288_2" {
  name = "example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = ["s3:GetObject", "sts:GetCallerIdentity"], "Resource" = "*" }] })
}

# MOOLE_CR_AWS_288 | 3/5 | broad allow single instance
# Expected FAIL for the target rule
resource "aws_iam_policy" "subject_288_3" {
  count = 1
  name = "example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "s3:GetObject", "Resource" = "*" }] })
}

# MOOLE_CR_AWS_288 | 4/5 | mixed actions keyed instance
# Expected FAIL for the target rule
resource "aws_iam_policy" "subject_288_4" {
  for_each = { primary = true }
  name = "example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = ["s3:GetObject", "sts:GetCallerIdentity"], "Resource" = "*" }] })
}

# MOOLE_CR_AWS_288 | 5/5 | broad allow conditional instance
# Expected FAIL for the target rule
resource "aws_iam_policy" "subject_288_5" {
  count = true ? 1 : 0
  name = "example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "s3:GetObject", "Resource" = "*" }] })
}

# MOOLE2_CR_AWS_40 | 1/5 | broad allow
# Expected FAIL for the target rule
resource "aws_iam_policy" "subject_v40_1" {
  name = "example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "iam:*", "Resource" = "*" }] })
}

# MOOLE2_CR_AWS_40 | 2/5 | mixed actions
# Expected FAIL for the target rule
resource "aws_iam_policy" "subject_v40_2" {
  name = "example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = ["iam:*", "sts:GetCallerIdentity"], "Resource" = "*" }] })
}

# MOOLE2_CR_AWS_40 | 3/5 | broad allow single instance
# Expected FAIL for the target rule
resource "aws_iam_policy" "subject_v40_3" {
  count = 1
  name = "example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "iam:*", "Resource" = "*" }] })
}

# MOOLE2_CR_AWS_40 | 4/5 | mixed actions keyed instance
# Expected FAIL for the target rule
resource "aws_iam_policy" "subject_v40_4" {
  for_each = { primary = true }
  name = "example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = ["iam:*", "sts:GetCallerIdentity"], "Resource" = "*" }] })
}

# MOOLE2_CR_AWS_40 | 5/5 | broad allow conditional instance
# Expected FAIL for the target rule
resource "aws_iam_policy" "subject_v40_5" {
  count = true ? 1 : 0
  name = "example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "iam:*", "Resource" = "*" }] })
}

# MOOLE_CR_AWS_289 | 1/5 | broad allow
# Expected FAIL for the target rule
resource "aws_iam_policy" "subject_289_1" {
  name = "example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "iam:AttachUserPolicy", "Resource" = "*" }] })
}

# MOOLE_CR_AWS_289 | 2/5 | mixed actions
# Expected FAIL for the target rule
resource "aws_iam_policy" "subject_289_2" {
  name = "example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = ["iam:AttachUserPolicy", "sts:GetCallerIdentity"], "Resource" = "*" }] })
}

# MOOLE_CR_AWS_289 | 3/5 | broad allow single instance
# Expected FAIL for the target rule
resource "aws_iam_policy" "subject_289_3" {
  count = 1
  name = "example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "iam:AttachUserPolicy", "Resource" = "*" }] })
}

# MOOLE_CR_AWS_289 | 4/5 | mixed actions keyed instance
# Expected FAIL for the target rule
resource "aws_iam_policy" "subject_289_4" {
  for_each = { primary = true }
  name = "example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = ["iam:AttachUserPolicy", "sts:GetCallerIdentity"], "Resource" = "*" }] })
}

# MOOLE_CR_AWS_289 | 5/5 | broad allow conditional instance
# Expected FAIL for the target rule
resource "aws_iam_policy" "subject_289_5" {
  count = true ? 1 : 0
  name = "example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "iam:AttachUserPolicy", "Resource" = "*" }] })
}

# MOOLE_CR_AWS_286 | 1/5 | broad allow
# Expected FAIL for the target rule
resource "aws_iam_policy" "subject_286_1" {
  name = "example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "iam:CreatePolicyVersion", "Resource" = "*" }] })
}

# MOOLE_CR_AWS_286 | 2/5 | mixed actions
# Expected FAIL for the target rule
resource "aws_iam_policy" "subject_286_2" {
  name = "example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = ["iam:CreatePolicyVersion", "sts:GetCallerIdentity"], "Resource" = "*" }] })
}

# MOOLE_CR_AWS_286 | 3/5 | broad allow single instance
# Expected FAIL for the target rule
resource "aws_iam_policy" "subject_286_3" {
  count = 1
  name = "example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "iam:CreatePolicyVersion", "Resource" = "*" }] })
}

# MOOLE_CR_AWS_286 | 4/5 | mixed actions keyed instance
# Expected FAIL for the target rule
resource "aws_iam_policy" "subject_286_4" {
  for_each = { primary = true }
  name = "example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = ["iam:CreatePolicyVersion", "sts:GetCallerIdentity"], "Resource" = "*" }] })
}

# MOOLE_CR_AWS_286 | 5/5 | broad allow conditional instance
# Expected FAIL for the target rule
resource "aws_iam_policy" "subject_286_5" {
  count = true ? 1 : 0
  name = "example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "iam:CreatePolicyVersion", "Resource" = "*" }] })
}

# MOOLE_CR_AWS_355 | 1/5 | broad allow
# Expected FAIL for the target rule
resource "aws_iam_policy" "subject_355_1" {
  name = "example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "s3:GetObject", "Resource" = "*" }] })
}

# MOOLE_CR_AWS_355 | 2/5 | mixed actions
# Expected FAIL for the target rule
resource "aws_iam_policy" "subject_355_2" {
  name = "example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = ["s3:GetObject", "sts:GetCallerIdentity"], "Resource" = "*" }] })
}

# MOOLE_CR_AWS_355 | 3/5 | broad allow single instance
# Expected FAIL for the target rule
resource "aws_iam_policy" "subject_355_3" {
  count = 1
  name = "example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "s3:GetObject", "Resource" = "*" }] })
}

# MOOLE_CR_AWS_355 | 4/5 | mixed actions keyed instance
# Expected FAIL for the target rule
resource "aws_iam_policy" "subject_355_4" {
  for_each = { primary = true }
  name = "example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = ["s3:GetObject", "sts:GetCallerIdentity"], "Resource" = "*" }] })
}

# MOOLE_CR_AWS_355 | 5/5 | broad allow conditional instance
# Expected FAIL for the target rule
resource "aws_iam_policy" "subject_355_5" {
  count = true ? 1 : 0
  name = "example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "s3:GetObject", "Resource" = "*" }] })
}

# MOOLE_CR_AWS_290 | 1/5 | broad allow
# Expected FAIL for the target rule
resource "aws_iam_policy" "subject_290_1" {
  name = "example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "s3:PutObject", "Resource" = "*" }] })
}

# MOOLE_CR_AWS_290 | 2/5 | mixed actions
# Expected FAIL for the target rule
resource "aws_iam_policy" "subject_290_2" {
  name = "example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = ["s3:PutObject", "sts:GetCallerIdentity"], "Resource" = "*" }] })
}

# MOOLE_CR_AWS_290 | 3/5 | broad allow single instance
# Expected FAIL for the target rule
resource "aws_iam_policy" "subject_290_3" {
  count = 1
  name = "example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "s3:PutObject", "Resource" = "*" }] })
}

# MOOLE_CR_AWS_290 | 4/5 | mixed actions keyed instance
# Expected FAIL for the target rule
resource "aws_iam_policy" "subject_290_4" {
  for_each = { primary = true }
  name = "example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = ["s3:PutObject", "sts:GetCallerIdentity"], "Resource" = "*" }] })
}

# MOOLE_CR_AWS_290 | 5/5 | broad allow conditional instance
# Expected FAIL for the target rule
resource "aws_iam_policy" "subject_290_5" {
  count = true ? 1 : 0
  name = "example"
  policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "s3:PutObject", "Resource" = "*" }] })
}

# MOOLE_CR_AWS_283 | 1/5 | public
# Expected FAIL for the target rule
data "aws_iam_policy_document" "subject_283_1" {
  statement {
    effect = "Allow"
    actions = ["s3:GetObject"]
    resources = ["arn:aws:s3:::example-fixture-bucket/*"]
    principals {
      type = "*"
      identifiers = ["*"]
    }
  }
}

# MOOLE_CR_AWS_283 | 2/5 | aws any
# Expected FAIL for the target rule
data "aws_iam_policy_document" "subject_283_2" {
  statement {
    effect = "Allow"
    actions = ["s3:GetObject"]
    resources = ["arn:aws:s3:::example-fixture-bucket/*"]
    principals {
      type = "AWS"
      identifiers = ["*"]
    }
  }
}

# MOOLE_CR_AWS_283 | 3/5 | public single instance
# Expected FAIL for the target rule
data "aws_iam_policy_document" "subject_283_3" {
  count = 1
  statement {
    effect = "Allow"
    actions = ["s3:GetObject"]
    resources = ["arn:aws:s3:::example-fixture-bucket/*"]
    principals {
      type = "*"
      identifiers = ["*"]
    }
  }
}

# MOOLE_CR_AWS_283 | 4/5 | aws any keyed instance
# Expected FAIL for the target rule
data "aws_iam_policy_document" "subject_283_4" {
  for_each = { primary = true }
  statement {
    effect = "Allow"
    actions = ["s3:GetObject"]
    resources = ["arn:aws:s3:::example-fixture-bucket/*"]
    principals {
      type = "AWS"
      identifiers = ["*"]
    }
  }
}

# MOOLE_CR_AWS_283 | 5/5 | public conditional instance
# Expected FAIL for the target rule
data "aws_iam_policy_document" "subject_283_5" {
  count = true ? 1 : 0
  statement {
    effect = "Allow"
    actions = ["s3:GetObject"]
    resources = ["arn:aws:s3:::example-fixture-bucket/*"]
    principals {
      type = "*"
      identifiers = ["*"]
    }
  }
}
