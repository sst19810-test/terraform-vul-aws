# Static tests for Moole Terraform AWS rules. Do not apply.

# MOOLE_CR_AWS_233 | 1/5 | disabled
# Expected FAIL for the target rule
resource "aws_acm_certificate" "subject_233_1" {
  domain_name = "example.org"
  validation_method = "DNS"
  lifecycle {
    create_before_destroy = false
  }
}

# MOOLE_CR_AWS_233 | 2/5 | omitted
# Expected FAIL for the target rule
resource "aws_acm_certificate" "subject_233_2" {
  domain_name = "example.org"
  validation_method = "DNS"
}

# MOOLE_CR_AWS_233 | 3/5 | other lifecycle
# Expected FAIL for the target rule
resource "aws_acm_certificate" "subject_233_3" {
  domain_name = "example.org"
  validation_method = "DNS"
  lifecycle {
    prevent_destroy = true
  }
}

# MOOLE_CR_AWS_233 | 4/5 | disabled single instance
# Expected FAIL for the target rule
resource "aws_acm_certificate" "subject_233_4" {
  count = 1
  domain_name = "example.org"
  validation_method = "DNS"
  lifecycle {
    create_before_destroy = false
  }
}

# MOOLE_CR_AWS_233 | 5/5 | omitted keyed instance
# Expected FAIL for the target rule
resource "aws_acm_certificate" "subject_233_5" {
  for_each = { primary = true }
  domain_name = "example.org"
  validation_method = "DNS"
}

# MOOLE_CR_AWS_131 | 1/5 | monitor
# Expected FAIL for the target rule
resource "aws_lb" "subject_131_1" {
  load_balancer_type = "application"
  internal = false
  desync_mitigation_mode = "monitor"
  drop_invalid_header_fields = false
}

# MOOLE_CR_AWS_131 | 2/5 | monitor single instance
# Expected FAIL for the target rule
resource "aws_lb" "subject_131_2" {
  count = 1
  load_balancer_type = "application"
  internal = false
  desync_mitigation_mode = "monitor"
  drop_invalid_header_fields = false
}

# MOOLE_CR_AWS_131 | 3/5 | monitor keyed instance
# Expected FAIL for the target rule
resource "aws_lb" "subject_131_3" {
  for_each = { primary = true }
  load_balancer_type = "application"
  internal = false
  desync_mitigation_mode = "monitor"
  drop_invalid_header_fields = false
}

# MOOLE_CR_AWS_131 | 4/5 | monitor conditional instance
# Expected FAIL for the target rule
resource "aws_lb" "subject_131_4" {
  count = true ? 1 : 0
  load_balancer_type = "application"
  internal = false
  desync_mitigation_mode = "monitor"
  drop_invalid_header_fields = false
}

# MOOLE_CR_AWS_131 | 5/5 | monitor set instance
# Expected FAIL for the target rule
resource "aws_lb" "subject_131_5" {
  for_each = toset(["primary"])
  load_balancer_type = "application"
  internal = false
  desync_mitigation_mode = "monitor"
  drop_invalid_header_fields = false
}

# MOOLE_CR_AWS_2 | 1/5 | http forward
# Expected FAIL for the target rule
resource "aws_lb" "app_2_1" {
  load_balancer_type = "application"
  internal = false
}

resource "aws_lb_listener" "subject_2_1" {
  load_balancer_arn = aws_lb.app_2_1.arn
  protocol = "HTTP"
  port = 80
  default_action {
    type = "forward"
    target_group_arn = "arn:aws:elasticloadbalancing:us-east-1:111122223333:targetgroup/sample/1234567890abcdef"
  }
}

# MOOLE_CR_AWS_2 | 2/5 | http redirect
# Expected FAIL for the target rule
resource "aws_lb" "app_2_2" {
  load_balancer_type = "application"
  internal = false
}

resource "aws_lb_listener" "subject_2_2" {
  load_balancer_arn = aws_lb.app_2_2.arn
  protocol = "HTTP"
  port = 80
  default_action {
    type = "redirect"
    redirect {
      protocol = "HTTP"
      port = "80"
      status_code = "HTTP_301"
      path = "/new"
    }
  }
}

# MOOLE_CR_AWS_2 | 3/5 | http forward single instance
# Expected FAIL for the target rule
resource "aws_lb" "app_2_3" {
  load_balancer_type = "application"
  internal = false
}

resource "aws_lb_listener" "subject_2_3" {
  count = 1
  load_balancer_arn = aws_lb.app_2_3.arn
  protocol = "HTTP"
  port = 80
  default_action {
    type = "forward"
    target_group_arn = "arn:aws:elasticloadbalancing:us-east-1:111122223333:targetgroup/sample/1234567890abcdef"
  }
}

# MOOLE_CR_AWS_2 | 4/5 | http redirect keyed instance
# Expected FAIL for the target rule
resource "aws_lb" "app_2_4" {
  load_balancer_type = "application"
  internal = false
}

resource "aws_lb_listener" "subject_2_4" {
  for_each = { primary = true }
  load_balancer_arn = aws_lb.app_2_4.arn
  protocol = "HTTP"
  port = 80
  default_action {
    type = "redirect"
    redirect {
      protocol = "HTTP"
      port = "80"
      status_code = "HTTP_301"
      path = "/new"
    }
  }
}

# MOOLE_CR_AWS_2 | 5/5 | http forward conditional instance
# Expected FAIL for the target rule
resource "aws_lb" "app_2_5" {
  load_balancer_type = "application"
  internal = false
}

resource "aws_lb_listener" "subject_2_5" {
  count = true ? 1 : 0
  load_balancer_arn = aws_lb.app_2_5.arn
  protocol = "HTTP"
  port = 80
  default_action {
    type = "forward"
    target_group_arn = "arn:aws:elasticloadbalancing:us-east-1:111122223333:targetgroup/sample/1234567890abcdef"
  }
}

# MOOLE_CR_AWS_103 | 1/5 | legacy
# Expected FAIL for the target rule
resource "aws_lb" "app_103_1" {
  load_balancer_type = "application"
  internal = false
}

resource "aws_lb_listener" "subject_103_1" {
  load_balancer_arn = aws_lb.app_103_1.arn
  protocol = "HTTPS"
  port = 443
  ssl_policy = "ELBSecurityPolicy-2016-08"
  certificate_arn = "arn:aws:acm:us-east-1:111122223333:certificate/test"
  default_action {
    type = "forward"
    target_group_arn = "arn:aws:elasticloadbalancing:us-east-1:111122223333:targetgroup/sample/1234567890abcdef"
  }
}

# MOOLE_CR_AWS_103 | 2/5 | missing
# Expected FAIL for the target rule
resource "aws_lb" "app_103_2" {
  load_balancer_type = "application"
  internal = false
}

resource "aws_lb_listener" "subject_103_2" {
  load_balancer_arn = aws_lb.app_103_2.arn
  protocol = "HTTPS"
  port = 443
  certificate_arn = "arn:aws:acm:us-east-1:111122223333:certificate/test"
  default_action {
    type = "forward"
    target_group_arn = "arn:aws:elasticloadbalancing:us-east-1:111122223333:targetgroup/sample/1234567890abcdef"
  }
}

# MOOLE_CR_AWS_103 | 3/5 | tls10
# Expected FAIL for the target rule
resource "aws_lb" "app_103_3" {
  load_balancer_type = "application"
  internal = false
}

resource "aws_lb_listener" "subject_103_3" {
  load_balancer_arn = aws_lb.app_103_3.arn
  protocol = "HTTPS"
  port = 443
  ssl_policy = "ELBSecurityPolicy-TLS13-1-0-2021-06"
  certificate_arn = "arn:aws:acm:us-east-1:111122223333:certificate/test"
  default_action {
    type = "forward"
    target_group_arn = "arn:aws:elasticloadbalancing:us-east-1:111122223333:targetgroup/sample/1234567890abcdef"
  }
}

# MOOLE_CR_AWS_103 | 4/5 | legacy single instance
# Expected FAIL for the target rule
resource "aws_lb" "app_103_4" {
  load_balancer_type = "application"
  internal = false
}

resource "aws_lb_listener" "subject_103_4" {
  count = 1
  load_balancer_arn = aws_lb.app_103_4.arn
  protocol = "HTTPS"
  port = 443
  ssl_policy = "ELBSecurityPolicy-2016-08"
  certificate_arn = "arn:aws:acm:us-east-1:111122223333:certificate/test"
  default_action {
    type = "forward"
    target_group_arn = "arn:aws:elasticloadbalancing:us-east-1:111122223333:targetgroup/sample/1234567890abcdef"
  }
}

# MOOLE_CR_AWS_103 | 5/5 | missing keyed instance
# Expected FAIL for the target rule
resource "aws_lb" "app_103_5" {
  load_balancer_type = "application"
  internal = false
}

resource "aws_lb_listener" "subject_103_5" {
  for_each = { primary = true }
  load_balancer_arn = aws_lb.app_103_5.arn
  protocol = "HTTPS"
  port = 443
  certificate_arn = "arn:aws:acm:us-east-1:111122223333:certificate/test"
  default_action {
    type = "forward"
    target_group_arn = "arn:aws:elasticloadbalancing:us-east-1:111122223333:targetgroup/sample/1234567890abcdef"
  }
}

# MOOLE2_CR_AWS_28 | 1/5 | unprotected
# Expected FAIL for the target rule
resource "aws_lb" "subject_v28_1" {
  load_balancer_type = "application"
  internal = false
}

# MOOLE2_CR_AWS_28 | 2/5 | unprotected single instance
# Expected FAIL for the target rule
resource "aws_lb" "subject_v28_2" {
  count = 1
  load_balancer_type = "application"
  internal = false
}

# MOOLE2_CR_AWS_28 | 3/5 | unprotected keyed instance
# Expected FAIL for the target rule
resource "aws_lb" "subject_v28_3" {
  for_each = { primary = true }
  load_balancer_type = "application"
  internal = false
}

# MOOLE2_CR_AWS_28 | 4/5 | unprotected conditional instance
# Expected FAIL for the target rule
resource "aws_lb" "subject_v28_4" {
  count = true ? 1 : 0
  load_balancer_type = "application"
  internal = false
}

# MOOLE2_CR_AWS_28 | 5/5 | unprotected set instance
# Expected FAIL for the target rule
resource "aws_lb" "subject_v28_5" {
  for_each = toset(["primary"])
  load_balancer_type = "application"
  internal = false
}

# MOOLE_CR_AWS_92 | 1/5 | missing
# Expected FAIL for the target rule
resource "aws_elb" "subject_92_1" {
  availability_zones = ["us-east-1a", "us-east-1b"]
}

# MOOLE_CR_AWS_92 | 2/5 | disabled
# Expected FAIL for the target rule
resource "aws_elb" "subject_92_2" {
  availability_zones = ["us-east-1a", "us-east-1b"]
  access_logs {
    enabled = false
    bucket = "example-fixture-bucket"
  }
}

# MOOLE_CR_AWS_92 | 3/5 | missing single instance
# Expected FAIL for the target rule
resource "aws_elb" "subject_92_3" {
  count = 1
  availability_zones = ["us-east-1a", "us-east-1b"]
}

# MOOLE_CR_AWS_92 | 4/5 | disabled keyed instance
# Expected FAIL for the target rule
resource "aws_elb" "subject_92_4" {
  for_each = { primary = true }
  availability_zones = ["us-east-1a", "us-east-1b"]
  access_logs {
    enabled = false
    bucket = "example-fixture-bucket"
  }
}

# MOOLE_CR_AWS_92 | 5/5 | missing conditional instance
# Expected FAIL for the target rule
resource "aws_elb" "subject_92_5" {
  count = true ? 1 : 0
  availability_zones = ["us-east-1a", "us-east-1b"]
}

# MOOLE_CR_AWS_138 | 1/5 | disabled
# Expected FAIL for the target rule
resource "aws_elb" "subject_138_1" {
  availability_zones = ["us-east-1a", "us-east-1b"]
  cross_zone_load_balancing = false
}

# MOOLE_CR_AWS_138 | 2/5 | local disabled
# Expected FAIL for the target rule
locals {
  example_138_2 = false
}

resource "aws_elb" "subject_138_2" {
  availability_zones = ["us-east-1a", "us-east-1b"]
  cross_zone_load_balancing = local.example_138_2
}

# MOOLE_CR_AWS_138 | 3/5 | disabled single instance
# Expected FAIL for the target rule
resource "aws_elb" "subject_138_3" {
  count = 1
  availability_zones = ["us-east-1a", "us-east-1b"]
  cross_zone_load_balancing = false
}

# MOOLE_CR_AWS_138 | 4/5 | local disabled keyed instance
# Expected FAIL for the target rule
locals {
  example_138_4 = false
}

resource "aws_elb" "subject_138_4" {
  for_each = { primary = true }
  availability_zones = ["us-east-1a", "us-east-1b"]
  cross_zone_load_balancing = local.example_138_4
}

# MOOLE_CR_AWS_138 | 5/5 | disabled conditional instance
# Expected FAIL for the target rule
resource "aws_elb" "subject_138_5" {
  count = true ? 1 : 0
  availability_zones = ["us-east-1a", "us-east-1b"]
  cross_zone_load_balancing = false
}

# MOOLE_CR_AWS_376 | 1/5 | http
# Expected FAIL for the target rule
resource "aws_elb" "subject_376_1" {
  availability_zones = ["us-east-1a", "us-east-1b"]
  listener {
    instance_port = 80
    instance_protocol = "http"
    lb_port = 80
    lb_protocol = "http"
  }
}

# MOOLE_CR_AWS_376 | 2/5 | tcp
# Expected FAIL for the target rule
resource "aws_elb" "subject_376_2" {
  availability_zones = ["us-east-1a", "us-east-1b"]
  listener {
    instance_port = 80
    instance_protocol = "http"
    lb_port = 80
    lb_protocol = "tcp"
  }
}

# MOOLE_CR_AWS_376 | 3/5 | mixed
# Expected FAIL for the target rule
resource "aws_elb" "subject_376_3" {
  availability_zones = ["us-east-1a", "us-east-1b"]
  listener {
    instance_port = 80
    instance_protocol = "http"
    lb_port = 80
    lb_protocol = "http"
  }
  listener {
    instance_port = 80
    instance_protocol = "http"
    lb_port = 443
    lb_protocol = "https"
    ssl_certificate_id = "arn:aws:acm:us-east-1:111122223333:certificate/test"
  }
}

# MOOLE_CR_AWS_376 | 4/5 | http single instance
# Expected FAIL for the target rule
resource "aws_elb" "subject_376_4" {
  count = 1
  availability_zones = ["us-east-1a", "us-east-1b"]
  listener {
    instance_port = 80
    instance_protocol = "http"
    lb_port = 80
    lb_protocol = "http"
  }
}

# MOOLE_CR_AWS_376 | 5/5 | tcp keyed instance
# Expected FAIL for the target rule
resource "aws_elb" "subject_376_5" {
  for_each = { primary = true }
  availability_zones = ["us-east-1a", "us-east-1b"]
  listener {
    instance_port = 80
    instance_protocol = "http"
    lb_port = 80
    lb_protocol = "tcp"
  }
}

# MOOLE_CR_AWS_213 | 1/5 | old
# Expected FAIL for the target rule
resource "aws_load_balancer_policy" "subject_213_1" {
  policy_name = "example-213-1"
  policy_type_name = "SSLNegotiationPolicyType"
  load_balancer_name = "example-213-1"
  policy_attribute {
    name = "Reference-Security-Policy"
    value = "ELBSecurityPolicy-2016-08"
  }
}

# MOOLE_CR_AWS_213 | 2/5 | newer legacy
# Expected FAIL for the target rule
resource "aws_load_balancer_policy" "subject_213_2" {
  policy_name = "example-213-2"
  policy_type_name = "SSLNegotiationPolicyType"
  load_balancer_name = "example-213-2"
  policy_attribute {
    name = "Reference-Security-Policy"
    value = "ELBSecurityPolicy-2015-05"
  }
}

# MOOLE_CR_AWS_213 | 3/5 | custom legacy
# Expected FAIL for the target rule
resource "aws_load_balancer_policy" "subject_213_3" {
  policy_name = "example-213-3"
  policy_type_name = "SSLNegotiationPolicyType"
  load_balancer_name = "example-213-3"
  policy_attribute {
    name = "Protocol-TLSv1.2"
    value = "true"
  }
  policy_attribute {
    name = "Protocol-TLSv1"
    value = "true"
  }
}

# MOOLE_CR_AWS_213 | 4/5 | old single instance
# Expected FAIL for the target rule
resource "aws_load_balancer_policy" "subject_213_4" {
  count = 1
  policy_name = "example-213-4"
  policy_type_name = "SSLNegotiationPolicyType"
  load_balancer_name = "example-213-4"
  policy_attribute {
    name = "Reference-Security-Policy"
    value = "ELBSecurityPolicy-2016-08"
  }
}

# MOOLE_CR_AWS_213 | 5/5 | newer legacy keyed instance
# Expected FAIL for the target rule
resource "aws_load_balancer_policy" "subject_213_5" {
  for_each = { primary = true }
  policy_name = "example-213-5"
  policy_type_name = "SSLNegotiationPolicyType"
  load_balancer_name = "example-213-5"
  policy_attribute {
    name = "Reference-Security-Policy"
    value = "ELBSecurityPolicy-2015-05"
  }
}

# MOOLE_CR_AWS_91 | 1/5 | missing
# Expected FAIL for the target rule
resource "aws_lb" "subject_91_1" {
  load_balancer_type = "application"
  internal = false
}

# MOOLE_CR_AWS_91 | 2/5 | disabled
# Expected FAIL for the target rule
resource "aws_lb" "subject_91_2" {
  load_balancer_type = "application"
  internal = false
  access_logs {
    enabled = false
    bucket = "example-fixture-bucket"
  }
}

# MOOLE_CR_AWS_91 | 3/5 | missing single instance
# Expected FAIL for the target rule
resource "aws_lb" "subject_91_3" {
  count = 1
  load_balancer_type = "application"
  internal = false
}

# MOOLE_CR_AWS_91 | 4/5 | disabled keyed instance
# Expected FAIL for the target rule
resource "aws_lb" "subject_91_4" {
  for_each = { primary = true }
  load_balancer_type = "application"
  internal = false
  access_logs {
    enabled = false
    bucket = "example-fixture-bucket"
  }
}

# MOOLE_CR_AWS_91 | 5/5 | missing conditional instance
# Expected FAIL for the target rule
resource "aws_lb" "subject_91_5" {
  count = true ? 1 : 0
  load_balancer_type = "application"
  internal = false
}
