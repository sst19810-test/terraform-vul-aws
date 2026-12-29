# Static tests for Moole Terraform AWS rules. Do not apply.

# MOOLE_CR_AWS_86 | 1/5 | absent
# Expected FAIL for the target rule
resource "aws_cloudfront_distribution" "subject_86_1" {
  enabled = true
  default_cache_behavior {
    target_origin_id = "main"
    viewer_protocol_policy = "https-only"
    allowed_methods = ["GET", "HEAD"]
    cached_methods = ["GET", "HEAD"]
  }
  origin {
    domain_name = "example.org"
    origin_id = "main"
    custom_origin_config {
      http_port = 80
      https_port = 443
      origin_protocol_policy = "https-only"
      origin_ssl_protocols = ["TLSv1.2"]
    }
  }
  viewer_certificate {
    cloudfront_default_certificate = true
  }
  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }
}

# MOOLE_CR_AWS_86 | 2/5 | empty
# Expected FAIL for the target rule
resource "aws_cloudfront_distribution" "subject_86_2" {
  enabled = true
  default_cache_behavior {
    target_origin_id = "main"
    viewer_protocol_policy = "https-only"
    allowed_methods = ["GET", "HEAD"]
    cached_methods = ["GET", "HEAD"]
  }
  origin {
    domain_name = "example.org"
    origin_id = "main"
    custom_origin_config {
      http_port = 80
      https_port = 443
      origin_protocol_policy = "https-only"
      origin_ssl_protocols = ["TLSv1.2"]
    }
  }
  viewer_certificate {
    cloudfront_default_certificate = true
  }
  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }
  logging_config {
    bucket = ""
  }
}

# MOOLE_CR_AWS_86 | 3/5 | absent single instance
# Expected FAIL for the target rule
resource "aws_cloudfront_distribution" "subject_86_3" {
  count = 1
  enabled = true
  default_cache_behavior {
    target_origin_id = "main"
    viewer_protocol_policy = "https-only"
    allowed_methods = ["GET", "HEAD"]
    cached_methods = ["GET", "HEAD"]
  }
  origin {
    domain_name = "example.org"
    origin_id = "main"
    custom_origin_config {
      http_port = 80
      https_port = 443
      origin_protocol_policy = "https-only"
      origin_ssl_protocols = ["TLSv1.2"]
    }
  }
  viewer_certificate {
    cloudfront_default_certificate = true
  }
  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }
}

# MOOLE_CR_AWS_86 | 4/5 | empty keyed instance
# Expected FAIL for the target rule
resource "aws_cloudfront_distribution" "subject_86_4" {
  for_each = { primary = true }
  enabled = true
  default_cache_behavior {
    target_origin_id = "main"
    viewer_protocol_policy = "https-only"
    allowed_methods = ["GET", "HEAD"]
    cached_methods = ["GET", "HEAD"]
  }
  origin {
    domain_name = "example.org"
    origin_id = "main"
    custom_origin_config {
      http_port = 80
      https_port = 443
      origin_protocol_policy = "https-only"
      origin_ssl_protocols = ["TLSv1.2"]
    }
  }
  viewer_certificate {
    cloudfront_default_certificate = true
  }
  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }
  logging_config {
    bucket = ""
  }
}

# MOOLE_CR_AWS_86 | 5/5 | absent conditional instance
# Expected FAIL for the target rule
resource "aws_cloudfront_distribution" "subject_86_5" {
  count = true ? 1 : 0
  enabled = true
  default_cache_behavior {
    target_origin_id = "main"
    viewer_protocol_policy = "https-only"
    allowed_methods = ["GET", "HEAD"]
    cached_methods = ["GET", "HEAD"]
  }
  origin {
    domain_name = "example.org"
    origin_id = "main"
    custom_origin_config {
      http_port = 80
      https_port = 443
      origin_protocol_policy = "https-only"
      origin_ssl_protocols = ["TLSv1.2"]
    }
  }
  viewer_certificate {
    cloudfront_default_certificate = true
  }
  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }
}

# MOOLE2_CR_AWS_72 | 1/5 | http
# Expected FAIL for the target rule
resource "aws_cloudfront_distribution" "subject_v72_1" {
  enabled = true
  default_cache_behavior {
    target_origin_id = "main"
    viewer_protocol_policy = "https-only"
    allowed_methods = ["GET", "HEAD"]
    cached_methods = ["GET", "HEAD"]
  }
  origin {
    domain_name = "example.org"
    origin_id = "main"
    custom_origin_config {
      http_port = 80
      https_port = 443
      origin_protocol_policy = "http-only"
      origin_ssl_protocols = ["TLSv1.2"]
    }
  }
  viewer_certificate {
    cloudfront_default_certificate = true
  }
  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }
}

# MOOLE2_CR_AWS_72 | 2/5 | match insecure
# Expected FAIL for the target rule
resource "aws_cloudfront_distribution" "subject_v72_2" {
  enabled = true
  default_cache_behavior {
    target_origin_id = "main"
    viewer_protocol_policy = "allow-all"
    allowed_methods = ["GET", "HEAD"]
    cached_methods = ["GET", "HEAD"]
  }
  origin {
    domain_name = "example.org"
    origin_id = "main"
    custom_origin_config {
      http_port = 80
      https_port = 443
      origin_protocol_policy = "match-viewer"
      origin_ssl_protocols = ["TLSv1.2"]
    }
  }
  viewer_certificate {
    cloudfront_default_certificate = true
  }
  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }
}

# MOOLE2_CR_AWS_72 | 3/5 | http single instance
# Expected FAIL for the target rule
resource "aws_cloudfront_distribution" "subject_v72_3" {
  count = 1
  enabled = true
  default_cache_behavior {
    target_origin_id = "main"
    viewer_protocol_policy = "https-only"
    allowed_methods = ["GET", "HEAD"]
    cached_methods = ["GET", "HEAD"]
  }
  origin {
    domain_name = "example.org"
    origin_id = "main"
    custom_origin_config {
      http_port = 80
      https_port = 443
      origin_protocol_policy = "http-only"
      origin_ssl_protocols = ["TLSv1.2"]
    }
  }
  viewer_certificate {
    cloudfront_default_certificate = true
  }
  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }
}

# MOOLE2_CR_AWS_72 | 4/5 | match insecure keyed instance
# Expected FAIL for the target rule
resource "aws_cloudfront_distribution" "subject_v72_4" {
  for_each = { primary = true }
  enabled = true
  default_cache_behavior {
    target_origin_id = "main"
    viewer_protocol_policy = "allow-all"
    allowed_methods = ["GET", "HEAD"]
    cached_methods = ["GET", "HEAD"]
  }
  origin {
    domain_name = "example.org"
    origin_id = "main"
    custom_origin_config {
      http_port = 80
      https_port = 443
      origin_protocol_policy = "match-viewer"
      origin_ssl_protocols = ["TLSv1.2"]
    }
  }
  viewer_certificate {
    cloudfront_default_certificate = true
  }
  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }
}

# MOOLE2_CR_AWS_72 | 5/5 | http conditional instance
# Expected FAIL for the target rule
resource "aws_cloudfront_distribution" "subject_v72_5" {
  count = true ? 1 : 0
  enabled = true
  default_cache_behavior {
    target_origin_id = "main"
    viewer_protocol_policy = "https-only"
    allowed_methods = ["GET", "HEAD"]
    cached_methods = ["GET", "HEAD"]
  }
  origin {
    domain_name = "example.org"
    origin_id = "main"
    custom_origin_config {
      http_port = 80
      https_port = 443
      origin_protocol_policy = "http-only"
      origin_ssl_protocols = ["TLSv1.2"]
    }
  }
  viewer_certificate {
    cloudfront_default_certificate = true
  }
  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }
}

# MOOLE2_CR_AWS_54 | 1/5 | tls10
# Expected FAIL for the target rule
resource "aws_cloudfront_distribution" "subject_v54_1" {
  enabled = true
  default_cache_behavior {
    target_origin_id = "main"
    viewer_protocol_policy = "https-only"
    allowed_methods = ["GET", "HEAD"]
    cached_methods = ["GET", "HEAD"]
  }
  origin {
    domain_name = "example.org"
    origin_id = "main"
    custom_origin_config {
      http_port = 80
      https_port = 443
      origin_protocol_policy = "https-only"
      origin_ssl_protocols = ["TLSv1"]
    }
  }
  viewer_certificate {
    cloudfront_default_certificate = true
  }
  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }
}

# MOOLE2_CR_AWS_54 | 2/5 | tls11
# Expected FAIL for the target rule
resource "aws_cloudfront_distribution" "subject_v54_2" {
  enabled = true
  default_cache_behavior {
    target_origin_id = "main"
    viewer_protocol_policy = "https-only"
    allowed_methods = ["GET", "HEAD"]
    cached_methods = ["GET", "HEAD"]
  }
  origin {
    domain_name = "example.org"
    origin_id = "main"
    custom_origin_config {
      http_port = 80
      https_port = 443
      origin_protocol_policy = "https-only"
      origin_ssl_protocols = ["TLSv1.1"]
    }
  }
  viewer_certificate {
    cloudfront_default_certificate = true
  }
  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }
}

# MOOLE2_CR_AWS_54 | 3/5 | ssl3
# Expected FAIL for the target rule
resource "aws_cloudfront_distribution" "subject_v54_3" {
  enabled = true
  default_cache_behavior {
    target_origin_id = "main"
    viewer_protocol_policy = "https-only"
    allowed_methods = ["GET", "HEAD"]
    cached_methods = ["GET", "HEAD"]
  }
  origin {
    domain_name = "example.org"
    origin_id = "main"
    custom_origin_config {
      http_port = 80
      https_port = 443
      origin_protocol_policy = "https-only"
      origin_ssl_protocols = ["SSLv3"]
    }
  }
  viewer_certificate {
    cloudfront_default_certificate = true
  }
  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }
}

# MOOLE2_CR_AWS_54 | 4/5 | mixed
# Expected FAIL for the target rule
resource "aws_cloudfront_distribution" "subject_v54_4" {
  enabled = true
  default_cache_behavior {
    target_origin_id = "main"
    viewer_protocol_policy = "https-only"
    allowed_methods = ["GET", "HEAD"]
    cached_methods = ["GET", "HEAD"]
  }
  origin {
    domain_name = "example.org"
    origin_id = "main"
    custom_origin_config {
      http_port = 80
      https_port = 443
      origin_protocol_policy = "https-only"
      origin_ssl_protocols = ["TLSv1.1", "TLSv1.2"]
    }
  }
  viewer_certificate {
    cloudfront_default_certificate = true
  }
  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }
}

# MOOLE2_CR_AWS_54 | 5/5 | tls10 single instance
# Expected FAIL for the target rule
resource "aws_cloudfront_distribution" "subject_v54_5" {
  count = 1
  enabled = true
  default_cache_behavior {
    target_origin_id = "main"
    viewer_protocol_policy = "https-only"
    allowed_methods = ["GET", "HEAD"]
    cached_methods = ["GET", "HEAD"]
  }
  origin {
    domain_name = "example.org"
    origin_id = "main"
    custom_origin_config {
      http_port = 80
      https_port = 443
      origin_protocol_policy = "https-only"
      origin_ssl_protocols = ["TLSv1"]
    }
  }
  viewer_certificate {
    cloudfront_default_certificate = true
  }
  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }
}

# MOOLE2_CR_AWS_46 | 1/5 | missing
# Expected FAIL for the target rule
resource "aws_cloudfront_distribution" "subject_v46_1" {
  enabled = true
  default_cache_behavior {
    target_origin_id = "main"
    viewer_protocol_policy = "https-only"
    allowed_methods = ["GET", "HEAD"]
    cached_methods = ["GET", "HEAD"]
  }
  origin {
    origin_id = "main"
    domain_name = "example-fixture-bucket.s3.amazonaws.com"
  }
  viewer_certificate {
    cloudfront_default_certificate = true
  }
  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }
}

# MOOLE2_CR_AWS_46 | 2/5 | missing single instance
# Expected FAIL for the target rule
resource "aws_cloudfront_distribution" "subject_v46_2" {
  count = 1
  enabled = true
  default_cache_behavior {
    target_origin_id = "main"
    viewer_protocol_policy = "https-only"
    allowed_methods = ["GET", "HEAD"]
    cached_methods = ["GET", "HEAD"]
  }
  origin {
    origin_id = "main"
    domain_name = "example-fixture-bucket.s3.amazonaws.com"
  }
  viewer_certificate {
    cloudfront_default_certificate = true
  }
  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }
}

# MOOLE2_CR_AWS_46 | 3/5 | missing keyed instance
# Expected FAIL for the target rule
resource "aws_cloudfront_distribution" "subject_v46_3" {
  for_each = { primary = true }
  enabled = true
  default_cache_behavior {
    target_origin_id = "main"
    viewer_protocol_policy = "https-only"
    allowed_methods = ["GET", "HEAD"]
    cached_methods = ["GET", "HEAD"]
  }
  origin {
    origin_id = "main"
    domain_name = "example-fixture-bucket.s3.amazonaws.com"
  }
  viewer_certificate {
    cloudfront_default_certificate = true
  }
  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }
}

# MOOLE2_CR_AWS_46 | 4/5 | missing conditional instance
# Expected FAIL for the target rule
resource "aws_cloudfront_distribution" "subject_v46_4" {
  count = true ? 1 : 0
  enabled = true
  default_cache_behavior {
    target_origin_id = "main"
    viewer_protocol_policy = "https-only"
    allowed_methods = ["GET", "HEAD"]
    cached_methods = ["GET", "HEAD"]
  }
  origin {
    origin_id = "main"
    domain_name = "example-fixture-bucket.s3.amazonaws.com"
  }
  viewer_certificate {
    cloudfront_default_certificate = true
  }
  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }
}

# MOOLE2_CR_AWS_46 | 5/5 | missing set instance
# Expected FAIL for the target rule
resource "aws_cloudfront_distribution" "subject_v46_5" {
  for_each = toset(["primary"])
  enabled = true
  default_cache_behavior {
    target_origin_id = "main"
    viewer_protocol_policy = "https-only"
    allowed_methods = ["GET", "HEAD"]
    cached_methods = ["GET", "HEAD"]
  }
  origin {
    origin_id = "main"
    domain_name = "example-fixture-bucket.s3.amazonaws.com"
  }
  viewer_certificate {
    cloudfront_default_certificate = true
  }
  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }
}

# MOOLE_CR_AWS_174 | 1/5 | default
# Expected FAIL for the target rule
resource "aws_cloudfront_distribution" "subject_174_1" {
  enabled = true
  default_cache_behavior {
    target_origin_id = "main"
    viewer_protocol_policy = "https-only"
    allowed_methods = ["GET", "HEAD"]
    cached_methods = ["GET", "HEAD"]
  }
  origin {
    domain_name = "example.org"
    origin_id = "main"
    custom_origin_config {
      http_port = 80
      https_port = 443
      origin_protocol_policy = "https-only"
      origin_ssl_protocols = ["TLSv1.2"]
    }
  }
  viewer_certificate {
    cloudfront_default_certificate = true
  }
  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }
}

# MOOLE_CR_AWS_174 | 2/5 | legacy
# Expected FAIL for the target rule
resource "aws_cloudfront_distribution" "subject_174_2" {
  enabled = true
  default_cache_behavior {
    target_origin_id = "main"
    viewer_protocol_policy = "https-only"
    allowed_methods = ["GET", "HEAD"]
    cached_methods = ["GET", "HEAD"]
  }
  origin {
    domain_name = "example.org"
    origin_id = "main"
    custom_origin_config {
      http_port = 80
      https_port = 443
      origin_protocol_policy = "https-only"
      origin_ssl_protocols = ["TLSv1.2"]
    }
  }
  viewer_certificate {
    acm_certificate_arn = "arn:aws:acm:us-east-1:111122223333:certificate/example"
    ssl_support_method = "sni-only"
    minimum_protocol_version = "TLSv1.1_2016"
  }
  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }
}

# MOOLE_CR_AWS_174 | 3/5 | implicit
# Expected FAIL for the target rule
resource "aws_cloudfront_distribution" "subject_174_3" {
  enabled = true
  default_cache_behavior {
    target_origin_id = "main"
    viewer_protocol_policy = "https-only"
    allowed_methods = ["GET", "HEAD"]
    cached_methods = ["GET", "HEAD"]
  }
  origin {
    domain_name = "example.org"
    origin_id = "main"
    custom_origin_config {
      http_port = 80
      https_port = 443
      origin_protocol_policy = "https-only"
      origin_ssl_protocols = ["TLSv1.2"]
    }
  }
  viewer_certificate {
    acm_certificate_arn = "arn:aws:acm:us-east-1:111122223333:certificate/example"
    ssl_support_method = "sni-only"
  }
  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }
}

# MOOLE_CR_AWS_174 | 4/5 | default single instance
# Expected FAIL for the target rule
resource "aws_cloudfront_distribution" "subject_174_4" {
  count = 1
  enabled = true
  default_cache_behavior {
    target_origin_id = "main"
    viewer_protocol_policy = "https-only"
    allowed_methods = ["GET", "HEAD"]
    cached_methods = ["GET", "HEAD"]
  }
  origin {
    domain_name = "example.org"
    origin_id = "main"
    custom_origin_config {
      http_port = 80
      https_port = 443
      origin_protocol_policy = "https-only"
      origin_ssl_protocols = ["TLSv1.2"]
    }
  }
  viewer_certificate {
    cloudfront_default_certificate = true
  }
  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }
}

# MOOLE_CR_AWS_174 | 5/5 | legacy keyed instance
# Expected FAIL for the target rule
resource "aws_cloudfront_distribution" "subject_174_5" {
  for_each = { primary = true }
  enabled = true
  default_cache_behavior {
    target_origin_id = "main"
    viewer_protocol_policy = "https-only"
    allowed_methods = ["GET", "HEAD"]
    cached_methods = ["GET", "HEAD"]
  }
  origin {
    domain_name = "example.org"
    origin_id = "main"
    custom_origin_config {
      http_port = 80
      https_port = 443
      origin_protocol_policy = "https-only"
      origin_ssl_protocols = ["TLSv1.2"]
    }
  }
  viewer_certificate {
    acm_certificate_arn = "arn:aws:acm:us-east-1:111122223333:certificate/example"
    ssl_support_method = "sni-only"
    minimum_protocol_version = "TLSv1.1_2016"
  }
  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }
}

# MOOLE_CR_AWS_34 | 1/5 | allow all
# Expected FAIL for the target rule
resource "aws_cloudfront_distribution" "subject_34_1" {
  enabled = true
  default_cache_behavior {
    target_origin_id = "main"
    viewer_protocol_policy = "allow-all"
    allowed_methods = ["GET", "HEAD"]
    cached_methods = ["GET", "HEAD"]
  }
  origin {
    domain_name = "example.org"
    origin_id = "main"
    custom_origin_config {
      http_port = 80
      https_port = 443
      origin_protocol_policy = "https-only"
      origin_ssl_protocols = ["TLSv1.2"]
    }
  }
  viewer_certificate {
    cloudfront_default_certificate = true
  }
  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }
}

# MOOLE_CR_AWS_34 | 2/5 | mixed
# Expected FAIL for the target rule
resource "aws_cloudfront_distribution" "subject_34_2" {
  enabled = true
  default_cache_behavior {
    target_origin_id = "main"
    viewer_protocol_policy = "https-only"
    allowed_methods = ["GET", "HEAD"]
    cached_methods = ["GET", "HEAD"]
  }
  origin {
    domain_name = "example.org"
    origin_id = "main"
    custom_origin_config {
      http_port = 80
      https_port = 443
      origin_protocol_policy = "https-only"
      origin_ssl_protocols = ["TLSv1.2"]
    }
  }
  viewer_certificate {
    cloudfront_default_certificate = true
  }
  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }
  ordered_cache_behavior {
    target_origin_id = "main"
    viewer_protocol_policy = "allow-all"
    allowed_methods = ["GET", "HEAD"]
    cached_methods = ["GET", "HEAD"]
    path_pattern = "/assets/*"
  }
}

# MOOLE_CR_AWS_34 | 3/5 | allow all single instance
# Expected FAIL for the target rule
resource "aws_cloudfront_distribution" "subject_34_3" {
  count = 1
  enabled = true
  default_cache_behavior {
    target_origin_id = "main"
    viewer_protocol_policy = "allow-all"
    allowed_methods = ["GET", "HEAD"]
    cached_methods = ["GET", "HEAD"]
  }
  origin {
    domain_name = "example.org"
    origin_id = "main"
    custom_origin_config {
      http_port = 80
      https_port = 443
      origin_protocol_policy = "https-only"
      origin_ssl_protocols = ["TLSv1.2"]
    }
  }
  viewer_certificate {
    cloudfront_default_certificate = true
  }
  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }
}

# MOOLE_CR_AWS_34 | 4/5 | mixed keyed instance
# Expected FAIL for the target rule
resource "aws_cloudfront_distribution" "subject_34_4" {
  for_each = { primary = true }
  enabled = true
  default_cache_behavior {
    target_origin_id = "main"
    viewer_protocol_policy = "https-only"
    allowed_methods = ["GET", "HEAD"]
    cached_methods = ["GET", "HEAD"]
  }
  origin {
    domain_name = "example.org"
    origin_id = "main"
    custom_origin_config {
      http_port = 80
      https_port = 443
      origin_protocol_policy = "https-only"
      origin_ssl_protocols = ["TLSv1.2"]
    }
  }
  viewer_certificate {
    cloudfront_default_certificate = true
  }
  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }
  ordered_cache_behavior {
    target_origin_id = "main"
    viewer_protocol_policy = "allow-all"
    allowed_methods = ["GET", "HEAD"]
    cached_methods = ["GET", "HEAD"]
    path_pattern = "/assets/*"
  }
}

# MOOLE_CR_AWS_34 | 5/5 | allow all conditional instance
# Expected FAIL for the target rule
resource "aws_cloudfront_distribution" "subject_34_5" {
  count = true ? 1 : 0
  enabled = true
  default_cache_behavior {
    target_origin_id = "main"
    viewer_protocol_policy = "allow-all"
    allowed_methods = ["GET", "HEAD"]
    cached_methods = ["GET", "HEAD"]
  }
  origin {
    domain_name = "example.org"
    origin_id = "main"
    custom_origin_config {
      http_port = 80
      https_port = 443
      origin_protocol_policy = "https-only"
      origin_ssl_protocols = ["TLSv1.2"]
    }
  }
  viewer_certificate {
    cloudfront_default_certificate = true
  }
  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }
}

# MOOLE_CR_AWS_68 | 1/5 | omitted
# Expected FAIL for the target rule
resource "aws_cloudfront_distribution" "subject_68_1" {
  enabled = true
  default_cache_behavior {
    target_origin_id = "main"
    viewer_protocol_policy = "https-only"
    allowed_methods = ["GET", "HEAD"]
    cached_methods = ["GET", "HEAD"]
  }
  origin {
    domain_name = "example.org"
    origin_id = "main"
    custom_origin_config {
      http_port = 80
      https_port = 443
      origin_protocol_policy = "https-only"
      origin_ssl_protocols = ["TLSv1.2"]
    }
  }
  viewer_certificate {
    cloudfront_default_certificate = true
  }
  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }
}

# MOOLE_CR_AWS_68 | 2/5 | blank
# Expected FAIL for the target rule
resource "aws_cloudfront_distribution" "subject_68_2" {
  enabled = true
  default_cache_behavior {
    target_origin_id = "main"
    viewer_protocol_policy = "https-only"
    allowed_methods = ["GET", "HEAD"]
    cached_methods = ["GET", "HEAD"]
  }
  origin {
    domain_name = "example.org"
    origin_id = "main"
    custom_origin_config {
      http_port = 80
      https_port = 443
      origin_protocol_policy = "https-only"
      origin_ssl_protocols = ["TLSv1.2"]
    }
  }
  viewer_certificate {
    cloudfront_default_certificate = true
  }
  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }
  web_acl_id = ""
}

# MOOLE_CR_AWS_68 | 3/5 | omitted single instance
# Expected FAIL for the target rule
resource "aws_cloudfront_distribution" "subject_68_3" {
  count = 1
  enabled = true
  default_cache_behavior {
    target_origin_id = "main"
    viewer_protocol_policy = "https-only"
    allowed_methods = ["GET", "HEAD"]
    cached_methods = ["GET", "HEAD"]
  }
  origin {
    domain_name = "example.org"
    origin_id = "main"
    custom_origin_config {
      http_port = 80
      https_port = 443
      origin_protocol_policy = "https-only"
      origin_ssl_protocols = ["TLSv1.2"]
    }
  }
  viewer_certificate {
    cloudfront_default_certificate = true
  }
  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }
}

# MOOLE_CR_AWS_68 | 4/5 | blank keyed instance
# Expected FAIL for the target rule
resource "aws_cloudfront_distribution" "subject_68_4" {
  for_each = { primary = true }
  enabled = true
  default_cache_behavior {
    target_origin_id = "main"
    viewer_protocol_policy = "https-only"
    allowed_methods = ["GET", "HEAD"]
    cached_methods = ["GET", "HEAD"]
  }
  origin {
    domain_name = "example.org"
    origin_id = "main"
    custom_origin_config {
      http_port = 80
      https_port = 443
      origin_protocol_policy = "https-only"
      origin_ssl_protocols = ["TLSv1.2"]
    }
  }
  viewer_certificate {
    cloudfront_default_certificate = true
  }
  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }
  web_acl_id = ""
}

# MOOLE_CR_AWS_68 | 5/5 | omitted conditional instance
# Expected FAIL for the target rule
resource "aws_cloudfront_distribution" "subject_68_5" {
  count = true ? 1 : 0
  enabled = true
  default_cache_behavior {
    target_origin_id = "main"
    viewer_protocol_policy = "https-only"
    allowed_methods = ["GET", "HEAD"]
    cached_methods = ["GET", "HEAD"]
  }
  origin {
    domain_name = "example.org"
    origin_id = "main"
    custom_origin_config {
      http_port = 80
      https_port = 443
      origin_protocol_policy = "https-only"
      origin_ssl_protocols = ["TLSv1.2"]
    }
  }
  viewer_certificate {
    cloudfront_default_certificate = true
  }
  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }
}
