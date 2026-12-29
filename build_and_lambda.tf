# Static tests for Moole Terraform AWS rules. Do not apply.

# MOOLE_CR_AWS_210 | 1/5 | privileged
# Expected FAIL for the target rule
resource "aws_batch_job_definition" "subject_210_1" {
  name = "example"
  type = "container"
  container_properties = jsonencode({ "image" = "example.invalid/test:1", "vcpus" = 1, "memory" = 256, "privileged" = true })
}

# MOOLE_CR_AWS_210 | 2/5 | local true
# Expected FAIL for the target rule
locals {
  example_210_2 = true
}

resource "aws_batch_job_definition" "subject_210_2" {
  name = "example"
  type = "container"
  container_properties = jsonencode({ "image" = "example.invalid/test:1", "vcpus" = 1, "memory" = 256, "privileged" = local.example_210_2 })
}

# MOOLE_CR_AWS_210 | 3/5 | privileged single instance
# Expected FAIL for the target rule
resource "aws_batch_job_definition" "subject_210_3" {
  count = 1
  name = "example"
  type = "container"
  container_properties = jsonencode({ "image" = "example.invalid/test:1", "vcpus" = 1, "memory" = 256, "privileged" = true })
}

# MOOLE_CR_AWS_210 | 4/5 | local true keyed instance
# Expected FAIL for the target rule
locals {
  example_210_4 = true
}

resource "aws_batch_job_definition" "subject_210_4" {
  for_each = { primary = true }
  name = "example"
  type = "container"
  container_properties = jsonencode({ "image" = "example.invalid/test:1", "vcpus" = 1, "memory" = 256, "privileged" = local.example_210_4 })
}

# MOOLE_CR_AWS_210 | 5/5 | privileged conditional instance
# Expected FAIL for the target rule
resource "aws_batch_job_definition" "subject_210_5" {
  count = true ? 1 : 0
  name = "example"
  type = "container"
  container_properties = jsonencode({ "image" = "example.invalid/test:1", "vcpus" = 1, "memory" = 256, "privileged" = true })
}

# MOOLE_CR_AWS_383 | 1/5 | absent
# Expected FAIL for the target rule
resource "aws_bedrockagent_agent" "subject_383_1" {
  agent_name = "example"
  agent_resource_role_arn = "arn:aws:iam::111122223333:role/example"
}

# MOOLE_CR_AWS_383 | 2/5 | absent single instance
# Expected FAIL for the target rule
resource "aws_bedrockagent_agent" "subject_383_2" {
  count = 1
  agent_name = "example"
  agent_resource_role_arn = "arn:aws:iam::111122223333:role/example"
}

# MOOLE_CR_AWS_383 | 3/5 | absent keyed instance
# Expected FAIL for the target rule
resource "aws_bedrockagent_agent" "subject_383_3" {
  for_each = { primary = true }
  agent_name = "example"
  agent_resource_role_arn = "arn:aws:iam::111122223333:role/example"
}

# MOOLE_CR_AWS_383 | 4/5 | absent conditional instance
# Expected FAIL for the target rule
resource "aws_bedrockagent_agent" "subject_383_4" {
  count = true ? 1 : 0
  agent_name = "example"
  agent_resource_role_arn = "arn:aws:iam::111122223333:role/example"
}

# MOOLE_CR_AWS_383 | 5/5 | absent set instance
# Expected FAIL for the target rule
resource "aws_bedrockagent_agent" "subject_383_5" {
  for_each = toset(["primary"])
  agent_name = "example"
  agent_resource_role_arn = "arn:aws:iam::111122223333:role/example"
}

# MOOLE_CR_AWS_314 | 1/5 | neither
# Expected FAIL for the target rule
resource "aws_codebuild_project" "subject_314_1" {
  name = "example"
  service_role = "arn:aws:iam::111122223333:role/example"
  source {
    type = "NO_SOURCE"
  }
  artifacts {
    type = "NO_ARTIFACTS"
  }
  logs_config {
    cloudwatch_logs {
      status = "DISABLED"
    }
    s3_logs {
      status = "DISABLED"
      location = "example-fixture-bucket"
    }
  }
}

# MOOLE_CR_AWS_314 | 2/5 | neither single instance
# Expected FAIL for the target rule
resource "aws_codebuild_project" "subject_314_2" {
  count = 1
  name = "example"
  service_role = "arn:aws:iam::111122223333:role/example"
  source {
    type = "NO_SOURCE"
  }
  artifacts {
    type = "NO_ARTIFACTS"
  }
  logs_config {
    cloudwatch_logs {
      status = "DISABLED"
    }
    s3_logs {
      status = "DISABLED"
      location = "example-fixture-bucket"
    }
  }
}

# MOOLE_CR_AWS_314 | 3/5 | neither keyed instance
# Expected FAIL for the target rule
resource "aws_codebuild_project" "subject_314_3" {
  for_each = { primary = true }
  name = "example"
  service_role = "arn:aws:iam::111122223333:role/example"
  source {
    type = "NO_SOURCE"
  }
  artifacts {
    type = "NO_ARTIFACTS"
  }
  logs_config {
    cloudwatch_logs {
      status = "DISABLED"
    }
    s3_logs {
      status = "DISABLED"
      location = "example-fixture-bucket"
    }
  }
}

# MOOLE_CR_AWS_314 | 4/5 | neither conditional instance
# Expected FAIL for the target rule
resource "aws_codebuild_project" "subject_314_4" {
  count = true ? 1 : 0
  name = "example"
  service_role = "arn:aws:iam::111122223333:role/example"
  source {
    type = "NO_SOURCE"
  }
  artifacts {
    type = "NO_ARTIFACTS"
  }
  logs_config {
    cloudwatch_logs {
      status = "DISABLED"
    }
    s3_logs {
      status = "DISABLED"
      location = "example-fixture-bucket"
    }
  }
}

# MOOLE_CR_AWS_314 | 5/5 | neither set instance
# Expected FAIL for the target rule
resource "aws_codebuild_project" "subject_314_5" {
  for_each = toset(["primary"])
  name = "example"
  service_role = "arn:aws:iam::111122223333:role/example"
  source {
    type = "NO_SOURCE"
  }
  artifacts {
    type = "NO_ARTIFACTS"
  }
  logs_config {
    cloudwatch_logs {
      status = "DISABLED"
    }
    s3_logs {
      status = "DISABLED"
      location = "example-fixture-bucket"
    }
  }
}

# MOOLE_CR_AWS_316 | 1/5 | enabled
# Expected FAIL for the target rule
resource "aws_codebuild_project" "subject_316_1" {
  name = "example"
  service_role = "arn:aws:iam::111122223333:role/example"
  source {
    type = "NO_SOURCE"
  }
  artifacts {
    type = "NO_ARTIFACTS"
  }
  environment {
    type = "LINUX_CONTAINER"
    compute_type = "BUILD_GENERAL1_SMALL"
    image = "aws/codebuild/standard:7.0"
    privileged_mode = true
  }
}

# MOOLE_CR_AWS_316 | 2/5 | local enabled
# Expected FAIL for the target rule
locals {
  example_316_2 = true
}

resource "aws_codebuild_project" "subject_316_2" {
  name = "example"
  service_role = "arn:aws:iam::111122223333:role/example"
  source {
    type = "NO_SOURCE"
  }
  artifacts {
    type = "NO_ARTIFACTS"
  }
  environment {
    type = "LINUX_CONTAINER"
    compute_type = "BUILD_GENERAL1_SMALL"
    image = "aws/codebuild/standard:7.0"
    privileged_mode = local.example_316_2
  }
}

# MOOLE_CR_AWS_316 | 3/5 | enabled single instance
# Expected FAIL for the target rule
resource "aws_codebuild_project" "subject_316_3" {
  count = 1
  name = "example"
  service_role = "arn:aws:iam::111122223333:role/example"
  source {
    type = "NO_SOURCE"
  }
  artifacts {
    type = "NO_ARTIFACTS"
  }
  environment {
    type = "LINUX_CONTAINER"
    compute_type = "BUILD_GENERAL1_SMALL"
    image = "aws/codebuild/standard:7.0"
    privileged_mode = true
  }
}

# MOOLE_CR_AWS_316 | 4/5 | local enabled keyed instance
# Expected FAIL for the target rule
locals {
  example_316_4 = true
}

resource "aws_codebuild_project" "subject_316_4" {
  for_each = { primary = true }
  name = "example"
  service_role = "arn:aws:iam::111122223333:role/example"
  source {
    type = "NO_SOURCE"
  }
  artifacts {
    type = "NO_ARTIFACTS"
  }
  environment {
    type = "LINUX_CONTAINER"
    compute_type = "BUILD_GENERAL1_SMALL"
    image = "aws/codebuild/standard:7.0"
    privileged_mode = local.example_316_4
  }
}

# MOOLE_CR_AWS_316 | 5/5 | enabled conditional instance
# Expected FAIL for the target rule
resource "aws_codebuild_project" "subject_316_5" {
  count = true ? 1 : 0
  name = "example"
  service_role = "arn:aws:iam::111122223333:role/example"
  source {
    type = "NO_SOURCE"
  }
  artifacts {
    type = "NO_ARTIFACTS"
  }
  environment {
    type = "LINUX_CONTAINER"
    compute_type = "BUILD_GENERAL1_SMALL"
    image = "aws/codebuild/standard:7.0"
    privileged_mode = true
  }
}

# MOOLE_CR_AWS_116 | 1/5 | unprotected
# Expected FAIL for the target rule
resource "aws_lambda_function" "subject_116_1" {
  function_name = "async1"
  role = "arn:aws:iam::111122223333:role/example"
  handler = "index.handler"
  runtime = "python3.12"
  s3_bucket = "example-fixture-bucket"
  s3_key = "test.zip"
}

resource "aws_lambda_function_event_invoke_config" "invocation_116_1" {
  maximum_retry_attempts = 2
  function_name = aws_lambda_function.subject_116_1.function_name
}

# MOOLE_CR_AWS_116 | 2/5 | unprotected single instance
# Expected FAIL for the target rule
resource "aws_lambda_function" "subject_116_2" {
  count = 1
  function_name = "async2"
  role = "arn:aws:iam::111122223333:role/example"
  handler = "index.handler"
  runtime = "python3.12"
  s3_bucket = "example-fixture-bucket"
  s3_key = "test.zip"
}

resource "aws_lambda_function_event_invoke_config" "invocation_116_2" {
  maximum_retry_attempts = 2
  function_name = aws_lambda_function.subject_116_2[0].function_name
}

# MOOLE_CR_AWS_116 | 3/5 | unprotected keyed instance
# Expected FAIL for the target rule
resource "aws_lambda_function" "subject_116_3" {
  for_each = { primary = true }
  function_name = "async3"
  role = "arn:aws:iam::111122223333:role/example"
  handler = "index.handler"
  runtime = "python3.12"
  s3_bucket = "example-fixture-bucket"
  s3_key = "test.zip"
}

resource "aws_lambda_function_event_invoke_config" "invocation_116_3" {
  maximum_retry_attempts = 2
  function_name = aws_lambda_function.subject_116_3["primary"].function_name
}

# MOOLE_CR_AWS_116 | 4/5 | unprotected conditional instance
# Expected FAIL for the target rule
resource "aws_lambda_function" "subject_116_4" {
  count = true ? 1 : 0
  function_name = "async4"
  role = "arn:aws:iam::111122223333:role/example"
  handler = "index.handler"
  runtime = "python3.12"
  s3_bucket = "example-fixture-bucket"
  s3_key = "test.zip"
}

resource "aws_lambda_function_event_invoke_config" "invocation_116_4" {
  maximum_retry_attempts = 2
  function_name = aws_lambda_function.subject_116_4[0].function_name
}

# MOOLE_CR_AWS_116 | 5/5 | unprotected set instance
# Expected FAIL for the target rule
resource "aws_lambda_function" "subject_116_5" {
  for_each = toset(["primary"])
  function_name = "async5"
  role = "arn:aws:iam::111122223333:role/example"
  handler = "index.handler"
  runtime = "python3.12"
  s3_bucket = "example-fixture-bucket"
  s3_key = "test.zip"
}

resource "aws_lambda_function_event_invoke_config" "invocation_116_5" {
  maximum_retry_attempts = 2
  function_name = aws_lambda_function.subject_116_5["primary"].function_name
}

# MOOLE_CR_AWS_45 | 1/5 | fake pair
# Expected FAIL for the target rule
resource "aws_lambda_function" "subject_45_1" {
  function_name = "example"
  role = "arn:aws:iam::111122223333:role/example"
  handler = "index.handler"
  runtime = "python3.12"
  s3_bucket = "example-fixture-bucket"
  s3_key = "test.zip"
  environment {
    variables = { AWS_ACCESS_KEY_ID = "AKIAQ7TESTONLY0000ZZ", AWS_SECRET_ACCESS_KEY = "FAKEtestOnly0000Zx4YZx4YZx4YZx4YZx4YZx4Y" }
  }
}

# MOOLE_CR_AWS_45 | 2/5 | fake pair single instance
# Expected FAIL for the target rule
resource "aws_lambda_function" "subject_45_2" {
  count = 1
  function_name = "example"
  role = "arn:aws:iam::111122223333:role/example"
  handler = "index.handler"
  runtime = "python3.12"
  s3_bucket = "example-fixture-bucket"
  s3_key = "test.zip"
  environment {
    variables = { AWS_ACCESS_KEY_ID = "AKIAQ7TESTONLY0000ZZ", AWS_SECRET_ACCESS_KEY = "FAKEtestOnly0000Zx4YZx4YZx4YZx4YZx4YZx4Y" }
  }
}

# MOOLE_CR_AWS_45 | 3/5 | fake pair keyed instance
# Expected FAIL for the target rule
resource "aws_lambda_function" "subject_45_3" {
  for_each = { primary = true }
  function_name = "example"
  role = "arn:aws:iam::111122223333:role/example"
  handler = "index.handler"
  runtime = "python3.12"
  s3_bucket = "example-fixture-bucket"
  s3_key = "test.zip"
  environment {
    variables = { AWS_ACCESS_KEY_ID = "AKIAQ7TESTONLY0000ZZ", AWS_SECRET_ACCESS_KEY = "FAKEtestOnly0000Zx4YZx4YZx4YZx4YZx4YZx4Y" }
  }
}

# MOOLE_CR_AWS_45 | 4/5 | fake pair conditional instance
# Expected FAIL for the target rule
resource "aws_lambda_function" "subject_45_4" {
  count = true ? 1 : 0
  function_name = "example"
  role = "arn:aws:iam::111122223333:role/example"
  handler = "index.handler"
  runtime = "python3.12"
  s3_bucket = "example-fixture-bucket"
  s3_key = "test.zip"
  environment {
    variables = { AWS_ACCESS_KEY_ID = "AKIAQ7TESTONLY0000ZZ", AWS_SECRET_ACCESS_KEY = "FAKEtestOnly0000Zx4YZx4YZx4YZx4YZx4YZx4Y" }
  }
}

# MOOLE_CR_AWS_45 | 5/5 | fake pair set instance
# Expected FAIL for the target rule
resource "aws_lambda_function" "subject_45_5" {
  for_each = toset(["primary"])
  function_name = "example"
  role = "arn:aws:iam::111122223333:role/example"
  handler = "index.handler"
  runtime = "python3.12"
  s3_bucket = "example-fixture-bucket"
  s3_key = "test.zip"
  environment {
    variables = { AWS_ACCESS_KEY_ID = "AKIAQ7TESTONLY0000ZZ", AWS_SECRET_ACCESS_KEY = "FAKEtestOnly0000Zx4YZx4YZx4YZx4YZx4YZx4Y" }
  }
}

# MOOLE_CR_AWS_301 | 1/5 | unrestricted
# Expected FAIL for the target rule
resource "aws_lambda_permission" "subject_301_1" {
  function_name = "example"
  action = "lambda:InvokeFunction"
  principal = "*"
}

# MOOLE_CR_AWS_301 | 2/5 | unrestricted single instance
# Expected FAIL for the target rule
resource "aws_lambda_permission" "subject_301_2" {
  count = 1
  function_name = "example"
  action = "lambda:InvokeFunction"
  principal = "*"
}

# MOOLE_CR_AWS_301 | 3/5 | unrestricted keyed instance
# Expected FAIL for the target rule
resource "aws_lambda_permission" "subject_301_3" {
  for_each = { primary = true }
  function_name = "example"
  action = "lambda:InvokeFunction"
  principal = "*"
}

# MOOLE_CR_AWS_301 | 4/5 | unrestricted conditional instance
# Expected FAIL for the target rule
resource "aws_lambda_permission" "subject_301_4" {
  count = true ? 1 : 0
  function_name = "example"
  action = "lambda:InvokeFunction"
  principal = "*"
}

# MOOLE_CR_AWS_301 | 5/5 | unrestricted set instance
# Expected FAIL for the target rule
resource "aws_lambda_permission" "subject_301_5" {
  for_each = toset(["primary"])
  function_name = "example"
  action = "lambda:InvokeFunction"
  principal = "*"
}

# MOOLE_CR_AWS_258 | 1/5 | noncompliant
# Expected FAIL for the target rule
resource "aws_lambda_function_url" "subject_258_1" {
  function_name = "example"
  authorization_type = "NONE"
}

# MOOLE_CR_AWS_258 | 2/5 | local noncompliant
# Expected FAIL for the target rule
locals {
  example_258_2 = "NONE"
}

resource "aws_lambda_function_url" "subject_258_2" {
  function_name = "example"
  authorization_type = local.example_258_2
}

# MOOLE_CR_AWS_258 | 3/5 | noncompliant single instance
# Expected FAIL for the target rule
resource "aws_lambda_function_url" "subject_258_3" {
  count = 1
  function_name = "example"
  authorization_type = "NONE"
}

# MOOLE_CR_AWS_258 | 4/5 | local noncompliant keyed instance
# Expected FAIL for the target rule
locals {
  example_258_4 = "NONE"
}

resource "aws_lambda_function_url" "subject_258_4" {
  for_each = { primary = true }
  function_name = "example"
  authorization_type = local.example_258_4
}

# MOOLE_CR_AWS_258 | 5/5 | noncompliant conditional instance
# Expected FAIL for the target rule
resource "aws_lambda_function_url" "subject_258_5" {
  count = true ? 1 : 0
  function_name = "example"
  authorization_type = "NONE"
}

# MOOLE2_CR_AWS_75 | 1/5 | wildcard
# Expected FAIL for the target rule
resource "aws_lambda_function_url" "subject_v75_1" {
  function_name = "example"
  authorization_type = "AWS_IAM"
  cors {
    allow_origins = ["*"]
  }
}

# MOOLE2_CR_AWS_75 | 2/5 | mixed
# Expected FAIL for the target rule
resource "aws_lambda_function_url" "subject_v75_2" {
  function_name = "example"
  authorization_type = "AWS_IAM"
  cors {
    allow_origins = ["*", "https://example.org"]
  }
}

# MOOLE2_CR_AWS_75 | 3/5 | wildcard single instance
# Expected FAIL for the target rule
resource "aws_lambda_function_url" "subject_v75_3" {
  count = 1
  function_name = "example"
  authorization_type = "AWS_IAM"
  cors {
    allow_origins = ["*"]
  }
}

# MOOLE2_CR_AWS_75 | 4/5 | mixed keyed instance
# Expected FAIL for the target rule
resource "aws_lambda_function_url" "subject_v75_4" {
  for_each = { primary = true }
  function_name = "example"
  authorization_type = "AWS_IAM"
  cors {
    allow_origins = ["*", "https://example.org"]
  }
}

# MOOLE2_CR_AWS_75 | 5/5 | wildcard conditional instance
# Expected FAIL for the target rule
resource "aws_lambda_function_url" "subject_v75_5" {
  count = true ? 1 : 0
  function_name = "example"
  authorization_type = "AWS_IAM"
  cors {
    allow_origins = ["*"]
  }
}

# MOOLE_CR_AWS_364 | 1/5 | unrestricted
# Expected FAIL for the target rule
resource "aws_lambda_permission" "subject_364_1" {
  function_name = "example"
  action = "lambda:InvokeFunction"
  principal = "s3.amazonaws.com"
}

# MOOLE_CR_AWS_364 | 2/5 | unrestricted single instance
# Expected FAIL for the target rule
resource "aws_lambda_permission" "subject_364_2" {
  count = 1
  function_name = "example"
  action = "lambda:InvokeFunction"
  principal = "s3.amazonaws.com"
}

# MOOLE_CR_AWS_364 | 3/5 | unrestricted keyed instance
# Expected FAIL for the target rule
resource "aws_lambda_permission" "subject_364_3" {
  for_each = { primary = true }
  function_name = "example"
  action = "lambda:InvokeFunction"
  principal = "s3.amazonaws.com"
}

# MOOLE_CR_AWS_364 | 4/5 | unrestricted conditional instance
# Expected FAIL for the target rule
resource "aws_lambda_permission" "subject_364_4" {
  count = true ? 1 : 0
  function_name = "example"
  action = "lambda:InvokeFunction"
  principal = "s3.amazonaws.com"
}

# MOOLE_CR_AWS_364 | 5/5 | unrestricted set instance
# Expected FAIL for the target rule
resource "aws_lambda_permission" "subject_364_5" {
  for_each = toset(["primary"])
  function_name = "example"
  action = "lambda:InvokeFunction"
  principal = "s3.amazonaws.com"
}
