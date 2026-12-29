# Static tests for Moole Terraform AWS rules. Do not apply.

# MOOLE_CR_AWS_242 | 1/5 | disabled
# Expected FAIL for the target rule
resource "aws_mwaa_environment" "subject_242_1" {
  name = "example"
  execution_role_arn = "arn:aws:iam::111122223333:role/example"
  source_bucket_arn = "arn:aws:s3:::example-fixture-bucket"
  dag_s3_path = "dags/"
  logging_configuration {
    scheduler_logs {
      enabled = false
    }
  }
}

# MOOLE_CR_AWS_242 | 2/5 | omitted
# Expected FAIL for the target rule
resource "aws_mwaa_environment" "subject_242_2" {
  name = "example"
  execution_role_arn = "arn:aws:iam::111122223333:role/example"
  source_bucket_arn = "arn:aws:s3:::example-fixture-bucket"
  dag_s3_path = "dags/"
}

# MOOLE_CR_AWS_242 | 3/5 | local disabled
# Expected FAIL for the target rule
locals {
  example_242_3 = false
}

resource "aws_mwaa_environment" "subject_242_3" {
  name = "example"
  execution_role_arn = "arn:aws:iam::111122223333:role/example"
  source_bucket_arn = "arn:aws:s3:::example-fixture-bucket"
  dag_s3_path = "dags/"
  logging_configuration {
    scheduler_logs {
      enabled = local.example_242_3
    }
  }
}

# MOOLE_CR_AWS_242 | 4/5 | disabled single instance
# Expected FAIL for the target rule
resource "aws_mwaa_environment" "subject_242_4" {
  count = 1
  name = "example"
  execution_role_arn = "arn:aws:iam::111122223333:role/example"
  source_bucket_arn = "arn:aws:s3:::example-fixture-bucket"
  dag_s3_path = "dags/"
  logging_configuration {
    scheduler_logs {
      enabled = false
    }
  }
}

# MOOLE_CR_AWS_242 | 5/5 | omitted keyed instance
# Expected FAIL for the target rule
resource "aws_mwaa_environment" "subject_242_5" {
  for_each = { primary = true }
  name = "example"
  execution_role_arn = "arn:aws:iam::111122223333:role/example"
  source_bucket_arn = "arn:aws:s3:::example-fixture-bucket"
  dag_s3_path = "dags/"
}

# MOOLE_CR_AWS_244 | 1/5 | disabled
# Expected FAIL for the target rule
resource "aws_mwaa_environment" "subject_244_1" {
  name = "example"
  execution_role_arn = "arn:aws:iam::111122223333:role/example"
  source_bucket_arn = "arn:aws:s3:::example-fixture-bucket"
  dag_s3_path = "dags/"
  logging_configuration {
    webserver_logs {
      enabled = false
    }
  }
}

# MOOLE_CR_AWS_244 | 2/5 | omitted
# Expected FAIL for the target rule
resource "aws_mwaa_environment" "subject_244_2" {
  name = "example"
  execution_role_arn = "arn:aws:iam::111122223333:role/example"
  source_bucket_arn = "arn:aws:s3:::example-fixture-bucket"
  dag_s3_path = "dags/"
}

# MOOLE_CR_AWS_244 | 3/5 | local disabled
# Expected FAIL for the target rule
locals {
  example_244_3 = false
}

resource "aws_mwaa_environment" "subject_244_3" {
  name = "example"
  execution_role_arn = "arn:aws:iam::111122223333:role/example"
  source_bucket_arn = "arn:aws:s3:::example-fixture-bucket"
  dag_s3_path = "dags/"
  logging_configuration {
    webserver_logs {
      enabled = local.example_244_3
    }
  }
}

# MOOLE_CR_AWS_244 | 4/5 | disabled single instance
# Expected FAIL for the target rule
resource "aws_mwaa_environment" "subject_244_4" {
  count = 1
  name = "example"
  execution_role_arn = "arn:aws:iam::111122223333:role/example"
  source_bucket_arn = "arn:aws:s3:::example-fixture-bucket"
  dag_s3_path = "dags/"
  logging_configuration {
    webserver_logs {
      enabled = false
    }
  }
}

# MOOLE_CR_AWS_244 | 5/5 | omitted keyed instance
# Expected FAIL for the target rule
resource "aws_mwaa_environment" "subject_244_5" {
  for_each = { primary = true }
  name = "example"
  execution_role_arn = "arn:aws:iam::111122223333:role/example"
  source_bucket_arn = "arn:aws:s3:::example-fixture-bucket"
  dag_s3_path = "dags/"
}

# MOOLE2_CR_AWS_66 | 1/5 | noncompliant
# Expected FAIL for the target rule
resource "aws_mwaa_environment" "subject_v66_1" {
  name = "example"
  execution_role_arn = "arn:aws:iam::111122223333:role/example"
  source_bucket_arn = "arn:aws:s3:::example-fixture-bucket"
  dag_s3_path = "dags/"
  webserver_access_mode = "PUBLIC_ONLY"
}

# MOOLE2_CR_AWS_66 | 2/5 | local noncompliant
# Expected FAIL for the target rule
locals {
  example_v66_2 = "PUBLIC_ONLY"
}

resource "aws_mwaa_environment" "subject_v66_2" {
  name = "example"
  execution_role_arn = "arn:aws:iam::111122223333:role/example"
  source_bucket_arn = "arn:aws:s3:::example-fixture-bucket"
  dag_s3_path = "dags/"
  webserver_access_mode = local.example_v66_2
}

# MOOLE2_CR_AWS_66 | 3/5 | noncompliant single instance
# Expected FAIL for the target rule
resource "aws_mwaa_environment" "subject_v66_3" {
  count = 1
  name = "example"
  execution_role_arn = "arn:aws:iam::111122223333:role/example"
  source_bucket_arn = "arn:aws:s3:::example-fixture-bucket"
  dag_s3_path = "dags/"
  webserver_access_mode = "PUBLIC_ONLY"
}

# MOOLE2_CR_AWS_66 | 4/5 | local noncompliant keyed instance
# Expected FAIL for the target rule
locals {
  example_v66_4 = "PUBLIC_ONLY"
}

resource "aws_mwaa_environment" "subject_v66_4" {
  for_each = { primary = true }
  name = "example"
  execution_role_arn = "arn:aws:iam::111122223333:role/example"
  source_bucket_arn = "arn:aws:s3:::example-fixture-bucket"
  dag_s3_path = "dags/"
  webserver_access_mode = local.example_v66_4
}

# MOOLE2_CR_AWS_66 | 5/5 | noncompliant conditional instance
# Expected FAIL for the target rule
resource "aws_mwaa_environment" "subject_v66_5" {
  count = true ? 1 : 0
  name = "example"
  execution_role_arn = "arn:aws:iam::111122223333:role/example"
  source_bucket_arn = "arn:aws:s3:::example-fixture-bucket"
  dag_s3_path = "dags/"
  webserver_access_mode = "PUBLIC_ONLY"
}

# MOOLE_CR_AWS_243 | 1/5 | disabled
# Expected FAIL for the target rule
resource "aws_mwaa_environment" "subject_243_1" {
  name = "example"
  execution_role_arn = "arn:aws:iam::111122223333:role/example"
  source_bucket_arn = "arn:aws:s3:::example-fixture-bucket"
  dag_s3_path = "dags/"
  logging_configuration {
    worker_logs {
      enabled = false
    }
  }
}

# MOOLE_CR_AWS_243 | 2/5 | omitted
# Expected FAIL for the target rule
resource "aws_mwaa_environment" "subject_243_2" {
  name = "example"
  execution_role_arn = "arn:aws:iam::111122223333:role/example"
  source_bucket_arn = "arn:aws:s3:::example-fixture-bucket"
  dag_s3_path = "dags/"
}

# MOOLE_CR_AWS_243 | 3/5 | local disabled
# Expected FAIL for the target rule
locals {
  example_243_3 = false
}

resource "aws_mwaa_environment" "subject_243_3" {
  name = "example"
  execution_role_arn = "arn:aws:iam::111122223333:role/example"
  source_bucket_arn = "arn:aws:s3:::example-fixture-bucket"
  dag_s3_path = "dags/"
  logging_configuration {
    worker_logs {
      enabled = local.example_243_3
    }
  }
}

# MOOLE_CR_AWS_243 | 4/5 | disabled single instance
# Expected FAIL for the target rule
resource "aws_mwaa_environment" "subject_243_4" {
  count = 1
  name = "example"
  execution_role_arn = "arn:aws:iam::111122223333:role/example"
  source_bucket_arn = "arn:aws:s3:::example-fixture-bucket"
  dag_s3_path = "dags/"
  logging_configuration {
    worker_logs {
      enabled = false
    }
  }
}

# MOOLE_CR_AWS_243 | 5/5 | omitted keyed instance
# Expected FAIL for the target rule
resource "aws_mwaa_environment" "subject_243_5" {
  for_each = { primary = true }
  name = "example"
  execution_role_arn = "arn:aws:iam::111122223333:role/example"
  source_bucket_arn = "arn:aws:s3:::example-fixture-bucket"
  dag_s3_path = "dags/"
}

# MOOLE2_CR_AWS_68 | 1/5 | wildcard
# Expected FAIL for the target rule
resource "aws_iam_role" "execution_v68_1" {
  name = "example"
  assume_role_policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "*", "Principal" = { "Service" = "sagemaker.amazonaws.com" } }] })
}

resource "aws_sagemaker_notebook_instance" "subject_v68_1" {
  name = "example"
  role_arn = aws_iam_role.execution_v68_1.arn
  instance_type = "ml.t3.medium"
}

# MOOLE2_CR_AWS_68 | 2/5 | list wildcard
# Expected FAIL for the target rule
resource "aws_iam_role" "execution_v68_2" {
  name = "example"
  assume_role_policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = ["*"], "Principal" = { "Service" = "sagemaker.amazonaws.com" } }] })
}

resource "aws_sagemaker_notebook_instance" "subject_v68_2" {
  name = "example"
  role_arn = aws_iam_role.execution_v68_2.arn
  instance_type = "ml.t3.medium"
}

# MOOLE2_CR_AWS_68 | 3/5 | mixed
# Expected FAIL for the target rule
resource "aws_iam_role" "execution_v68_3" {
  name = "example"
  assume_role_policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = ["sts:AssumeRole", "*"], "Principal" = { "Service" = "sagemaker.amazonaws.com" } }] })
}

resource "aws_sagemaker_notebook_instance" "subject_v68_3" {
  name = "example"
  role_arn = aws_iam_role.execution_v68_3.arn
  instance_type = "ml.t3.medium"
}

# MOOLE2_CR_AWS_68 | 4/5 | wildcard single instance
# Expected FAIL for the target rule
resource "aws_iam_role" "execution_v68_4" {
  name = "example"
  assume_role_policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = "*", "Principal" = { "Service" = "sagemaker.amazonaws.com" } }] })
}

resource "aws_sagemaker_notebook_instance" "subject_v68_4" {
  count = 1
  name = "example"
  role_arn = aws_iam_role.execution_v68_4.arn
  instance_type = "ml.t3.medium"
}

# MOOLE2_CR_AWS_68 | 5/5 | list wildcard keyed instance
# Expected FAIL for the target rule
resource "aws_iam_role" "execution_v68_5" {
  name = "example"
  assume_role_policy = jsonencode({ "Version" = "2012-10-17", "Statement" = [{ "Effect" = "Allow", "Action" = ["*"], "Principal" = { "Service" = "sagemaker.amazonaws.com" } }] })
}

resource "aws_sagemaker_notebook_instance" "subject_v68_5" {
  for_each = { primary = true }
  name = "example"
  role_arn = aws_iam_role.execution_v68_5.arn
  instance_type = "ml.t3.medium"
}

# MOOLE_CR_AWS_122 | 1/5 | noncompliant
# Expected FAIL for the target rule
resource "aws_sagemaker_notebook_instance" "subject_122_1" {
  name = "example"
  role_arn = "arn:aws:iam::111122223333:role/example"
  instance_type = "ml.t3.medium"
  direct_internet_access = "Enabled"
}

# MOOLE_CR_AWS_122 | 2/5 | omitted
# Expected FAIL for the target rule
resource "aws_sagemaker_notebook_instance" "subject_122_2" {
  name = "example"
  role_arn = "arn:aws:iam::111122223333:role/example"
  instance_type = "ml.t3.medium"
}

# MOOLE_CR_AWS_122 | 3/5 | local noncompliant
# Expected FAIL for the target rule
locals {
  example_122_3 = "Enabled"
}

resource "aws_sagemaker_notebook_instance" "subject_122_3" {
  name = "example"
  role_arn = "arn:aws:iam::111122223333:role/example"
  instance_type = "ml.t3.medium"
  direct_internet_access = local.example_122_3
}

# MOOLE_CR_AWS_122 | 4/5 | noncompliant single instance
# Expected FAIL for the target rule
resource "aws_sagemaker_notebook_instance" "subject_122_4" {
  count = 1
  name = "example"
  role_arn = "arn:aws:iam::111122223333:role/example"
  instance_type = "ml.t3.medium"
  direct_internet_access = "Enabled"
}

# MOOLE_CR_AWS_122 | 5/5 | omitted keyed instance
# Expected FAIL for the target rule
resource "aws_sagemaker_notebook_instance" "subject_122_5" {
  for_each = { primary = true }
  name = "example"
  role_arn = "arn:aws:iam::111122223333:role/example"
  instance_type = "ml.t3.medium"
}

# MOOLE_CR_AWS_369 | 1/5 | disabled
# Expected FAIL for the target rule
resource "aws_sagemaker_data_quality_job_definition" "subject_369_1" {
  name = "example"
  role_arn = "arn:aws:iam::111122223333:role/example"
  network_config {
    enable_inter_container_traffic_encryption = false
  }
}

# MOOLE_CR_AWS_369 | 2/5 | omitted
# Expected FAIL for the target rule
resource "aws_sagemaker_data_quality_job_definition" "subject_369_2" {
  name = "example"
  role_arn = "arn:aws:iam::111122223333:role/example"
}

# MOOLE_CR_AWS_369 | 3/5 | local disabled
# Expected FAIL for the target rule
locals {
  example_369_3 = false
}

resource "aws_sagemaker_data_quality_job_definition" "subject_369_3" {
  name = "example"
  role_arn = "arn:aws:iam::111122223333:role/example"
  network_config {
    enable_inter_container_traffic_encryption = local.example_369_3
  }
}

# MOOLE_CR_AWS_369 | 4/5 | disabled single instance
# Expected FAIL for the target rule
resource "aws_sagemaker_data_quality_job_definition" "subject_369_4" {
  count = 1
  name = "example"
  role_arn = "arn:aws:iam::111122223333:role/example"
  network_config {
    enable_inter_container_traffic_encryption = false
  }
}

# MOOLE_CR_AWS_369 | 5/5 | omitted keyed instance
# Expected FAIL for the target rule
resource "aws_sagemaker_data_quality_job_definition" "subject_369_5" {
  for_each = { primary = true }
  name = "example"
  role_arn = "arn:aws:iam::111122223333:role/example"
}

# MOOLE_CR_AWS_370 | 1/5 | disabled
# Expected FAIL for the target rule
resource "aws_sagemaker_model" "subject_370_1" {
  name = "example"
  execution_role_arn = "arn:aws:iam::111122223333:role/example"
  primary_container {
    image = "example.invalid/model:1"
  }
  enable_network_isolation = false
}

# MOOLE_CR_AWS_370 | 2/5 | omitted
# Expected FAIL for the target rule
resource "aws_sagemaker_model" "subject_370_2" {
  name = "example"
  execution_role_arn = "arn:aws:iam::111122223333:role/example"
  primary_container {
    image = "example.invalid/model:1"
  }
}

# MOOLE_CR_AWS_370 | 3/5 | local disabled
# Expected FAIL for the target rule
locals {
  example_370_3 = false
}

resource "aws_sagemaker_model" "subject_370_3" {
  name = "example"
  execution_role_arn = "arn:aws:iam::111122223333:role/example"
  primary_container {
    image = "example.invalid/model:1"
  }
  enable_network_isolation = local.example_370_3
}

# MOOLE_CR_AWS_370 | 4/5 | disabled single instance
# Expected FAIL for the target rule
resource "aws_sagemaker_model" "subject_370_4" {
  count = 1
  name = "example"
  execution_role_arn = "arn:aws:iam::111122223333:role/example"
  primary_container {
    image = "example.invalid/model:1"
  }
  enable_network_isolation = false
}

# MOOLE_CR_AWS_370 | 5/5 | omitted keyed instance
# Expected FAIL for the target rule
resource "aws_sagemaker_model" "subject_370_5" {
  for_each = { primary = true }
  name = "example"
  execution_role_arn = "arn:aws:iam::111122223333:role/example"
  primary_container {
    image = "example.invalid/model:1"
  }
}

# MOOLE_CR_AWS_306 | 1/5 | missing
# Expected FAIL for the target rule
resource "aws_sagemaker_notebook_instance" "subject_306_1" {
  name = "example"
  role_arn = "arn:aws:iam::111122223333:role/example"
  instance_type = "ml.t3.medium"
}

# MOOLE_CR_AWS_306 | 2/5 | empty
# Expected FAIL for the target rule
resource "aws_sagemaker_notebook_instance" "subject_306_2" {
  name = "example"
  role_arn = "arn:aws:iam::111122223333:role/example"
  instance_type = "ml.t3.medium"
  subnet_id = ""
}

# MOOLE_CR_AWS_306 | 3/5 | missing single instance
# Expected FAIL for the target rule
resource "aws_sagemaker_notebook_instance" "subject_306_3" {
  count = 1
  name = "example"
  role_arn = "arn:aws:iam::111122223333:role/example"
  instance_type = "ml.t3.medium"
}

# MOOLE_CR_AWS_306 | 4/5 | empty keyed instance
# Expected FAIL for the target rule
resource "aws_sagemaker_notebook_instance" "subject_306_4" {
  for_each = { primary = true }
  name = "example"
  role_arn = "arn:aws:iam::111122223333:role/example"
  instance_type = "ml.t3.medium"
  subnet_id = ""
}

# MOOLE_CR_AWS_306 | 5/5 | missing conditional instance
# Expected FAIL for the target rule
resource "aws_sagemaker_notebook_instance" "subject_306_5" {
  count = true ? 1 : 0
  name = "example"
  role_arn = "arn:aws:iam::111122223333:role/example"
  instance_type = "ml.t3.medium"
}

# MOOLE_CR_AWS_371 | 1/5 | noncompliant
# Expected FAIL for the target rule
resource "aws_sagemaker_notebook_instance" "subject_371_1" {
  name = "example"
  role_arn = "arn:aws:iam::111122223333:role/example"
  instance_type = "ml.t3.medium"
  instance_metadata_service_configuration {
    minimum_instance_metadata_service_version = "1"
  }
}

# MOOLE_CR_AWS_371 | 2/5 | omitted
# Expected FAIL for the target rule
resource "aws_sagemaker_notebook_instance" "subject_371_2" {
  name = "example"
  role_arn = "arn:aws:iam::111122223333:role/example"
  instance_type = "ml.t3.medium"
}

# MOOLE_CR_AWS_371 | 3/5 | local noncompliant
# Expected FAIL for the target rule
locals {
  example_371_3 = "1"
}

resource "aws_sagemaker_notebook_instance" "subject_371_3" {
  name = "example"
  role_arn = "arn:aws:iam::111122223333:role/example"
  instance_type = "ml.t3.medium"
  instance_metadata_service_configuration {
    minimum_instance_metadata_service_version = local.example_371_3
  }
}

# MOOLE_CR_AWS_371 | 4/5 | noncompliant single instance
# Expected FAIL for the target rule
resource "aws_sagemaker_notebook_instance" "subject_371_4" {
  count = 1
  name = "example"
  role_arn = "arn:aws:iam::111122223333:role/example"
  instance_type = "ml.t3.medium"
  instance_metadata_service_configuration {
    minimum_instance_metadata_service_version = "1"
  }
}

# MOOLE_CR_AWS_371 | 5/5 | omitted keyed instance
# Expected FAIL for the target rule
resource "aws_sagemaker_notebook_instance" "subject_371_5" {
  for_each = { primary = true }
  name = "example"
  role_arn = "arn:aws:iam::111122223333:role/example"
  instance_type = "ml.t3.medium"
}

# MOOLE_CR_AWS_307 | 1/5 | noncompliant
# Expected FAIL for the target rule
resource "aws_sagemaker_notebook_instance" "subject_307_1" {
  name = "example"
  role_arn = "arn:aws:iam::111122223333:role/example"
  instance_type = "ml.t3.medium"
  root_access = "Enabled"
}

# MOOLE_CR_AWS_307 | 2/5 | omitted
# Expected FAIL for the target rule
resource "aws_sagemaker_notebook_instance" "subject_307_2" {
  name = "example"
  role_arn = "arn:aws:iam::111122223333:role/example"
  instance_type = "ml.t3.medium"
}

# MOOLE_CR_AWS_307 | 3/5 | local noncompliant
# Expected FAIL for the target rule
locals {
  example_307_3 = "Enabled"
}

resource "aws_sagemaker_notebook_instance" "subject_307_3" {
  name = "example"
  role_arn = "arn:aws:iam::111122223333:role/example"
  instance_type = "ml.t3.medium"
  root_access = local.example_307_3
}

# MOOLE_CR_AWS_307 | 4/5 | noncompliant single instance
# Expected FAIL for the target rule
resource "aws_sagemaker_notebook_instance" "subject_307_4" {
  count = 1
  name = "example"
  role_arn = "arn:aws:iam::111122223333:role/example"
  instance_type = "ml.t3.medium"
  root_access = "Enabled"
}

# MOOLE_CR_AWS_307 | 5/5 | omitted keyed instance
# Expected FAIL for the target rule
resource "aws_sagemaker_notebook_instance" "subject_307_5" {
  for_each = { primary = true }
  name = "example"
  role_arn = "arn:aws:iam::111122223333:role/example"
  instance_type = "ml.t3.medium"
}
