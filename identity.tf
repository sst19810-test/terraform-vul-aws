# Static tests for Moole Terraform AWS rules. Do not apply.

# MOOLE_CR_AWS_358 | 1/5 | all repos
# Expected FAIL for the target rule
data "aws_iam_policy_document" "subject_358_1" {
  statement {
    effect = "Allow"
    actions = ["sts:AssumeRoleWithWebIdentity"]
    principals {
      type = "Federated"
      identifiers = ["arn:aws:iam::111122223333:oidc-provider/token.actions.githubusercontent.com"]
    }
    condition {
      test = "StringEquals"
      variable = "token.actions.githubusercontent.com:aud"
      values = ["sts.amazonaws.com"]
    }
    condition {
      test = "StringLike"
      variable = "token.actions.githubusercontent.com:sub"
      values = ["repo:*/*:*"]
    }
  }
}

# MOOLE_CR_AWS_358 | 2/5 | wildcard
# Expected FAIL for the target rule
data "aws_iam_policy_document" "subject_358_2" {
  statement {
    effect = "Allow"
    actions = ["sts:AssumeRoleWithWebIdentity"]
    principals {
      type = "Federated"
      identifiers = ["arn:aws:iam::111122223333:oidc-provider/token.actions.githubusercontent.com"]
    }
    condition {
      test = "StringEquals"
      variable = "token.actions.githubusercontent.com:aud"
      values = ["sts.amazonaws.com"]
    }
    condition {
      test = "StringLike"
      variable = "token.actions.githubusercontent.com:sub"
      values = ["*"]
    }
  }
}

# MOOLE_CR_AWS_358 | 3/5 | missing subject
# Expected FAIL for the target rule
data "aws_iam_policy_document" "subject_358_3" {
  statement {
    effect = "Allow"
    actions = ["sts:AssumeRoleWithWebIdentity"]
    principals {
      type = "Federated"
      identifiers = ["arn:aws:iam::111122223333:oidc-provider/token.actions.githubusercontent.com"]
    }
    condition {
      test = "StringEquals"
      variable = "token.actions.githubusercontent.com:aud"
      values = ["sts.amazonaws.com"]
    }
  }
}

# MOOLE_CR_AWS_358 | 4/5 | all repos single instance
# Expected FAIL for the target rule
data "aws_iam_policy_document" "subject_358_4" {
  count = 1
  statement {
    effect = "Allow"
    actions = ["sts:AssumeRoleWithWebIdentity"]
    principals {
      type = "Federated"
      identifiers = ["arn:aws:iam::111122223333:oidc-provider/token.actions.githubusercontent.com"]
    }
    condition {
      test = "StringEquals"
      variable = "token.actions.githubusercontent.com:aud"
      values = ["sts.amazonaws.com"]
    }
    condition {
      test = "StringLike"
      variable = "token.actions.githubusercontent.com:sub"
      values = ["repo:*/*:*"]
    }
  }
}

# MOOLE_CR_AWS_358 | 5/5 | wildcard keyed instance
# Expected FAIL for the target rule
data "aws_iam_policy_document" "subject_358_5" {
  for_each = { primary = true }
  statement {
    effect = "Allow"
    actions = ["sts:AssumeRoleWithWebIdentity"]
    principals {
      type = "Federated"
      identifiers = ["arn:aws:iam::111122223333:oidc-provider/token.actions.githubusercontent.com"]
    }
    condition {
      test = "StringEquals"
      variable = "token.actions.githubusercontent.com:aud"
      values = ["sts.amazonaws.com"]
    }
    condition {
      test = "StringLike"
      variable = "token.actions.githubusercontent.com:sub"
      values = ["*"]
    }
  }
}

# MOOLE_CR_AWS_393 | 1/5 | all repos
# Expected FAIL for the target rule
resource "aws_iam_role" "subject_393_1" {
  assume_role_policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "sts:AssumeRoleWithWebIdentity", "Principal" = { "Federated" = "arn:aws:iam::111122223333:oidc-provider/token.actions.githubusercontent.com" }, "Condition" = { "StringEquals" = { "token.actions.githubusercontent.com:aud" = "sts.amazonaws.com" }, "StringLike" = { "token.actions.githubusercontent.com:sub" = "repo:*/*:*" } } }] })
}

# MOOLE_CR_AWS_393 | 2/5 | all repos single instance
# Expected FAIL for the target rule
resource "aws_iam_role" "subject_393_2" {
  count = 1
  assume_role_policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "sts:AssumeRoleWithWebIdentity", "Principal" = { "Federated" = "arn:aws:iam::111122223333:oidc-provider/token.actions.githubusercontent.com" }, "Condition" = { "StringEquals" = { "token.actions.githubusercontent.com:aud" = "sts.amazonaws.com" }, "StringLike" = { "token.actions.githubusercontent.com:sub" = "repo:*/*:*" } } }] })
}

# MOOLE_CR_AWS_393 | 3/5 | all repos keyed instance
# Expected FAIL for the target rule
resource "aws_iam_role" "subject_393_3" {
  for_each = { primary = true }
  assume_role_policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "sts:AssumeRoleWithWebIdentity", "Principal" = { "Federated" = "arn:aws:iam::111122223333:oidc-provider/token.actions.githubusercontent.com" }, "Condition" = { "StringEquals" = { "token.actions.githubusercontent.com:aud" = "sts.amazonaws.com" }, "StringLike" = { "token.actions.githubusercontent.com:sub" = "repo:*/*:*" } } }] })
}

# MOOLE_CR_AWS_393 | 4/5 | all repos conditional instance
# Expected FAIL for the target rule
resource "aws_iam_role" "subject_393_4" {
  count = true ? 1 : 0
  assume_role_policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "sts:AssumeRoleWithWebIdentity", "Principal" = { "Federated" = "arn:aws:iam::111122223333:oidc-provider/token.actions.githubusercontent.com" }, "Condition" = { "StringEquals" = { "token.actions.githubusercontent.com:aud" = "sts.amazonaws.com" }, "StringLike" = { "token.actions.githubusercontent.com:sub" = "repo:*/*:*" } } }] })
}

# MOOLE_CR_AWS_393 | 5/5 | all repos set instance
# Expected FAIL for the target rule
resource "aws_iam_role" "subject_393_5" {
  for_each = toset(["primary"])
  assume_role_policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "sts:AssumeRoleWithWebIdentity", "Principal" = { "Federated" = "arn:aws:iam::111122223333:oidc-provider/token.actions.githubusercontent.com" }, "Condition" = { "StringEquals" = { "token.actions.githubusercontent.com:aud" = "sts.amazonaws.com" }, "StringLike" = { "token.actions.githubusercontent.com:sub" = "repo:*/*:*" } } }] })
}

# MOOLE_CR_AWS_167 | 1/5 | everyone
# Expected FAIL for the target rule
resource "aws_glacier_vault" "subject_167_1" {
  name = "example"
  access_policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "glacier:InitiateJob", "Resource" = "arn:aws:glacier:us-east-1:111122223333:vaults/example", "Principal" = "*" }] })
}

# MOOLE_CR_AWS_167 | 2/5 | aws wildcard
# Expected FAIL for the target rule
resource "aws_glacier_vault" "subject_167_2" {
  name = "example"
  access_policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "glacier:InitiateJob", "Resource" = "arn:aws:glacier:us-east-1:111122223333:vaults/example", "Principal" = { "AWS" = "*" } }] })
}

# MOOLE_CR_AWS_167 | 3/5 | everyone single instance
# Expected FAIL for the target rule
resource "aws_glacier_vault" "subject_167_3" {
  count = 1
  name = "example"
  access_policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "glacier:InitiateJob", "Resource" = "arn:aws:glacier:us-east-1:111122223333:vaults/example", "Principal" = "*" }] })
}

# MOOLE_CR_AWS_167 | 4/5 | aws wildcard keyed instance
# Expected FAIL for the target rule
resource "aws_glacier_vault" "subject_167_4" {
  for_each = { primary = true }
  name = "example"
  access_policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "glacier:InitiateJob", "Resource" = "arn:aws:glacier:us-east-1:111122223333:vaults/example", "Principal" = { "AWS" = "*" } }] })
}

# MOOLE_CR_AWS_167 | 5/5 | everyone conditional instance
# Expected FAIL for the target rule
resource "aws_glacier_vault" "subject_167_5" {
  count = true ? 1 : 0
  name = "example"
  access_policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "glacier:InitiateJob", "Resource" = "arn:aws:glacier:us-east-1:111122223333:vaults/example", "Principal" = "*" }] })
}

# MOOLE_CR_AWS_75 | 1/5 | missing
# Expected FAIL for the target rule
resource "aws_globalaccelerator_accelerator" "subject_75_1" {
  name = "example"
}

# MOOLE_CR_AWS_75 | 2/5 | disabled
# Expected FAIL for the target rule
resource "aws_globalaccelerator_accelerator" "subject_75_2" {
  name = "example"
  attributes {
    flow_logs_enabled = false
    flow_logs_s3_bucket = "example-fixture-bucket"
    flow_logs_s3_prefix = "flows/"
  }
}

# MOOLE_CR_AWS_75 | 3/5 | no bucket
# Expected FAIL for the target rule
resource "aws_globalaccelerator_accelerator" "subject_75_3" {
  name = "example"
  attributes {
    flow_logs_enabled = true
    flow_logs_s3_prefix = "flows/"
  }
}

# MOOLE_CR_AWS_75 | 4/5 | missing single instance
# Expected FAIL for the target rule
resource "aws_globalaccelerator_accelerator" "subject_75_4" {
  count = 1
  name = "example"
}

# MOOLE_CR_AWS_75 | 5/5 | disabled keyed instance
# Expected FAIL for the target rule
resource "aws_globalaccelerator_accelerator" "subject_75_5" {
  for_each = { primary = true }
  name = "example"
  attributes {
    flow_logs_enabled = false
    flow_logs_s3_bucket = "example-fixture-bucket"
    flow_logs_s3_prefix = "flows/"
  }
}

# MOOLE2_CR_AWS_56 | 1/5 | full
# Expected FAIL for the target rule
resource "aws_iam_role_policy_attachment" "subject_v56_1" {
  role = "example"
  policy_arn = "arn:aws:iam::aws:policy/IAMFullAccess"
}

# MOOLE2_CR_AWS_56 | 2/5 | local full
# Expected FAIL for the target rule
locals {
  example_v56_2 = "arn:aws:iam::aws:policy/IAMFullAccess"
}

resource "aws_iam_role_policy_attachment" "subject_v56_2" {
  role = "example"
  policy_arn = local.example_v56_2
}

# MOOLE2_CR_AWS_56 | 3/5 | full single instance
# Expected FAIL for the target rule
resource "aws_iam_role_policy_attachment" "subject_v56_3" {
  count = 1
  role = "example"
  policy_arn = "arn:aws:iam::aws:policy/IAMFullAccess"
}

# MOOLE2_CR_AWS_56 | 4/5 | local full keyed instance
# Expected FAIL for the target rule
locals {
  example_v56_4 = "arn:aws:iam::aws:policy/IAMFullAccess"
}

resource "aws_iam_role_policy_attachment" "subject_v56_4" {
  for_each = { primary = true }
  role = "example"
  policy_arn = local.example_v56_4
}

# MOOLE2_CR_AWS_56 | 5/5 | full conditional instance
# Expected FAIL for the target rule
resource "aws_iam_role_policy_attachment" "subject_v56_5" {
  count = true ? 1 : 0
  role = "example"
  policy_arn = "arn:aws:iam::aws:policy/IAMFullAccess"
}

# MOOLE_CR_AWS_40 | 1/5 | user
# Expected FAIL for the target rule
resource "aws_iam_policy_attachment" "subject_40_1" {
  name = "test"
  policy_arn = "arn:aws:iam::aws:policy/ReadOnlyAccess"
  users = ["example"]
}

# MOOLE_CR_AWS_40 | 2/5 | mixed
# Expected FAIL for the target rule
resource "aws_iam_policy_attachment" "subject_40_2" {
  name = "test"
  policy_arn = "arn:aws:iam::aws:policy/ReadOnlyAccess"
  users = ["example"]
  roles = ["app"]
}

# MOOLE_CR_AWS_40 | 3/5 | user single instance
# Expected FAIL for the target rule
resource "aws_iam_policy_attachment" "subject_40_3" {
  count = 1
  name = "test"
  policy_arn = "arn:aws:iam::aws:policy/ReadOnlyAccess"
  users = ["example"]
}

# MOOLE_CR_AWS_40 | 4/5 | mixed keyed instance
# Expected FAIL for the target rule
resource "aws_iam_policy_attachment" "subject_40_4" {
  for_each = { primary = true }
  name = "test"
  policy_arn = "arn:aws:iam::aws:policy/ReadOnlyAccess"
  users = ["example"]
  roles = ["app"]
}

# MOOLE_CR_AWS_40 | 5/5 | user conditional instance
# Expected FAIL for the target rule
resource "aws_iam_policy_attachment" "subject_40_5" {
  count = true ? 1 : 0
  name = "test"
  policy_arn = "arn:aws:iam::aws:policy/ReadOnlyAccess"
  users = ["example"]
}

# MOOLE_CR_AWS_61 | 1/5 | broad
# Expected FAIL for the target rule
resource "aws_iam_role" "subject_61_1" {
  name = "example"
  assume_role_policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "sts:AssumeRole", "Principal" = { "AWS" = "arn:aws:iam::111122223333:root" } }] })
}

# MOOLE_CR_AWS_61 | 2/5 | alternate
# Expected FAIL for the target rule
resource "aws_iam_role" "subject_61_2" {
  name = "example"
  assume_role_policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "sts:AssumeRole", "Principal" = { "AWS" = "111122223333" } }] })
}

# MOOLE_CR_AWS_61 | 3/5 | broad single instance
# Expected FAIL for the target rule
resource "aws_iam_role" "subject_61_3" {
  count = 1
  name = "example"
  assume_role_policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "sts:AssumeRole", "Principal" = { "AWS" = "arn:aws:iam::111122223333:root" } }] })
}

# MOOLE_CR_AWS_61 | 4/5 | alternate keyed instance
# Expected FAIL for the target rule
resource "aws_iam_role" "subject_61_4" {
  for_each = { primary = true }
  name = "example"
  assume_role_policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "sts:AssumeRole", "Principal" = { "AWS" = "111122223333" } }] })
}

# MOOLE_CR_AWS_61 | 5/5 | broad conditional instance
# Expected FAIL for the target rule
resource "aws_iam_role" "subject_61_5" {
  count = true ? 1 : 0
  name = "example"
  assume_role_policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "sts:AssumeRole", "Principal" = { "AWS" = "arn:aws:iam::111122223333:root" } }] })
}

# MOOLE_CR_AWS_60 | 1/5 | broad
# Expected FAIL for the target rule
resource "aws_iam_role" "subject_60_1" {
  name = "example"
  assume_role_policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "sts:AssumeRole", "Principal" = { "AWS" = "*" } }] })
}

# MOOLE_CR_AWS_60 | 2/5 | alternate
# Expected FAIL for the target rule
resource "aws_iam_role" "subject_60_2" {
  name = "example"
  assume_role_policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "sts:AssumeRole", "Principal" = { "AWS" = ["*"] } }] })
}

# MOOLE_CR_AWS_60 | 3/5 | broad single instance
# Expected FAIL for the target rule
resource "aws_iam_role" "subject_60_3" {
  count = 1
  name = "example"
  assume_role_policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "sts:AssumeRole", "Principal" = { "AWS" = "*" } }] })
}

# MOOLE_CR_AWS_60 | 4/5 | alternate keyed instance
# Expected FAIL for the target rule
resource "aws_iam_role" "subject_60_4" {
  for_each = { primary = true }
  name = "example"
  assume_role_policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "sts:AssumeRole", "Principal" = { "AWS" = ["*"] } }] })
}

# MOOLE_CR_AWS_60 | 5/5 | broad conditional instance
# Expected FAIL for the target rule
resource "aws_iam_role" "subject_60_5" {
  count = true ? 1 : 0
  name = "example"
  assume_role_policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "sts:AssumeRole", "Principal" = { "AWS" = "*" } }] })
}

# MOOLE_CR_AWS_348 | 1/5 | root
# Expected FAIL for the target rule
resource "aws_iam_access_key" "subject_348_1" {
  user = "root"
}

# MOOLE_CR_AWS_348 | 2/5 | local root
# Expected FAIL for the target rule
locals {
  example_348_2 = "root"
}

resource "aws_iam_access_key" "subject_348_2" {
  user = local.example_348_2
}

# MOOLE_CR_AWS_348 | 3/5 | root single instance
# Expected FAIL for the target rule
resource "aws_iam_access_key" "subject_348_3" {
  count = 1
  user = "root"
}

# MOOLE_CR_AWS_348 | 4/5 | local root keyed instance
# Expected FAIL for the target rule
locals {
  example_348_4 = "root"
}

resource "aws_iam_access_key" "subject_348_4" {
  for_each = { primary = true }
  user = local.example_348_4
}

# MOOLE_CR_AWS_348 | 5/5 | root conditional instance
# Expected FAIL for the target rule
resource "aws_iam_access_key" "subject_348_5" {
  count = true ? 1 : 0
  user = "root"
}

# MOOLE2_CR_AWS_21 | 1/5 | none
# Expected FAIL for the target rule
resource "aws_iam_user" "subject_v21_1" {
  name = "alice1"
}

# MOOLE2_CR_AWS_21 | 2/5 | empty
# Expected FAIL for the target rule
resource "aws_iam_user" "subject_v21_2" {
  name = "alice2"
}

resource "aws_iam_user_group_membership" "membership_v21_2" {
  user = aws_iam_user.subject_v21_2.name
  groups = []
}

# MOOLE2_CR_AWS_21 | 3/5 | none single instance
# Expected FAIL for the target rule
resource "aws_iam_user" "subject_v21_3" {
  count = 1
  name = "alice3"
}

# MOOLE2_CR_AWS_21 | 4/5 | empty keyed instance
# Expected FAIL for the target rule
resource "aws_iam_user" "subject_v21_4" {
  for_each = { primary = true }
  name = "alice4"
}

resource "aws_iam_user_group_membership" "membership_v21_4" {
  user = aws_iam_user.subject_v21_4["primary"].name
  groups = []
}

# MOOLE2_CR_AWS_21 | 5/5 | none conditional instance
# Expected FAIL for the target rule
resource "aws_iam_user" "subject_v21_5" {
  count = true ? 1 : 0
  name = "alice5"
}

# MOOLE_CR_AWS_10 | 1/5 | seven
# Expected FAIL for the target rule
resource "aws_iam_account_password_policy" "subject_10_1" {
  minimum_password_length = 7
}

# MOOLE_CR_AWS_10 | 2/5 | default
# Expected FAIL for the target rule
resource "aws_iam_account_password_policy" "subject_10_2" {
}

# MOOLE_CR_AWS_10 | 3/5 | seven single instance
# Expected FAIL for the target rule
resource "aws_iam_account_password_policy" "subject_10_3" {
  count = 1
  minimum_password_length = 7
}

# MOOLE_CR_AWS_10 | 4/5 | default keyed instance
# Expected FAIL for the target rule
resource "aws_iam_account_password_policy" "subject_10_4" {
  for_each = { primary = true }
}

# MOOLE_CR_AWS_10 | 5/5 | seven conditional instance
# Expected FAIL for the target rule
resource "aws_iam_account_password_policy" "subject_10_5" {
  count = true ? 1 : 0
  minimum_password_length = 7
}

# MOOLE_CR_AWS_13 | 1/5 | one
# Expected FAIL for the target rule
resource "aws_iam_account_password_policy" "subject_13_1" {
  password_reuse_prevention = 1
}

# MOOLE_CR_AWS_13 | 2/5 | eleven
# Expected FAIL for the target rule
resource "aws_iam_account_password_policy" "subject_13_2" {
  password_reuse_prevention = 11
}

# MOOLE_CR_AWS_13 | 3/5 | default
# Expected FAIL for the target rule
resource "aws_iam_account_password_policy" "subject_13_3" {
}

# MOOLE_CR_AWS_13 | 4/5 | one single instance
# Expected FAIL for the target rule
resource "aws_iam_account_password_policy" "subject_13_4" {
  count = 1
  password_reuse_prevention = 1
}

# MOOLE_CR_AWS_13 | 5/5 | eleven keyed instance
# Expected FAIL for the target rule
resource "aws_iam_account_password_policy" "subject_13_5" {
  for_each = { primary = true }
  password_reuse_prevention = 11
}
