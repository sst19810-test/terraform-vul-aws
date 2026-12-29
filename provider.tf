# Static tests for Moole Terraform AWS rules. Do not apply.

# MOOLE_CR_AWS_41 | 1/5 | example key id
# Expected FAIL for the target rule
provider "aws" {
  alias = "fixture1"
  region = "us-east-1"
  access_key = "AKIAQ7TESTONLY0000ZZ"
}

# MOOLE_CR_AWS_41 | 2/5 | example secret
# Expected FAIL for the target rule
provider "aws" {
  alias = "fixture2"
  region = "us-east-1"
  secret_key = "FAKEtestOnly0000Zx4YZx4YZx4YZx4YZx4YZx4Y"
}

# MOOLE_CR_AWS_41 | 3/5 | local key id
# Expected FAIL for the target rule
locals {
  sample_id_41 = "AKIAQ7TESTONLY0000ZZ"
}

provider "aws" {
  alias = "fixture3"
  region = "us-east-1"
  access_key = local.sample_id_41
}

# MOOLE_CR_AWS_41 | 4/5 | local secret
# Expected FAIL for the target rule
locals {
  sample_secret_41 = "FAKEtestOnly0000Zx4YZx4YZx4YZx4YZx4YZx4Y"
}

provider "aws" {
  alias = "fixture4"
  region = "us-east-1"
  secret_key = local.sample_secret_41
}

# MOOLE_CR_AWS_41 | 5/5 | example pair
# Expected FAIL for the target rule
provider "aws" {
  alias = "fixture5"
  region = "us-east-1"
  access_key = "AKIAQ7TESTONLY0000ZZ"
  secret_key = "FAKEtestOnly0000Zx4YZx4YZx4YZx4YZx4YZx4Y"
}
