# Static tests for Moole Terraform AWS rules. Do not apply.

# MOOLE2_CR_AWS_35 | 1/5 | nat instance
# Expected FAIL for the target rule
resource "aws_instance" "nat_v35_1" {
  ami = "ami-00000000000000001"
  instance_type = "t3.micro"
  user_data = "#!/bin/sh\nsysctl -w net.ipv4.ip_forward=1\niptables -t nat -A POSTROUTING -o eth0 -j MASQUERADE"
  source_dest_check = false
  tags = { Name = "nat-instance" }
}

resource "aws_route" "subject_v35_1" {
  route_table_id = "rtb-00000000000000351"
  destination_cidr_block = "0.0.0.0/0"
  network_interface_id = aws_instance.nat_v35_1.primary_network_interface_id
}

# MOOLE2_CR_AWS_35 | 2/5 | nat instance single instance
# Expected FAIL for the target rule
resource "aws_instance" "nat_v35_2" {
  ami = "ami-00000000000000001"
  instance_type = "t3.micro"
  user_data = "#!/bin/sh\nsysctl -w net.ipv4.ip_forward=1\niptables -t nat -A POSTROUTING -o eth0 -j MASQUERADE"
  source_dest_check = false
  tags = { Name = "nat-instance" }
}

resource "aws_route" "subject_v35_2" {
  count = 1
  route_table_id = "rtb-00000000000000352"
  destination_cidr_block = "0.0.0.0/0"
  network_interface_id = aws_instance.nat_v35_2.primary_network_interface_id
}

# MOOLE2_CR_AWS_35 | 3/5 | nat instance keyed instance
# Expected FAIL for the target rule
resource "aws_instance" "nat_v35_3" {
  ami = "ami-00000000000000001"
  instance_type = "t3.micro"
  user_data = "#!/bin/sh\nsysctl -w net.ipv4.ip_forward=1\niptables -t nat -A POSTROUTING -o eth0 -j MASQUERADE"
  source_dest_check = false
  tags = { Name = "nat-instance" }
}

resource "aws_route" "subject_v35_3" {
  for_each = { primary = true }
  route_table_id = "rtb-00000000000000353"
  destination_cidr_block = "0.0.0.0/0"
  network_interface_id = aws_instance.nat_v35_3.primary_network_interface_id
}

# MOOLE2_CR_AWS_35 | 4/5 | nat instance conditional instance
# Expected FAIL for the target rule
resource "aws_instance" "nat_v35_4" {
  ami = "ami-00000000000000001"
  instance_type = "t3.micro"
  user_data = "#!/bin/sh\nsysctl -w net.ipv4.ip_forward=1\niptables -t nat -A POSTROUTING -o eth0 -j MASQUERADE"
  source_dest_check = false
  tags = { Name = "nat-instance" }
}

resource "aws_route" "subject_v35_4" {
  count = true ? 1 : 0
  route_table_id = "rtb-00000000000000354"
  destination_cidr_block = "0.0.0.0/0"
  network_interface_id = aws_instance.nat_v35_4.primary_network_interface_id
}

# MOOLE2_CR_AWS_35 | 5/5 | nat instance set instance
# Expected FAIL for the target rule
resource "aws_instance" "nat_v35_5" {
  ami = "ami-00000000000000001"
  instance_type = "t3.micro"
  user_data = "#!/bin/sh\nsysctl -w net.ipv4.ip_forward=1\niptables -t nat -A POSTROUTING -o eth0 -j MASQUERADE"
  source_dest_check = false
  tags = { Name = "nat-instance" }
}

resource "aws_route" "subject_v35_5" {
  for_each = toset(["primary"])
  route_table_id = "rtb-00000000000000355"
  destination_cidr_block = "0.0.0.0/0"
  network_interface_id = aws_instance.nat_v35_5.primary_network_interface_id
}

# MOOLE2_CR_AWS_63 | 1/5 | missing
# Expected FAIL for the target rule
resource "aws_networkfirewall_firewall" "subject_v63_1" {
  name = "example-v63-1"
  vpc_id = "vpc-00000000000000001"
  firewall_policy_arn = "arn:aws:network-firewall:us-east-1:111122223333:firewall-policy/example"
}

# MOOLE2_CR_AWS_63 | 2/5 | missing single instance
# Expected FAIL for the target rule
resource "aws_networkfirewall_firewall" "subject_v63_2" {
  count = 1
  name = "example-v63-2"
  vpc_id = "vpc-00000000000000001"
  firewall_policy_arn = "arn:aws:network-firewall:us-east-1:111122223333:firewall-policy/example"
}

# MOOLE2_CR_AWS_63 | 3/5 | missing keyed instance
# Expected FAIL for the target rule
resource "aws_networkfirewall_firewall" "subject_v63_3" {
  for_each = { primary = true }
  name = "example-v63-3"
  vpc_id = "vpc-00000000000000001"
  firewall_policy_arn = "arn:aws:network-firewall:us-east-1:111122223333:firewall-policy/example"
}

# MOOLE2_CR_AWS_63 | 4/5 | missing conditional instance
# Expected FAIL for the target rule
resource "aws_networkfirewall_firewall" "subject_v63_4" {
  count = true ? 1 : 0
  name = "example-v63-4"
  vpc_id = "vpc-00000000000000001"
  firewall_policy_arn = "arn:aws:network-firewall:us-east-1:111122223333:firewall-policy/example"
}

# MOOLE2_CR_AWS_63 | 5/5 | missing set instance
# Expected FAIL for the target rule
resource "aws_networkfirewall_firewall" "subject_v63_5" {
  for_each = toset(["primary"])
  name = "example-v63-5"
  vpc_id = "vpc-00000000000000001"
  firewall_policy_arn = "arn:aws:network-firewall:us-east-1:111122223333:firewall-policy/example"
}

# MOOLE_CR_AWS_130 | 1/5 | enabled
# Expected FAIL for the target rule
resource "aws_subnet" "subject_130_1" {
  vpc_id = aws_vpc.net_130_1.id
  cidr_block = "10.0.1.0/24"
  map_public_ip_on_launch = true
}

resource "aws_vpc" "net_130_1" {
  cidr_block = "10.0.0.0/16"
}

# MOOLE_CR_AWS_130 | 2/5 | local enabled
# Expected FAIL for the target rule
locals {
  example_130_2 = true
}

resource "aws_subnet" "subject_130_2" {
  vpc_id = aws_vpc.net_130_2.id
  cidr_block = "10.0.1.0/24"
  map_public_ip_on_launch = local.example_130_2
}

resource "aws_vpc" "net_130_2" {
  cidr_block = "10.0.0.0/16"
}

# MOOLE_CR_AWS_130 | 3/5 | enabled single instance
# Expected FAIL for the target rule
resource "aws_subnet" "subject_130_3" {
  count = 1
  vpc_id = aws_vpc.net_130_3.id
  cidr_block = "10.0.1.0/24"
  map_public_ip_on_launch = true
}

resource "aws_vpc" "net_130_3" {
  cidr_block = "10.0.0.0/16"
}

# MOOLE_CR_AWS_130 | 4/5 | local enabled keyed instance
# Expected FAIL for the target rule
locals {
  example_130_4 = true
}

resource "aws_subnet" "subject_130_4" {
  for_each = { primary = true }
  vpc_id = aws_vpc.net_130_4.id
  cidr_block = "10.0.1.0/24"
  map_public_ip_on_launch = local.example_130_4
}

resource "aws_vpc" "net_130_4" {
  cidr_block = "10.0.0.0/16"
}

# MOOLE_CR_AWS_130 | 5/5 | enabled conditional instance
# Expected FAIL for the target rule
resource "aws_subnet" "subject_130_5" {
  count = true ? 1 : 0
  vpc_id = aws_vpc.net_130_5.id
  cidr_block = "10.0.1.0/24"
  map_public_ip_on_launch = true
}

resource "aws_vpc" "net_130_5" {
  cidr_block = "10.0.0.0/16"
}

# MOOLE_CR_AWS_331 | 1/5 | noncompliant
# Expected FAIL for the target rule
resource "aws_ec2_transit_gateway" "subject_331_1" {
  auto_accept_shared_attachments = "enable"
}

# MOOLE_CR_AWS_331 | 2/5 | local noncompliant
# Expected FAIL for the target rule
locals {
  example_331_2 = "enable"
}

resource "aws_ec2_transit_gateway" "subject_331_2" {
  auto_accept_shared_attachments = local.example_331_2
}

# MOOLE_CR_AWS_331 | 3/5 | noncompliant single instance
# Expected FAIL for the target rule
resource "aws_ec2_transit_gateway" "subject_331_3" {
  count = 1
  auto_accept_shared_attachments = "enable"
}

# MOOLE_CR_AWS_331 | 4/5 | local noncompliant keyed instance
# Expected FAIL for the target rule
locals {
  example_331_4 = "enable"
}

resource "aws_ec2_transit_gateway" "subject_331_4" {
  for_each = { primary = true }
  auto_accept_shared_attachments = local.example_331_4
}

# MOOLE_CR_AWS_331 | 5/5 | noncompliant conditional instance
# Expected FAIL for the target rule
resource "aws_ec2_transit_gateway" "subject_331_5" {
  count = true ? 1 : 0
  auto_accept_shared_attachments = "enable"
}

# MOOLE_CR_AWS_123 | 1/5 | wildcard
# Expected FAIL for the target rule
resource "aws_vpc_endpoint_service" "subject_123_1" {
  acceptance_required = false
  network_load_balancer_arns = ["arn:aws:elasticloadbalancing:us-east-1:111122223333:loadbalancer/net/example/1234567890abcdef"]
  allowed_principals = ["*"]
}

# MOOLE_CR_AWS_123 | 2/5 | mixed
# Expected FAIL for the target rule
resource "aws_vpc_endpoint_service" "subject_123_2" {
  acceptance_required = false
  network_load_balancer_arns = ["arn:aws:elasticloadbalancing:us-east-1:111122223333:loadbalancer/net/example/1234567890abcdef"]
  allowed_principals = ["*", "arn:aws:iam::111122223333:role/example"]
}

# MOOLE_CR_AWS_123 | 3/5 | wildcard single instance
# Expected FAIL for the target rule
resource "aws_vpc_endpoint_service" "subject_123_3" {
  count = 1
  acceptance_required = false
  network_load_balancer_arns = ["arn:aws:elasticloadbalancing:us-east-1:111122223333:loadbalancer/net/example/1234567890abcdef"]
  allowed_principals = ["*"]
}

# MOOLE_CR_AWS_123 | 4/5 | mixed keyed instance
# Expected FAIL for the target rule
resource "aws_vpc_endpoint_service" "subject_123_4" {
  for_each = { primary = true }
  acceptance_required = false
  network_load_balancer_arns = ["arn:aws:elasticloadbalancing:us-east-1:111122223333:loadbalancer/net/example/1234567890abcdef"]
  allowed_principals = ["*", "arn:aws:iam::111122223333:role/example"]
}

# MOOLE_CR_AWS_123 | 5/5 | wildcard conditional instance
# Expected FAIL for the target rule
resource "aws_vpc_endpoint_service" "subject_123_5" {
  count = true ? 1 : 0
  acceptance_required = false
  network_load_balancer_arns = ["arn:aws:elasticloadbalancing:us-east-1:111122223333:loadbalancer/net/example/1234567890abcdef"]
  allowed_principals = ["*"]
}

# MOOLE2_CR_AWS_11 | 1/5 | missing
# Expected FAIL for the target rule
resource "aws_vpc" "subject_v11_1" {
  cidr_block = "10.0.0.0/16"
}

# MOOLE2_CR_AWS_11 | 2/5 | missing single instance
# Expected FAIL for the target rule
resource "aws_vpc" "subject_v11_2" {
  count = 1
  cidr_block = "10.0.0.0/16"
}

# MOOLE2_CR_AWS_11 | 3/5 | missing keyed instance
# Expected FAIL for the target rule
resource "aws_vpc" "subject_v11_3" {
  for_each = { primary = true }
  cidr_block = "10.0.0.0/16"
}

# MOOLE2_CR_AWS_11 | 4/5 | missing conditional instance
# Expected FAIL for the target rule
resource "aws_vpc" "subject_v11_4" {
  count = true ? 1 : 0
  cidr_block = "10.0.0.0/16"
}

# MOOLE2_CR_AWS_11 | 5/5 | missing set instance
# Expected FAIL for the target rule
resource "aws_vpc" "subject_v11_5" {
  for_each = toset(["primary"])
  cidr_block = "10.0.0.0/16"
}

# MOOLE2_CR_AWS_12 | 1/5 | unmanaged
# Expected FAIL for the target rule
resource "aws_vpc" "subject_v12_1" {
  cidr_block = "10.0.0.0/16"
}

# MOOLE2_CR_AWS_12 | 2/5 | ingress
# Expected FAIL for the target rule
resource "aws_vpc" "subject_v12_2" {
  cidr_block = "10.0.0.0/16"
}

resource "aws_default_security_group" "default_v12_2" {
  vpc_id = aws_vpc.subject_v12_2.id
  ingress {
    from_port = 443
    to_port = 443
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Test rule"
  }
}

# MOOLE2_CR_AWS_12 | 3/5 | egress
# Expected FAIL for the target rule
resource "aws_vpc" "subject_v12_3" {
  cidr_block = "10.0.0.0/16"
}

resource "aws_default_security_group" "default_v12_3" {
  vpc_id = aws_vpc.subject_v12_3.id
  egress {
    from_port = 80
    to_port = 80
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Test rule"
  }
}

# MOOLE2_CR_AWS_12 | 4/5 | both
# Expected FAIL for the target rule
resource "aws_vpc" "subject_v12_4" {
  cidr_block = "10.0.0.0/16"
}

resource "aws_default_security_group" "default_v12_4" {
  vpc_id = aws_vpc.subject_v12_4.id
  ingress {
    from_port = 443
    to_port = 443
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Test rule"
  }
  egress {
    from_port = 80
    to_port = 80
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Test rule"
  }
}

# MOOLE2_CR_AWS_12 | 5/5 | unmanaged single instance
# Expected FAIL for the target rule
resource "aws_vpc" "subject_v12_5" {
  count = 1
  cidr_block = "10.0.0.0/16"
}

# MOOLE2_CR_AWS_44 | 1/5 | world
# Expected FAIL for the target rule
resource "aws_route" "subject_v44_1" {
  route_table_id = "rtb-00000000000000441"
  vpc_peering_connection_id = "pcx-00000000000000001"
  destination_cidr_block = "0.0.0.0/0"
}

# MOOLE2_CR_AWS_44 | 2/5 | ipv6
# Expected FAIL for the target rule
resource "aws_route" "subject_v44_2" {
  route_table_id = "rtb-00000000000000442"
  vpc_peering_connection_id = "pcx-00000000000000001"
  destination_ipv6_cidr_block = "::/0"
}

# MOOLE2_CR_AWS_44 | 3/5 | world single instance
# Expected FAIL for the target rule
resource "aws_route" "subject_v44_3" {
  count = 1
  route_table_id = "rtb-00000000000000443"
  vpc_peering_connection_id = "pcx-00000000000000001"
  destination_cidr_block = "0.0.0.0/0"
}

# MOOLE2_CR_AWS_44 | 4/5 | ipv6 keyed instance
# Expected FAIL for the target rule
resource "aws_route" "subject_v44_4" {
  for_each = { primary = true }
  route_table_id = "rtb-00000000000000444"
  vpc_peering_connection_id = "pcx-00000000000000001"
  destination_ipv6_cidr_block = "::/0"
}

# MOOLE2_CR_AWS_44 | 5/5 | world conditional instance
# Expected FAIL for the target rule
resource "aws_route" "subject_v44_5" {
  count = true ? 1 : 0
  route_table_id = "rtb-00000000000000445"
  vpc_peering_connection_id = "pcx-00000000000000001"
  destination_cidr_block = "0.0.0.0/0"
}
