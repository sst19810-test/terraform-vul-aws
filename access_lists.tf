# Static tests for Moole Terraform AWS rules. Do not apply.

# MOOLE_CR_AWS_352 | 1/5 | ipv4 all
# Expected FAIL for the target rule
resource "aws_network_acl" "subject_352_1" {
  vpc_id = "vpc-00000000000000001"
  ingress {
    rule_no = 100
    action = "allow"
    protocol = "-1"
    from_port = 0
    to_port = 0
    cidr_block = "0.0.0.0/0"
  }
}

# MOOLE_CR_AWS_352 | 2/5 | ipv6 all
# Expected FAIL for the target rule
resource "aws_network_acl" "subject_352_2" {
  vpc_id = "vpc-00000000000000001"
  ingress {
    rule_no = 100
    action = "allow"
    protocol = "-1"
    from_port = 0
    to_port = 0
    ipv6_cidr_block = "::/0"
  }
}

# MOOLE_CR_AWS_352 | 3/5 | tcp all
# Expected FAIL for the target rule
resource "aws_network_acl" "subject_352_3" {
  vpc_id = "vpc-00000000000000001"
  ingress {
    rule_no = 100
    action = "allow"
    protocol = "tcp"
    from_port = 0
    to_port = 65535
    cidr_block = "0.0.0.0/0"
  }
}

# MOOLE_CR_AWS_352 | 4/5 | udp all
# Expected FAIL for the target rule
resource "aws_network_acl" "subject_352_4" {
  vpc_id = "vpc-00000000000000001"
  ingress {
    rule_no = 100
    action = "allow"
    protocol = "udp"
    from_port = 0
    to_port = 65535
    cidr_block = "0.0.0.0/0"
  }
}

# MOOLE_CR_AWS_352 | 5/5 | ipv6 tcp
# Expected FAIL for the target rule
resource "aws_network_acl" "subject_352_5" {
  vpc_id = "vpc-00000000000000001"
  ingress {
    rule_no = 100
    action = "allow"
    protocol = "tcp"
    from_port = 0
    to_port = 65535
    ipv6_cidr_block = "::/0"
  }
}

# MOOLE_CR_AWS_230 | 1/5 | ipv4
# Expected FAIL for the target rule
resource "aws_network_acl" "subject_230_1" {
  vpc_id = "vpc-00000000000000001"
  ingress {
    rule_no = 100
    action = "allow"
    protocol = "tcp"
    from_port = 20
    to_port = 20
    cidr_block = "0.0.0.0/0"
  }
}

# MOOLE_CR_AWS_230 | 2/5 | ipv6
# Expected FAIL for the target rule
resource "aws_network_acl" "subject_230_2" {
  vpc_id = "vpc-00000000000000001"
  ingress {
    rule_no = 100
    action = "allow"
    protocol = "tcp"
    from_port = 20
    to_port = 20
    ipv6_cidr_block = "::/0"
  }
}

# MOOLE_CR_AWS_230 | 3/5 | includes port
# Expected FAIL for the target rule
resource "aws_network_acl" "subject_230_3" {
  vpc_id = "vpc-00000000000000001"
  ingress {
    rule_no = 100
    action = "allow"
    protocol = "tcp"
    from_port = 19
    to_port = 21
    cidr_block = "0.0.0.0/0"
  }
}

# MOOLE_CR_AWS_230 | 4/5 | all tcp
# Expected FAIL for the target rule
resource "aws_network_acl" "subject_230_4" {
  vpc_id = "vpc-00000000000000001"
  ingress {
    rule_no = 100
    action = "allow"
    protocol = "tcp"
    from_port = 0
    to_port = 65535
    cidr_block = "0.0.0.0/0"
  }
}

# MOOLE_CR_AWS_230 | 5/5 | all protocols
# Expected FAIL for the target rule
resource "aws_network_acl" "subject_230_5" {
  vpc_id = "vpc-00000000000000001"
  ingress {
    rule_no = 100
    action = "allow"
    protocol = "-1"
    from_port = 0
    to_port = 0
    cidr_block = "0.0.0.0/0"
  }
}

# MOOLE_CR_AWS_229 | 1/5 | ipv4
# Expected FAIL for the target rule
resource "aws_network_acl" "subject_229_1" {
  vpc_id = "vpc-00000000000000001"
  ingress {
    rule_no = 100
    action = "allow"
    protocol = "tcp"
    from_port = 21
    to_port = 21
    cidr_block = "0.0.0.0/0"
  }
}

# MOOLE_CR_AWS_229 | 2/5 | ipv6
# Expected FAIL for the target rule
resource "aws_network_acl" "subject_229_2" {
  vpc_id = "vpc-00000000000000001"
  ingress {
    rule_no = 100
    action = "allow"
    protocol = "tcp"
    from_port = 21
    to_port = 21
    ipv6_cidr_block = "::/0"
  }
}

# MOOLE_CR_AWS_229 | 3/5 | includes port
# Expected FAIL for the target rule
resource "aws_network_acl" "subject_229_3" {
  vpc_id = "vpc-00000000000000001"
  ingress {
    rule_no = 100
    action = "allow"
    protocol = "tcp"
    from_port = 20
    to_port = 22
    cidr_block = "0.0.0.0/0"
  }
}

# MOOLE_CR_AWS_229 | 4/5 | all tcp
# Expected FAIL for the target rule
resource "aws_network_acl" "subject_229_4" {
  vpc_id = "vpc-00000000000000001"
  ingress {
    rule_no = 100
    action = "allow"
    protocol = "tcp"
    from_port = 0
    to_port = 65535
    cidr_block = "0.0.0.0/0"
  }
}

# MOOLE_CR_AWS_229 | 5/5 | all protocols
# Expected FAIL for the target rule
resource "aws_network_acl" "subject_229_5" {
  vpc_id = "vpc-00000000000000001"
  ingress {
    rule_no = 100
    action = "allow"
    protocol = "-1"
    from_port = 0
    to_port = 0
    cidr_block = "0.0.0.0/0"
  }
}

# MOOLE_CR_AWS_232 | 1/5 | ipv4
# Expected FAIL for the target rule
resource "aws_network_acl" "subject_232_1" {
  vpc_id = "vpc-00000000000000001"
  ingress {
    rule_no = 100
    action = "allow"
    protocol = "tcp"
    from_port = 22
    to_port = 22
    cidr_block = "0.0.0.0/0"
  }
}

# MOOLE_CR_AWS_232 | 2/5 | ipv6
# Expected FAIL for the target rule
resource "aws_network_acl" "subject_232_2" {
  vpc_id = "vpc-00000000000000001"
  ingress {
    rule_no = 100
    action = "allow"
    protocol = "tcp"
    from_port = 22
    to_port = 22
    ipv6_cidr_block = "::/0"
  }
}

# MOOLE_CR_AWS_232 | 3/5 | includes port
# Expected FAIL for the target rule
resource "aws_network_acl" "subject_232_3" {
  vpc_id = "vpc-00000000000000001"
  ingress {
    rule_no = 100
    action = "allow"
    protocol = "tcp"
    from_port = 21
    to_port = 23
    cidr_block = "0.0.0.0/0"
  }
}

# MOOLE_CR_AWS_232 | 4/5 | all tcp
# Expected FAIL for the target rule
resource "aws_network_acl" "subject_232_4" {
  vpc_id = "vpc-00000000000000001"
  ingress {
    rule_no = 100
    action = "allow"
    protocol = "tcp"
    from_port = 0
    to_port = 65535
    cidr_block = "0.0.0.0/0"
  }
}

# MOOLE_CR_AWS_232 | 5/5 | all protocols
# Expected FAIL for the target rule
resource "aws_network_acl" "subject_232_5" {
  vpc_id = "vpc-00000000000000001"
  ingress {
    rule_no = 100
    action = "allow"
    protocol = "-1"
    from_port = 0
    to_port = 0
    cidr_block = "0.0.0.0/0"
  }
}

# MOOLE_CR_AWS_231 | 1/5 | ipv4
# Expected FAIL for the target rule
resource "aws_network_acl" "subject_231_1" {
  vpc_id = "vpc-00000000000000001"
  ingress {
    rule_no = 100
    action = "allow"
    protocol = "tcp"
    from_port = 3389
    to_port = 3389
    cidr_block = "0.0.0.0/0"
  }
}

# MOOLE_CR_AWS_231 | 2/5 | ipv6
# Expected FAIL for the target rule
resource "aws_network_acl" "subject_231_2" {
  vpc_id = "vpc-00000000000000001"
  ingress {
    rule_no = 100
    action = "allow"
    protocol = "tcp"
    from_port = 3389
    to_port = 3389
    ipv6_cidr_block = "::/0"
  }
}

# MOOLE_CR_AWS_231 | 3/5 | includes port
# Expected FAIL for the target rule
resource "aws_network_acl" "subject_231_3" {
  vpc_id = "vpc-00000000000000001"
  ingress {
    rule_no = 100
    action = "allow"
    protocol = "tcp"
    from_port = 3388
    to_port = 3390
    cidr_block = "0.0.0.0/0"
  }
}

# MOOLE_CR_AWS_231 | 4/5 | all tcp
# Expected FAIL for the target rule
resource "aws_network_acl" "subject_231_4" {
  vpc_id = "vpc-00000000000000001"
  ingress {
    rule_no = 100
    action = "allow"
    protocol = "tcp"
    from_port = 0
    to_port = 65535
    cidr_block = "0.0.0.0/0"
  }
}

# MOOLE_CR_AWS_231 | 5/5 | all protocols
# Expected FAIL for the target rule
resource "aws_network_acl" "subject_231_5" {
  vpc_id = "vpc-00000000000000001"
  ingress {
    rule_no = 100
    action = "allow"
    protocol = "-1"
    from_port = 0
    to_port = 0
    cidr_block = "0.0.0.0/0"
  }
}

# MOOLE_CR_AWS_23 | 1/5 | group missing
# Expected FAIL for the target rule
resource "aws_security_group" "subject_23_1" {
  vpc_id = "vpc-00000000000000001"
  ingress {
    from_port = 80
    to_port = 80
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Web"
  }
}

# MOOLE_CR_AWS_23 | 2/5 | rule missing
# Expected FAIL for the target rule
resource "aws_security_group" "subject_23_2" {
  vpc_id = "vpc-00000000000000001"
  description = "Test"
  ingress {
    from_port = 80
    to_port = 80
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# MOOLE_CR_AWS_23 | 3/5 | empty
# Expected FAIL for the target rule
resource "aws_security_group" "subject_23_3" {
  vpc_id = "vpc-00000000000000001"
  description = "Test"
  ingress {
    from_port = 80
    to_port = 80
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = ""
  }
}

# MOOLE_CR_AWS_23 | 4/5 | space
# Expected FAIL for the target rule
resource "aws_security_group" "subject_23_4" {
  vpc_id = "vpc-00000000000000001"
  description = "Test"
  ingress {
    from_port = 80
    to_port = 80
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "  "
  }
}

# MOOLE_CR_AWS_23 | 5/5 | group missing single instance
# Expected FAIL for the target rule
resource "aws_security_group" "subject_23_5" {
  count = 1
  vpc_id = "vpc-00000000000000001"
  ingress {
    from_port = 80
    to_port = 80
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Web"
  }
}

# MOOLE_CR_AWS_382 | 1/5 | ipv4
# Expected FAIL for the target rule
resource "aws_security_group" "subject_382_1" {
  vpc_id = "vpc-00000000000000001"
  description = "Test traffic"
  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Test rule"
  }
}

# MOOLE_CR_AWS_382 | 2/5 | ipv6
# Expected FAIL for the target rule
resource "aws_security_group" "subject_382_2" {
  vpc_id = "vpc-00000000000000001"
  description = "Test traffic"
  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    ipv6_cidr_blocks = ["::/0"]
    description = "Test rule"
  }
}

# MOOLE_CR_AWS_382 | 3/5 | ipv4 single instance
# Expected FAIL for the target rule
resource "aws_security_group" "subject_382_3" {
  count = 1
  vpc_id = "vpc-00000000000000001"
  description = "Test traffic"
  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Test rule"
  }
}

# MOOLE_CR_AWS_382 | 4/5 | ipv6 keyed instance
# Expected FAIL for the target rule
resource "aws_security_group" "subject_382_4" {
  for_each = { primary = true }
  vpc_id = "vpc-00000000000000001"
  description = "Test traffic"
  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    ipv6_cidr_blocks = ["::/0"]
    description = "Test rule"
  }
}

# MOOLE_CR_AWS_382 | 5/5 | ipv4 conditional instance
# Expected FAIL for the target rule
resource "aws_security_group" "subject_382_5" {
  count = true ? 1 : 0
  vpc_id = "vpc-00000000000000001"
  description = "Test traffic"
  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Test rule"
  }
}

# MOOLE_CR_AWS_230_FTP | 1/5 | ipv4
# Expected FAIL for the target rule
resource "aws_security_group" "subject_230_ftp_1" {
  vpc_id = "vpc-00000000000000001"
  description = "Test traffic"
  ingress {
    from_port = 20
    to_port = 20
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Test rule"
  }
}

# MOOLE_CR_AWS_230_FTP | 2/5 | ipv6
# Expected FAIL for the target rule
resource "aws_security_group" "subject_230_ftp_2" {
  vpc_id = "vpc-00000000000000001"
  description = "Test traffic"
  ingress {
    from_port = 20
    to_port = 20
    protocol = "tcp"
    ipv6_cidr_blocks = ["::/0"]
    description = "Test rule"
  }
}

# MOOLE_CR_AWS_230_FTP | 3/5 | range
# Expected FAIL for the target rule
resource "aws_security_group" "subject_230_ftp_3" {
  vpc_id = "vpc-00000000000000001"
  description = "Test traffic"
  ingress {
    from_port = 19
    to_port = 21
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Test rule"
  }
}

# MOOLE_CR_AWS_230_FTP | 4/5 | ipv4 single instance
# Expected FAIL for the target rule
resource "aws_security_group" "subject_230_ftp_4" {
  count = 1
  vpc_id = "vpc-00000000000000001"
  description = "Test traffic"
  ingress {
    from_port = 20
    to_port = 20
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Test rule"
  }
}

# MOOLE_CR_AWS_230_FTP | 5/5 | ipv6 keyed instance
# Expected FAIL for the target rule
resource "aws_security_group" "subject_230_ftp_5" {
  for_each = { primary = true }
  vpc_id = "vpc-00000000000000001"
  description = "Test traffic"
  ingress {
    from_port = 20
    to_port = 20
    protocol = "tcp"
    ipv6_cidr_blocks = ["::/0"]
    description = "Test rule"
  }
}

# MOOLE_CR_AWS_229_ActiveFTP | 1/5 | ipv4
# Expected FAIL for the target rule
resource "aws_security_group" "subject_229_activeftp_1" {
  vpc_id = "vpc-00000000000000001"
  description = "Test traffic"
  ingress {
    from_port = 21
    to_port = 21
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Test rule"
  }
}

# MOOLE_CR_AWS_229_ActiveFTP | 2/5 | ipv6
# Expected FAIL for the target rule
resource "aws_security_group" "subject_229_activeftp_2" {
  vpc_id = "vpc-00000000000000001"
  description = "Test traffic"
  ingress {
    from_port = 21
    to_port = 21
    protocol = "tcp"
    ipv6_cidr_blocks = ["::/0"]
    description = "Test rule"
  }
}

# MOOLE_CR_AWS_229_ActiveFTP | 3/5 | range
# Expected FAIL for the target rule
resource "aws_security_group" "subject_229_activeftp_3" {
  vpc_id = "vpc-00000000000000001"
  description = "Test traffic"
  ingress {
    from_port = 20
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Test rule"
  }
}

# MOOLE_CR_AWS_229_ActiveFTP | 4/5 | ipv4 single instance
# Expected FAIL for the target rule
resource "aws_security_group" "subject_229_activeftp_4" {
  count = 1
  vpc_id = "vpc-00000000000000001"
  description = "Test traffic"
  ingress {
    from_port = 21
    to_port = 21
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Test rule"
  }
}

# MOOLE_CR_AWS_229_ActiveFTP | 5/5 | ipv6 keyed instance
# Expected FAIL for the target rule
resource "aws_security_group" "subject_229_activeftp_5" {
  for_each = { primary = true }
  vpc_id = "vpc-00000000000000001"
  description = "Test traffic"
  ingress {
    from_port = 21
    to_port = 21
    protocol = "tcp"
    ipv6_cidr_blocks = ["::/0"]
    description = "Test rule"
  }
}

# MOOLE_CR_AWS_24 | 1/5 | ipv4
# Expected FAIL for the target rule
resource "aws_security_group" "subject_24_1" {
  vpc_id = "vpc-00000000000000001"
  description = "Test traffic"
  ingress {
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Test rule"
  }
}

# MOOLE_CR_AWS_24 | 2/5 | ipv6
# Expected FAIL for the target rule
resource "aws_security_group" "subject_24_2" {
  vpc_id = "vpc-00000000000000001"
  description = "Test traffic"
  ingress {
    from_port = 22
    to_port = 22
    protocol = "tcp"
    ipv6_cidr_blocks = ["::/0"]
    description = "Test rule"
  }
}

# MOOLE_CR_AWS_24 | 3/5 | range
# Expected FAIL for the target rule
resource "aws_security_group" "subject_24_3" {
  vpc_id = "vpc-00000000000000001"
  description = "Test traffic"
  ingress {
    from_port = 21
    to_port = 23
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Test rule"
  }
}

# MOOLE_CR_AWS_24 | 4/5 | ipv4 single instance
# Expected FAIL for the target rule
resource "aws_security_group" "subject_24_4" {
  count = 1
  vpc_id = "vpc-00000000000000001"
  description = "Test traffic"
  ingress {
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Test rule"
  }
}

# MOOLE_CR_AWS_24 | 5/5 | ipv6 keyed instance
# Expected FAIL for the target rule
resource "aws_security_group" "subject_24_5" {
  for_each = { primary = true }
  vpc_id = "vpc-00000000000000001"
  description = "Test traffic"
  ingress {
    from_port = 22
    to_port = 22
    protocol = "tcp"
    ipv6_cidr_blocks = ["::/0"]
    description = "Test rule"
  }
}

# MOOLE_CR_AWS_25 | 1/5 | ipv4
# Expected FAIL for the target rule
resource "aws_security_group" "subject_25_1" {
  vpc_id = "vpc-00000000000000001"
  description = "Test traffic"
  ingress {
    from_port = 3389
    to_port = 3389
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Test rule"
  }
}

# MOOLE_CR_AWS_25 | 2/5 | ipv6
# Expected FAIL for the target rule
resource "aws_security_group" "subject_25_2" {
  vpc_id = "vpc-00000000000000001"
  description = "Test traffic"
  ingress {
    from_port = 3389
    to_port = 3389
    protocol = "tcp"
    ipv6_cidr_blocks = ["::/0"]
    description = "Test rule"
  }
}

# MOOLE_CR_AWS_25 | 3/5 | range
# Expected FAIL for the target rule
resource "aws_security_group" "subject_25_3" {
  vpc_id = "vpc-00000000000000001"
  description = "Test traffic"
  ingress {
    from_port = 3388
    to_port = 3390
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Test rule"
  }
}

# MOOLE_CR_AWS_25 | 4/5 | ipv4 single instance
# Expected FAIL for the target rule
resource "aws_security_group" "subject_25_4" {
  count = 1
  vpc_id = "vpc-00000000000000001"
  description = "Test traffic"
  ingress {
    from_port = 3389
    to_port = 3389
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Test rule"
  }
}

# MOOLE_CR_AWS_25 | 5/5 | ipv6 keyed instance
# Expected FAIL for the target rule
resource "aws_security_group" "subject_25_5" {
  for_each = { primary = true }
  vpc_id = "vpc-00000000000000001"
  description = "Test traffic"
  ingress {
    from_port = 3389
    to_port = 3389
    protocol = "tcp"
    ipv6_cidr_blocks = ["::/0"]
    description = "Test rule"
  }
}

# MOOLE_CR_AWS_260 | 1/5 | ipv4
# Expected FAIL for the target rule
resource "aws_security_group" "subject_260_1" {
  vpc_id = "vpc-00000000000000001"
  description = "Test traffic"
  ingress {
    from_port = 80
    to_port = 80
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Test rule"
  }
}

# MOOLE_CR_AWS_260 | 2/5 | ipv6
# Expected FAIL for the target rule
resource "aws_security_group" "subject_260_2" {
  vpc_id = "vpc-00000000000000001"
  description = "Test traffic"
  ingress {
    from_port = 80
    to_port = 80
    protocol = "tcp"
    ipv6_cidr_blocks = ["::/0"]
    description = "Test rule"
  }
}

# MOOLE_CR_AWS_260 | 3/5 | range
# Expected FAIL for the target rule
resource "aws_security_group" "subject_260_3" {
  vpc_id = "vpc-00000000000000001"
  description = "Test traffic"
  ingress {
    from_port = 79
    to_port = 81
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Test rule"
  }
}

# MOOLE_CR_AWS_260 | 4/5 | ipv4 single instance
# Expected FAIL for the target rule
resource "aws_security_group" "subject_260_4" {
  count = 1
  vpc_id = "vpc-00000000000000001"
  description = "Test traffic"
  ingress {
    from_port = 80
    to_port = 80
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Test rule"
  }
}

# MOOLE_CR_AWS_260 | 5/5 | ipv6 keyed instance
# Expected FAIL for the target rule
resource "aws_security_group" "subject_260_5" {
  for_each = { primary = true }
  vpc_id = "vpc-00000000000000001"
  description = "Test traffic"
  ingress {
    from_port = 80
    to_port = 80
    protocol = "tcp"
    ipv6_cidr_blocks = ["::/0"]
    description = "Test rule"
  }
}

# MOOLE_CR_AWS_277 | 1/5 | ipv4
# Expected FAIL for the target rule
resource "aws_security_group" "subject_277_1" {
  vpc_id = "vpc-00000000000000001"
  description = "Test traffic"
  ingress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Test rule"
  }
}

# MOOLE_CR_AWS_277 | 2/5 | ipv6
# Expected FAIL for the target rule
resource "aws_security_group" "subject_277_2" {
  vpc_id = "vpc-00000000000000001"
  description = "Test traffic"
  ingress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    ipv6_cidr_blocks = ["::/0"]
    description = "Test rule"
  }
}

# MOOLE_CR_AWS_277 | 3/5 | all tcp
# Expected FAIL for the target rule
resource "aws_security_group" "subject_277_3" {
  vpc_id = "vpc-00000000000000001"
  description = "Test traffic"
  ingress {
    from_port = 0
    to_port = 65535
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Test rule"
  }
}

# MOOLE_CR_AWS_277 | 4/5 | ipv4 single instance
# Expected FAIL for the target rule
resource "aws_security_group" "subject_277_4" {
  count = 1
  vpc_id = "vpc-00000000000000001"
  description = "Test traffic"
  ingress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Test rule"
  }
}

# MOOLE_CR_AWS_277 | 5/5 | ipv6 keyed instance
# Expected FAIL for the target rule
resource "aws_security_group" "subject_277_5" {
  for_each = { primary = true }
  vpc_id = "vpc-00000000000000001"
  description = "Test traffic"
  ingress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    ipv6_cidr_blocks = ["::/0"]
    description = "Test rule"
  }
}
