# Static tests for Moole Terraform AWS rules. Do not apply.

# MOOLE_CR_AWS_205 | 1/5 | everyone
# Expected FAIL for the target rule
resource "aws_ami_launch_permission" "subject_205_1" {
  image_id = "ami-00000000000000001"
  group = "all"
}

# MOOLE_CR_AWS_205 | 2/5 | public local
# Expected FAIL for the target rule
locals {
  example_205_2 = "all"
}

resource "aws_ami_launch_permission" "subject_205_2" {
  image_id = "ami-00000000000000002"
  group = local.example_205_2
}

# MOOLE_CR_AWS_205 | 3/5 | everyone single instance
# Expected FAIL for the target rule
resource "aws_ami_launch_permission" "subject_205_3" {
  count = 1
  image_id = "ami-00000000000000003"
  group = "all"
}

# MOOLE_CR_AWS_205 | 4/5 | public local keyed instance
# Expected FAIL for the target rule
locals {
  example_205_4 = "all"
}

resource "aws_ami_launch_permission" "subject_205_4" {
  for_each = { primary = true }
  image_id = "ami-00000000000000004"
  group = local.example_205_4
}

# MOOLE_CR_AWS_205 | 5/5 | everyone conditional instance
# Expected FAIL for the target rule
resource "aws_ami_launch_permission" "subject_205_5" {
  count = true ? 1 : 0
  image_id = "ami-00000000000000005"
  group = "all"
}

# MOOLE_CR_AWS_386 | 1/5 | latest unscoped
# Expected FAIL for the target rule
data "aws_ami" "subject_386_1" {
  most_recent = true
  allow_unsafe_filter = true
}

# MOOLE_CR_AWS_386 | 2/5 | name only
# Expected FAIL for the target rule
data "aws_ami" "subject_386_2" {
  most_recent = true
  allow_unsafe_filter = true
  filter {
    name = "name"
    values = ["app-*"]
  }
}

# MOOLE_CR_AWS_386 | 3/5 | latest unscoped single instance
# Expected FAIL for the target rule
data "aws_ami" "subject_386_3" {
  count = 1
  most_recent = true
  allow_unsafe_filter = true
}

# MOOLE_CR_AWS_386 | 4/5 | name only keyed instance
# Expected FAIL for the target rule
data "aws_ami" "subject_386_4" {
  for_each = { primary = true }
  most_recent = true
  allow_unsafe_filter = true
  filter {
    name = "name"
    values = ["app-*"]
  }
}

# MOOLE_CR_AWS_386 | 5/5 | latest unscoped conditional instance
# Expected FAIL for the target rule
data "aws_ami" "subject_386_5" {
  count = true ? 1 : 0
  most_recent = true
  allow_unsafe_filter = true
}

# MOOLE_CR_AWS_3 | 1/5 | disabled
# Expected FAIL for the target rule
resource "aws_ebs_volume" "subject_3_1" {
  availability_zone = "us-east-1a"
  size = 10
  encrypted = false
}

# MOOLE_CR_AWS_3 | 2/5 | omitted
# Expected FAIL for the target rule
resource "aws_ebs_volume" "subject_3_2" {
  availability_zone = "us-east-1a"
  size = 10
}

# MOOLE_CR_AWS_3 | 3/5 | local disabled
# Expected FAIL for the target rule
locals {
  example_3_3 = false
}

resource "aws_ebs_volume" "subject_3_3" {
  availability_zone = "us-east-1a"
  size = 10
  encrypted = local.example_3_3
}

# MOOLE_CR_AWS_3 | 4/5 | disabled single instance
# Expected FAIL for the target rule
resource "aws_ebs_volume" "subject_3_4" {
  count = 1
  availability_zone = "us-east-1a"
  size = 10
  encrypted = false
}

# MOOLE_CR_AWS_3 | 5/5 | omitted keyed instance
# Expected FAIL for the target rule
resource "aws_ebs_volume" "subject_3_5" {
  for_each = { primary = true }
  availability_zone = "us-east-1a"
  size = 10
}

# MOOLE_CR_AWS_79 | 1/5 | optional
# Expected FAIL for the target rule
resource "aws_instance" "subject_79_1" {
  ami = "ami-00000000000000001"
  instance_type = "t3.micro"
  metadata_options {
    http_tokens = "optional"
  }
}

# MOOLE_CR_AWS_79 | 2/5 | missing
# Expected FAIL for the target rule
resource "aws_instance" "subject_79_2" {
  ami = "ami-00000000000000001"
  instance_type = "t3.micro"
}

# MOOLE_CR_AWS_79 | 3/5 | endpoint only
# Expected FAIL for the target rule
resource "aws_instance" "subject_79_3" {
  ami = "ami-00000000000000001"
  instance_type = "t3.micro"
  metadata_options {
    http_endpoint = "enabled"
  }
}

# MOOLE_CR_AWS_79 | 4/5 | optional single instance
# Expected FAIL for the target rule
resource "aws_instance" "subject_79_4" {
  count = 1
  ami = "ami-00000000000000001"
  instance_type = "t3.micro"
  metadata_options {
    http_tokens = "optional"
  }
}

# MOOLE_CR_AWS_79 | 5/5 | missing keyed instance
# Expected FAIL for the target rule
resource "aws_instance" "subject_79_5" {
  for_each = { primary = true }
  ami = "ami-00000000000000001"
  instance_type = "t3.micro"
}

# MOOLE_CR_AWS_8 | 1/5 | disabled
# Expected FAIL for the target rule
resource "aws_launch_configuration" "subject_8_1" {
  image_id = "ami-00000000000000001"
  instance_type = "t3.micro"
  root_block_device {
    encrypted = false
  }
}

# MOOLE_CR_AWS_8 | 2/5 | local disabled
# Expected FAIL for the target rule
locals {
  example_8_2 = false
}

resource "aws_launch_configuration" "subject_8_2" {
  image_id = "ami-00000000000000001"
  instance_type = "t3.micro"
  root_block_device {
    encrypted = local.example_8_2
  }
}

# MOOLE_CR_AWS_8 | 3/5 | disabled single instance
# Expected FAIL for the target rule
resource "aws_launch_configuration" "subject_8_3" {
  count = 1
  image_id = "ami-00000000000000001"
  instance_type = "t3.micro"
  root_block_device {
    encrypted = false
  }
}

# MOOLE_CR_AWS_8 | 4/5 | local disabled keyed instance
# Expected FAIL for the target rule
locals {
  example_8_4 = false
}

resource "aws_launch_configuration" "subject_8_4" {
  for_each = { primary = true }
  image_id = "ami-00000000000000001"
  instance_type = "t3.micro"
  root_block_device {
    encrypted = local.example_8_4
  }
}

# MOOLE_CR_AWS_8 | 5/5 | disabled conditional instance
# Expected FAIL for the target rule
resource "aws_launch_configuration" "subject_8_5" {
  count = true ? 1 : 0
  image_id = "ami-00000000000000001"
  instance_type = "t3.micro"
  root_block_device {
    encrypted = false
  }
}

# MOOLE_CR_AWS_341 | 1/5 | two
# Expected FAIL for the target rule
resource "aws_launch_template" "subject_341_1" {
  image_id = "ami-00000000000000001"
  instance_type = "t3.micro"
  metadata_options {
    http_put_response_hop_limit = 2
    http_endpoint = "enabled"
  }
}

# MOOLE_CR_AWS_341 | 2/5 | maximum
# Expected FAIL for the target rule
resource "aws_launch_template" "subject_341_2" {
  image_id = "ami-00000000000000001"
  instance_type = "t3.micro"
  metadata_options {
    http_put_response_hop_limit = 64
    http_endpoint = "enabled"
  }
}

# MOOLE_CR_AWS_341 | 3/5 | two single instance
# Expected FAIL for the target rule
resource "aws_launch_template" "subject_341_3" {
  count = 1
  image_id = "ami-00000000000000001"
  instance_type = "t3.micro"
  metadata_options {
    http_put_response_hop_limit = 2
    http_endpoint = "enabled"
  }
}

# MOOLE_CR_AWS_341 | 4/5 | maximum keyed instance
# Expected FAIL for the target rule
resource "aws_launch_template" "subject_341_4" {
  for_each = { primary = true }
  image_id = "ami-00000000000000001"
  instance_type = "t3.micro"
  metadata_options {
    http_put_response_hop_limit = 64
    http_endpoint = "enabled"
  }
}

# MOOLE_CR_AWS_341 | 5/5 | two conditional instance
# Expected FAIL for the target rule
resource "aws_launch_template" "subject_341_5" {
  count = true ? 1 : 0
  image_id = "ami-00000000000000001"
  instance_type = "t3.micro"
  metadata_options {
    http_put_response_hop_limit = 2
    http_endpoint = "enabled"
  }
}

# MOOLE_CR_AWS_88 | 1/5 | enabled
# Expected FAIL for the target rule
resource "aws_instance" "subject_88_1" {
  ami = "ami-00000000000000001"
  instance_type = "t3.micro"
  associate_public_ip_address = true
}

# MOOLE_CR_AWS_88 | 2/5 | local enabled
# Expected FAIL for the target rule
locals {
  example_88_2 = true
}

resource "aws_instance" "subject_88_2" {
  ami = "ami-00000000000000001"
  instance_type = "t3.micro"
  associate_public_ip_address = local.example_88_2
}

# MOOLE_CR_AWS_88 | 3/5 | enabled single instance
# Expected FAIL for the target rule
resource "aws_instance" "subject_88_3" {
  count = 1
  ami = "ami-00000000000000001"
  instance_type = "t3.micro"
  associate_public_ip_address = true
}

# MOOLE_CR_AWS_88 | 4/5 | local enabled keyed instance
# Expected FAIL for the target rule
locals {
  example_88_4 = true
}

resource "aws_instance" "subject_88_4" {
  for_each = { primary = true }
  ami = "ami-00000000000000001"
  instance_type = "t3.micro"
  associate_public_ip_address = local.example_88_4
}

# MOOLE_CR_AWS_88 | 5/5 | enabled conditional instance
# Expected FAIL for the target rule
resource "aws_instance" "subject_88_5" {
  count = true ? 1 : 0
  ami = "ami-00000000000000001"
  instance_type = "t3.micro"
  associate_public_ip_address = true
}

# MOOLE_CR_AWS_EC2_TERMINATION_PROTECTION_1 | 1/5 | disabled
# Expected FAIL for the target rule
resource "aws_instance" "subject_ec2_termination_protection_1_1" {
  ami = "ami-00000000000000001"
  instance_type = "t3.micro"
  disable_api_termination = false
}

# MOOLE_CR_AWS_EC2_TERMINATION_PROTECTION_1 | 2/5 | omitted
# Expected FAIL for the target rule
resource "aws_instance" "subject_ec2_termination_protection_1_2" {
  ami = "ami-00000000000000001"
  instance_type = "t3.micro"
}

# MOOLE_CR_AWS_EC2_TERMINATION_PROTECTION_1 | 3/5 | local disabled
# Expected FAIL for the target rule
locals {
  example_ec2_termination_protection_1_3 = false
}

resource "aws_instance" "subject_ec2_termination_protection_1_3" {
  ami = "ami-00000000000000001"
  instance_type = "t3.micro"
  disable_api_termination = local.example_ec2_termination_protection_1_3
}

# MOOLE_CR_AWS_EC2_TERMINATION_PROTECTION_1 | 4/5 | disabled single instance
# Expected FAIL for the target rule
resource "aws_instance" "subject_ec2_termination_protection_1_4" {
  count = 1
  ami = "ami-00000000000000001"
  instance_type = "t3.micro"
  disable_api_termination = false
}

# MOOLE_CR_AWS_EC2_TERMINATION_PROTECTION_1 | 5/5 | omitted keyed instance
# Expected FAIL for the target rule
resource "aws_instance" "subject_ec2_termination_protection_1_5" {
  for_each = { primary = true }
  ami = "ami-00000000000000001"
  instance_type = "t3.micro"
}

# MOOLE_CR_AWS_46 | 1/5 | fake key
# Expected FAIL for the target rule
resource "aws_instance" "subject_46_1" {
  ami = "ami-00000000000000001"
  instance_type = "t3.micro"
  user_data = "#!/bin/sh\nexport AWS_SECRET_ACCESS_KEY=FAKEtestOnly0000Zx4YZx4YZx4YZx4YZx4YZx4Y"
}

# MOOLE_CR_AWS_46 | 2/5 | fake key single instance
# Expected FAIL for the target rule
resource "aws_instance" "subject_46_2" {
  count = 1
  ami = "ami-00000000000000001"
  instance_type = "t3.micro"
  user_data = "#!/bin/sh\nexport AWS_SECRET_ACCESS_KEY=FAKEtestOnly0000Zx4YZx4YZx4YZx4YZx4YZx4Y"
}

# MOOLE_CR_AWS_46 | 3/5 | fake key keyed instance
# Expected FAIL for the target rule
resource "aws_instance" "subject_46_3" {
  for_each = { primary = true }
  ami = "ami-00000000000000001"
  instance_type = "t3.micro"
  user_data = "#!/bin/sh\nexport AWS_SECRET_ACCESS_KEY=FAKEtestOnly0000Zx4YZx4YZx4YZx4YZx4YZx4Y"
}

# MOOLE_CR_AWS_46 | 4/5 | fake key conditional instance
# Expected FAIL for the target rule
resource "aws_instance" "subject_46_4" {
  count = true ? 1 : 0
  ami = "ami-00000000000000001"
  instance_type = "t3.micro"
  user_data = "#!/bin/sh\nexport AWS_SECRET_ACCESS_KEY=FAKEtestOnly0000Zx4YZx4YZx4YZx4YZx4YZx4Y"
}

# MOOLE_CR_AWS_46 | 5/5 | fake key set instance
# Expected FAIL for the target rule
resource "aws_instance" "subject_46_5" {
  for_each = toset(["primary"])
  ami = "ami-00000000000000001"
  instance_type = "t3.micro"
  user_data = "#!/bin/sh\nexport AWS_SECRET_ACCESS_KEY=FAKEtestOnly0000Zx4YZx4YZx4YZx4YZx4YZx4Y"
}

# MOOLE_CR_AWS_389 | 1/5 | enabled
# Expected FAIL for the target rule
resource "aws_launch_configuration" "subject_389_1" {
  image_id = "ami-00000000000000001"
  instance_type = "t3.micro"
  associate_public_ip_address = true
}

# MOOLE_CR_AWS_389 | 2/5 | local enabled
# Expected FAIL for the target rule
locals {
  example_389_2 = true
}

resource "aws_launch_configuration" "subject_389_2" {
  image_id = "ami-00000000000000001"
  instance_type = "t3.micro"
  associate_public_ip_address = local.example_389_2
}

# MOOLE_CR_AWS_389 | 3/5 | enabled single instance
# Expected FAIL for the target rule
resource "aws_launch_configuration" "subject_389_3" {
  count = 1
  image_id = "ami-00000000000000001"
  instance_type = "t3.micro"
  associate_public_ip_address = true
}

# MOOLE_CR_AWS_389 | 4/5 | local enabled keyed instance
# Expected FAIL for the target rule
locals {
  example_389_4 = true
}

resource "aws_launch_configuration" "subject_389_4" {
  for_each = { primary = true }
  image_id = "ami-00000000000000001"
  instance_type = "t3.micro"
  associate_public_ip_address = local.example_389_4
}

# MOOLE_CR_AWS_389 | 5/5 | enabled conditional instance
# Expected FAIL for the target rule
resource "aws_launch_configuration" "subject_389_5" {
  count = true ? 1 : 0
  image_id = "ami-00000000000000001"
  instance_type = "t3.micro"
  associate_public_ip_address = true
}
