# Static tests for Moole Terraform AWS rules. Do not apply.

# MOOLE_CR_AWS_204 | 1/5 | plaintext snapshot
# Expected FAIL for the target rule
resource "aws_ebs_volume" "disk_204_1" {
  availability_zone = "us-east-1a"
  size = 8
  encrypted = false
}

resource "aws_ebs_snapshot" "source_204_1" {
  volume_id = aws_ebs_volume.disk_204_1.id
}

resource "aws_ami" "subject_204_1" {
  name = "example"
  root_device_name = "/dev/xvda"
  virtualization_type = "hvm"
  ebs_block_device {
    device_name = "/dev/xvda"
    snapshot_id = aws_ebs_snapshot.source_204_1.id
  }
}

# MOOLE_CR_AWS_204 | 2/5 | implicit snapshot
# Expected FAIL for the target rule
resource "aws_ebs_volume" "disk_204_2" {
  availability_zone = "us-east-1a"
  size = 8
}

resource "aws_ebs_snapshot" "source_204_2" {
  volume_id = aws_ebs_volume.disk_204_2.id
}

resource "aws_ami" "subject_204_2" {
  name = "example"
  root_device_name = "/dev/xvda"
  virtualization_type = "hvm"
  ebs_block_device {
    device_name = "/dev/xvda"
    snapshot_id = aws_ebs_snapshot.source_204_2.id
  }
}

# MOOLE_CR_AWS_204 | 3/5 | two plaintext disks
# Expected FAIL for the target rule
resource "aws_ebs_volume" "disk_204_3" {
  availability_zone = "us-east-1a"
  size = 8
  encrypted = false
}

resource "aws_ebs_snapshot" "source_204_3" {
  volume_id = aws_ebs_volume.disk_204_3.id
}

resource "aws_ami" "subject_204_3" {
  name = "example"
  ebs_block_device {
    device_name = "/dev/sdf"
    volume_size = 8
    encrypted = false
  }
  root_device_name = "/dev/xvda"
  virtualization_type = "hvm"
  ebs_block_device {
    device_name = "/dev/xvda"
    snapshot_id = aws_ebs_snapshot.source_204_3.id
  }
}

# MOOLE_CR_AWS_204 | 4/5 | implicit second disk
# Expected FAIL for the target rule
resource "aws_ebs_volume" "disk_204_4" {
  availability_zone = "us-east-1a"
  size = 8
  encrypted = false
}

resource "aws_ebs_snapshot" "source_204_4" {
  volume_id = aws_ebs_volume.disk_204_4.id
}

resource "aws_ami" "subject_204_4" {
  name = "example"
  ebs_block_device {
    device_name = "/dev/sdf"
    volume_size = 8
  }
  root_device_name = "/dev/xvda"
  virtualization_type = "hvm"
  ebs_block_device {
    device_name = "/dev/xvda"
    snapshot_id = aws_ebs_snapshot.source_204_4.id
  }
}

# MOOLE_CR_AWS_204 | 5/5 | encrypted root plaintext disk
# Expected FAIL for the target rule
resource "aws_ebs_volume" "disk_204_5" {
  availability_zone = "us-east-1a"
  size = 8
  encrypted = true
}

resource "aws_ebs_snapshot" "source_204_5" {
  volume_id = aws_ebs_volume.disk_204_5.id
}

resource "aws_ami" "subject_204_5" {
  name = "example"
  ebs_block_device {
    device_name = "/dev/sdf"
    volume_size = 8
    encrypted = false
  }
  root_device_name = "/dev/xvda"
  virtualization_type = "hvm"
  ebs_block_device {
    device_name = "/dev/xvda"
    snapshot_id = aws_ebs_snapshot.source_204_5.id
  }
}

# MOOLE_CR_AWS_106 | 1/5 | disabled
# Expected FAIL for the target rule
provider "aws" {
  region = "us-east-1"
  allowed_account_ids = ["111122223333"]
}

resource "aws_ebs_encryption_by_default" "subject_106_1" {
  enabled = false
}

# MOOLE_CR_AWS_106 | 2/5 | local disabled
# Expected FAIL for the target rule
provider "aws" {
  alias = "baseline2"
  region = "us-west-1"
}

locals {
  example_106_2 = false
}

resource "aws_ebs_encryption_by_default" "subject_106_2" {
  provider = aws.baseline2
  enabled = local.example_106_2
}

# MOOLE_CR_AWS_106 | 3/5 | disabled single instance
# Expected FAIL for the target rule
provider "aws" {
  alias = "baseline3"
  region = "us-west-2"
}

resource "aws_ebs_encryption_by_default" "subject_106_3" {
  count = 1
  provider = aws.baseline3
  enabled = false
}

# MOOLE_CR_AWS_106 | 4/5 | local disabled keyed instance
# Expected FAIL for the target rule
provider "aws" {
  alias = "baseline4"
  region = "eu-west-1"
}

locals {
  example_106_4 = false
}

resource "aws_ebs_encryption_by_default" "subject_106_4" {
  for_each = { primary = true }
  provider = aws.baseline4
  enabled = local.example_106_4
}

# MOOLE_CR_AWS_106 | 5/5 | disabled conditional instance
# Expected FAIL for the target rule
provider "aws" {
  alias = "baseline5"
  region = "eu-west-2"
}

resource "aws_ebs_encryption_by_default" "subject_106_5" {
  count = true ? 1 : 0
  provider = aws.baseline5
  enabled = false
}

# MOOLE_CR_AWS_199 | 1/5 | plaintext parent
# Expected FAIL for the target rule
resource "aws_ebs_volume" "disk_199_1" {
  availability_zone = "us-east-1a"
  size = 8
  encrypted = false
}

resource "aws_ebs_snapshot" "source_199_1" {
  volume_id = aws_ebs_volume.disk_199_1.id
}

resource "aws_ami" "parent_199_1" {
  name = "example"
  root_device_name = "/dev/xvda"
  virtualization_type = "hvm"
  ebs_block_device {
    device_name = "/dev/xvda"
    snapshot_id = aws_ebs_snapshot.source_199_1.id
  }
}

resource "aws_imagebuilder_image_recipe" "recipe_199_1" {
  name = "recipe"
  version = "1.0.0"
  parent_image = aws_ami.parent_199_1.id
}

resource "aws_imagebuilder_distribution_configuration" "subject_199_1" {
  name = "distribution"
  distribution {
    region = "us-east-1"
    ami_distribution_configuration {
      name = "sample-{{ imagebuilder:buildDate }}"
    }
  }
}

resource "aws_imagebuilder_image_pipeline" "pipeline_199_1" {
  name = "pipeline"
  image_recipe_arn = aws_imagebuilder_image_recipe.recipe_199_1.arn
  distribution_configuration_arn = aws_imagebuilder_distribution_configuration.subject_199_1.arn
  infrastructure_configuration_arn = "arn:aws:imagebuilder:us-east-1:121992333333:infrastructure-configuration/test"
}

# MOOLE_CR_AWS_199 | 2/5 | larger plaintext snapshot
# Expected FAIL for the target rule
resource "aws_ebs_volume" "disk_199_2" {
  availability_zone = "us-east-1a"
  size = 16
  encrypted = false
}

resource "aws_ebs_snapshot" "source_199_2" {
  volume_id = aws_ebs_volume.disk_199_2.id
}

resource "aws_ami" "parent_199_2" {
  name = "example"
  root_device_name = "/dev/xvda"
  virtualization_type = "hvm"
  ebs_block_device {
    device_name = "/dev/xvda"
    snapshot_id = aws_ebs_snapshot.source_199_2.id
  }
}

resource "aws_imagebuilder_image_recipe" "recipe_199_2" {
  name = "recipe"
  version = "1.0.0"
  parent_image = aws_ami.parent_199_2.id
}

resource "aws_imagebuilder_distribution_configuration" "subject_199_2" {
  name = "distribution"
  distribution {
    region = "us-east-1"
    ami_distribution_configuration {
      description = "Second unencrypted image"
      name = "sample-{{ imagebuilder:buildDate }}"
    }
  }
}

resource "aws_imagebuilder_image_pipeline" "pipeline_199_2" {
  name = "pipeline"
  image_recipe_arn = aws_imagebuilder_image_recipe.recipe_199_2.arn
  distribution_configuration_arn = aws_imagebuilder_distribution_configuration.subject_199_2.arn
  infrastructure_configuration_arn = "arn:aws:imagebuilder:us-east-1:121992333333:infrastructure-configuration/test"
}

# MOOLE_CR_AWS_199 | 3/5 | implicit parent
# Expected FAIL for the target rule
resource "aws_ebs_volume" "disk_199_3" {
  availability_zone = "us-east-1a"
  size = 8
}

resource "aws_ebs_snapshot" "source_199_3" {
  volume_id = aws_ebs_volume.disk_199_3.id
}

resource "aws_ami" "parent_199_3" {
  name = "example"
  root_device_name = "/dev/xvda"
  virtualization_type = "hvm"
  ebs_block_device {
    device_name = "/dev/xvda"
    snapshot_id = aws_ebs_snapshot.source_199_3.id
  }
}

resource "aws_imagebuilder_image_recipe" "recipe_199_3" {
  name = "recipe"
  version = "1.0.0"
  parent_image = aws_ami.parent_199_3.id
}

resource "aws_imagebuilder_distribution_configuration" "subject_199_3" {
  name = "distribution"
  distribution {
    region = "us-east-1"
    ami_distribution_configuration {
      name = "sample-{{ imagebuilder:buildDate }}"
    }
  }
}

resource "aws_imagebuilder_image_pipeline" "pipeline_199_3" {
  name = "pipeline"
  image_recipe_arn = aws_imagebuilder_image_recipe.recipe_199_3.arn
  distribution_configuration_arn = aws_imagebuilder_distribution_configuration.subject_199_3.arn
  infrastructure_configuration_arn = "arn:aws:imagebuilder:us-east-1:121992333333:infrastructure-configuration/test"
}

# MOOLE_CR_AWS_199 | 4/5 | extra plaintext volume
# Expected FAIL for the target rule
resource "aws_ebs_volume" "disk_199_4" {
  availability_zone = "us-east-1a"
  size = 8
  encrypted = false
}

resource "aws_ebs_snapshot" "source_199_4" {
  volume_id = aws_ebs_volume.disk_199_4.id
}

resource "aws_ami" "parent_199_4" {
  name = "example"
  root_device_name = "/dev/xvda"
  virtualization_type = "hvm"
  ebs_block_device {
    device_name = "/dev/xvda"
    snapshot_id = aws_ebs_snapshot.source_199_4.id
  }
}

resource "aws_imagebuilder_image_recipe" "recipe_199_4" {
  name = "recipe"
  version = "1.0.0"
  block_device_mapping {
    device_name = "/dev/sdf"
    ebs {
      volume_size = 8
      encrypted = false
    }
  }
  parent_image = aws_ami.parent_199_4.id
}

resource "aws_imagebuilder_distribution_configuration" "subject_199_4" {
  name = "distribution"
  distribution {
    region = "us-east-1"
    ami_distribution_configuration {
      name = "sample-{{ imagebuilder:buildDate }}"
    }
  }
}

resource "aws_imagebuilder_image_pipeline" "pipeline_199_4" {
  name = "pipeline"
  image_recipe_arn = aws_imagebuilder_image_recipe.recipe_199_4.arn
  distribution_configuration_arn = aws_imagebuilder_distribution_configuration.subject_199_4.arn
  infrastructure_configuration_arn = "arn:aws:imagebuilder:us-east-1:121992333333:infrastructure-configuration/test"
}

# MOOLE_CR_AWS_199 | 5/5 | implicit extra volume
# Expected FAIL for the target rule
resource "aws_ebs_volume" "disk_199_5" {
  availability_zone = "us-east-1a"
  size = 8
  encrypted = false
}

resource "aws_ebs_snapshot" "source_199_5" {
  volume_id = aws_ebs_volume.disk_199_5.id
}

resource "aws_ami" "parent_199_5" {
  name = "example"
  root_device_name = "/dev/xvda"
  virtualization_type = "hvm"
  ebs_block_device {
    device_name = "/dev/xvda"
    snapshot_id = aws_ebs_snapshot.source_199_5.id
  }
}

resource "aws_imagebuilder_image_recipe" "recipe_199_5" {
  name = "recipe"
  version = "1.0.0"
  block_device_mapping {
    device_name = "/dev/sdf"
    ebs {
      volume_size = 8
    }
  }
  parent_image = aws_ami.parent_199_5.id
}

resource "aws_imagebuilder_distribution_configuration" "subject_199_5" {
  name = "distribution"
  distribution {
    region = "us-east-1"
    ami_distribution_configuration {
      name = "sample-{{ imagebuilder:buildDate }}"
    }
  }
}

resource "aws_imagebuilder_image_pipeline" "pipeline_199_5" {
  name = "pipeline"
  image_recipe_arn = aws_imagebuilder_image_recipe.recipe_199_5.arn
  distribution_configuration_arn = aws_imagebuilder_distribution_configuration.subject_199_5.arn
  infrastructure_configuration_arn = "arn:aws:imagebuilder:us-east-1:121992333333:infrastructure-configuration/test"
}

# MOOLE_CR_AWS_200 | 1/5 | plaintext added disk
# Expected FAIL for the target rule
resource "aws_ebs_volume" "disk_200_1" {
  availability_zone = "us-east-1a"
  size = 8
  encrypted = true
}

resource "aws_ebs_snapshot" "source_200_1" {
  volume_id = aws_ebs_volume.disk_200_1.id
}

resource "aws_ami" "parent_200_1" {
  name = "example"
  root_device_name = "/dev/xvda"
  virtualization_type = "hvm"
  ebs_block_device {
    device_name = "/dev/xvda"
    snapshot_id = aws_ebs_snapshot.source_200_1.id
  }
}

resource "aws_imagebuilder_image_recipe" "subject_200_1" {
  name = "recipe"
  version = "1.0.0"
  parent_image = aws_ami.parent_200_1.id
  block_device_mapping {
    device_name = "/dev/sdf"
    ebs {
      volume_size = 8
      encrypted = false
    }
  }
}

# MOOLE_CR_AWS_200 | 2/5 | implicit added disk
# Expected FAIL for the target rule
resource "aws_ebs_volume" "disk_200_2" {
  availability_zone = "us-east-1a"
  size = 8
  encrypted = true
}

resource "aws_ebs_snapshot" "source_200_2" {
  volume_id = aws_ebs_volume.disk_200_2.id
}

resource "aws_ami" "parent_200_2" {
  name = "example"
  root_device_name = "/dev/xvda"
  virtualization_type = "hvm"
  ebs_block_device {
    device_name = "/dev/xvda"
    snapshot_id = aws_ebs_snapshot.source_200_2.id
  }
}

resource "aws_imagebuilder_image_recipe" "subject_200_2" {
  name = "recipe"
  version = "1.0.0"
  parent_image = aws_ami.parent_200_2.id
  block_device_mapping {
    device_name = "/dev/sdf"
    ebs {
      volume_size = 8
    }
  }
}

# MOOLE_CR_AWS_200 | 3/5 | plaintext parent and disk
# Expected FAIL for the target rule
resource "aws_ebs_volume" "disk_200_3" {
  availability_zone = "us-east-1a"
  size = 8
  encrypted = false
}

resource "aws_ebs_snapshot" "source_200_3" {
  volume_id = aws_ebs_volume.disk_200_3.id
}

resource "aws_ami" "parent_200_3" {
  name = "example"
  root_device_name = "/dev/xvda"
  virtualization_type = "hvm"
  ebs_block_device {
    device_name = "/dev/xvda"
    snapshot_id = aws_ebs_snapshot.source_200_3.id
  }
}

resource "aws_imagebuilder_image_recipe" "subject_200_3" {
  name = "recipe"
  version = "1.0.0"
  parent_image = aws_ami.parent_200_3.id
  block_device_mapping {
    device_name = "/dev/sdf"
    ebs {
      volume_size = 8
      encrypted = false
    }
  }
}

# MOOLE_CR_AWS_200 | 4/5 | plaintext parent implicit disk
# Expected FAIL for the target rule
resource "aws_ebs_volume" "disk_200_4" {
  availability_zone = "us-east-1a"
  size = 8
  encrypted = false
}

resource "aws_ebs_snapshot" "source_200_4" {
  volume_id = aws_ebs_volume.disk_200_4.id
}

resource "aws_ami" "parent_200_4" {
  name = "example"
  root_device_name = "/dev/xvda"
  virtualization_type = "hvm"
  ebs_block_device {
    device_name = "/dev/xvda"
    snapshot_id = aws_ebs_snapshot.source_200_4.id
  }
}

resource "aws_imagebuilder_image_recipe" "subject_200_4" {
  name = "recipe"
  version = "1.0.0"
  parent_image = aws_ami.parent_200_4.id
  block_device_mapping {
    device_name = "/dev/sdf"
    ebs {
      volume_size = 8
    }
  }
}

# MOOLE_CR_AWS_200 | 5/5 | plaintext gp3
# Expected FAIL for the target rule
resource "aws_ebs_volume" "disk_200_5" {
  availability_zone = "us-east-1a"
  size = 8
  encrypted = true
}

resource "aws_ebs_snapshot" "source_200_5" {
  volume_id = aws_ebs_volume.disk_200_5.id
}

resource "aws_ami" "parent_200_5" {
  name = "example"
  root_device_name = "/dev/xvda"
  virtualization_type = "hvm"
  ebs_block_device {
    device_name = "/dev/xvda"
    snapshot_id = aws_ebs_snapshot.source_200_5.id
  }
}

resource "aws_imagebuilder_image_recipe" "subject_200_5" {
  name = "recipe"
  version = "1.0.0"
  parent_image = aws_ami.parent_200_5.id
  block_device_mapping {
    device_name = "/dev/sdf"
    ebs {
      volume_size = 8
      volume_type = "gp3"
      encrypted = false
    }
  }
}
