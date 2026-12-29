# Static tests for Moole Terraform AWS rules. Do not apply.

# MOOLE_CR_AWS_308 | 1/5 | plaintext
# Expected FAIL for the target rule
resource "aws_api_gateway_method_settings" "subject_308_1" {
  rest_api_id = "apix3082"
  stage_name = "prod"
  method_path = "*/*"
  settings {
    caching_enabled = true
    cache_data_encrypted = false
  }
}

# MOOLE_CR_AWS_308 | 2/5 | implicit encryption
# Expected FAIL for the target rule
resource "aws_api_gateway_method_settings" "subject_308_2" {
  rest_api_id = "apix3083"
  stage_name = "prod"
  method_path = "*/*"
  settings {
    caching_enabled = true
  }
}

# MOOLE_CR_AWS_308 | 3/5 | plaintext single instance
# Expected FAIL for the target rule
resource "aws_api_gateway_method_settings" "subject_308_3" {
  count = 1
  rest_api_id = "apix3082"
  stage_name = "prod"
  method_path = "*/*"
  settings {
    caching_enabled = true
    cache_data_encrypted = false
  }
}

# MOOLE_CR_AWS_308 | 4/5 | implicit encryption keyed instance
# Expected FAIL for the target rule
resource "aws_api_gateway_method_settings" "subject_308_4" {
  for_each = { primary = true }
  rest_api_id = "apix3083"
  stage_name = "prod"
  method_path = "*/*"
  settings {
    caching_enabled = true
  }
}

# MOOLE_CR_AWS_308 | 5/5 | plaintext conditional instance
# Expected FAIL for the target rule
resource "aws_api_gateway_method_settings" "subject_308_5" {
  count = true ? 1 : 0
  rest_api_id = "apix3082"
  stage_name = "prod"
  method_path = "*/*"
  settings {
    caching_enabled = true
    cache_data_encrypted = false
  }
}

# MOOLE_CR_AWS_217 | 1/5 | disabled
# Expected FAIL for the target rule
resource "aws_api_gateway_deployment" "subject_217_1" {
  rest_api_id = "api123"
  lifecycle {
    create_before_destroy = false
  }
}

# MOOLE_CR_AWS_217 | 2/5 | omitted
# Expected FAIL for the target rule
resource "aws_api_gateway_deployment" "subject_217_2" {
  rest_api_id = "api123"
}

# MOOLE_CR_AWS_217 | 3/5 | other lifecycle
# Expected FAIL for the target rule
resource "aws_api_gateway_deployment" "subject_217_3" {
  rest_api_id = "api123"
  lifecycle {
    prevent_destroy = true
  }
}

# MOOLE_CR_AWS_217 | 4/5 | disabled single instance
# Expected FAIL for the target rule
resource "aws_api_gateway_deployment" "subject_217_4" {
  count = 1
  rest_api_id = "api123"
  lifecycle {
    create_before_destroy = false
  }
}

# MOOLE_CR_AWS_217 | 5/5 | omitted keyed instance
# Expected FAIL for the target rule
resource "aws_api_gateway_deployment" "subject_217_5" {
  for_each = { primary = true }
  rest_api_id = "api123"
}

# MOOLE_CR_AWS_206 | 1/5 | noncompliant
# Expected FAIL for the target rule
resource "aws_api_gateway_domain_name" "subject_206_1" {
  domain_name = "api.example.org"
  security_policy = "TLS_1_0"
}

# MOOLE_CR_AWS_206 | 2/5 | local noncompliant
# Expected FAIL for the target rule
locals {
  example_206_2 = "TLS_1_0"
}

resource "aws_api_gateway_domain_name" "subject_206_2" {
  domain_name = "api.example.org"
  security_policy = local.example_206_2
}

# MOOLE_CR_AWS_206 | 3/5 | noncompliant single instance
# Expected FAIL for the target rule
resource "aws_api_gateway_domain_name" "subject_206_3" {
  count = 1
  domain_name = "api.example.org"
  security_policy = "TLS_1_0"
}

# MOOLE_CR_AWS_206 | 4/5 | local noncompliant keyed instance
# Expected FAIL for the target rule
locals {
  example_206_4 = "TLS_1_0"
}

resource "aws_api_gateway_domain_name" "subject_206_4" {
  for_each = { primary = true }
  domain_name = "api.example.org"
  security_policy = local.example_206_4
}

# MOOLE_CR_AWS_206 | 5/5 | noncompliant conditional instance
# Expected FAIL for the target rule
resource "aws_api_gateway_domain_name" "subject_206_5" {
  count = true ? 1 : 0
  domain_name = "api.example.org"
  security_policy = "TLS_1_0"
}

# MOOLE_CR_AWS_59 | 1/5 | none
# Expected FAIL for the target rule
resource "aws_api_gateway_method" "subject_59_1" {
  rest_api_id = "api123"
  resource_id = "abc123"
  http_method = "GET"
  authorization = "NONE"
}

# MOOLE_CR_AWS_59 | 2/5 | api key only
# Expected FAIL for the target rule
resource "aws_api_gateway_method" "subject_59_2" {
  rest_api_id = "api123"
  resource_id = "abc123"
  http_method = "GET"
  authorization = "NONE"
  api_key_required = true
}

# MOOLE_CR_AWS_59 | 3/5 | none single instance
# Expected FAIL for the target rule
resource "aws_api_gateway_method" "subject_59_3" {
  count = 1
  rest_api_id = "api123"
  resource_id = "abc123"
  http_method = "GET"
  authorization = "NONE"
}

# MOOLE_CR_AWS_59 | 4/5 | api key only keyed instance
# Expected FAIL for the target rule
resource "aws_api_gateway_method" "subject_59_4" {
  for_each = { primary = true }
  rest_api_id = "api123"
  resource_id = "abc123"
  http_method = "GET"
  authorization = "NONE"
  api_key_required = true
}

# MOOLE_CR_AWS_59 | 5/5 | none conditional instance
# Expected FAIL for the target rule
resource "aws_api_gateway_method" "subject_59_5" {
  count = true ? 1 : 0
  rest_api_id = "api123"
  resource_id = "abc123"
  http_method = "GET"
  authorization = "NONE"
}

# MOOLE_CR_AWS_276 | 1/5 | info trace
# Expected FAIL for the target rule
resource "aws_api_gateway_method_settings" "subject_276_1" {
  rest_api_id = "apix2761"
  stage_name = "prod"
  method_path = "*/*"
  settings {
    data_trace_enabled = true
    logging_level = "INFO"
  }
}

# MOOLE_CR_AWS_276 | 2/5 | error trace
# Expected FAIL for the target rule
resource "aws_api_gateway_method_settings" "subject_276_2" {
  rest_api_id = "apix2762"
  stage_name = "prod"
  method_path = "*/*"
  settings {
    data_trace_enabled = true
    logging_level = "ERROR"
  }
}

# MOOLE_CR_AWS_276 | 3/5 | info trace single instance
# Expected FAIL for the target rule
resource "aws_api_gateway_method_settings" "subject_276_3" {
  count = 1
  rest_api_id = "apix2763"
  stage_name = "prod"
  method_path = "*/*"
  settings {
    data_trace_enabled = true
    logging_level = "INFO"
  }
}

# MOOLE_CR_AWS_276 | 4/5 | error trace keyed instance
# Expected FAIL for the target rule
resource "aws_api_gateway_method_settings" "subject_276_4" {
  for_each = { primary = true }
  rest_api_id = "apix2764"
  stage_name = "prod"
  method_path = "*/*"
  settings {
    data_trace_enabled = true
    logging_level = "ERROR"
  }
}

# MOOLE_CR_AWS_276 | 5/5 | info trace conditional instance
# Expected FAIL for the target rule
resource "aws_api_gateway_method_settings" "subject_276_5" {
  count = true ? 1 : 0
  rest_api_id = "apix2765"
  stage_name = "prod"
  method_path = "*/*"
  settings {
    data_trace_enabled = true
    logging_level = "INFO"
  }
}

# MOOLE2_CR_AWS_53 | 1/5 | absent
# Expected FAIL for the target rule
resource "aws_api_gateway_method" "subject_v53_1" {
  rest_api_id = "api123"
  resource_id = "abc123"
  http_method = "GET"
  authorization = "AWS_IAM"
}

# MOOLE2_CR_AWS_53 | 2/5 | neither
# Expected FAIL for the target rule
resource "aws_api_gateway_request_validator" "guard_v53_2" {
  rest_api_id = "api123"
  name = "example"
  validate_request_body = false
  validate_request_parameters = false
}

resource "aws_api_gateway_method" "subject_v53_2" {
  rest_api_id = "api123"
  resource_id = "abc123"
  http_method = "GET"
  authorization = "AWS_IAM"
  request_validator_id = aws_api_gateway_request_validator.guard_v53_2.id
}

# MOOLE2_CR_AWS_53 | 3/5 | absent single instance
# Expected FAIL for the target rule
resource "aws_api_gateway_method" "subject_v53_3" {
  count = 1
  rest_api_id = "api123"
  resource_id = "abc123"
  http_method = "GET"
  authorization = "AWS_IAM"
}

# MOOLE2_CR_AWS_53 | 4/5 | neither keyed instance
# Expected FAIL for the target rule
resource "aws_api_gateway_request_validator" "guard_v53_4" {
  rest_api_id = "api123"
  name = "example"
  validate_request_body = false
  validate_request_parameters = false
}

resource "aws_api_gateway_method" "subject_v53_4" {
  for_each = { primary = true }
  rest_api_id = "api123"
  resource_id = "abc123"
  http_method = "GET"
  authorization = "AWS_IAM"
  request_validator_id = aws_api_gateway_request_validator.guard_v53_4.id
}

# MOOLE2_CR_AWS_53 | 5/5 | absent conditional instance
# Expected FAIL for the target rule
resource "aws_api_gateway_method" "subject_v53_5" {
  count = true ? 1 : 0
  rest_api_id = "api123"
  resource_id = "abc123"
  http_method = "GET"
  authorization = "AWS_IAM"
}

# MOOLE_CR_AWS_309 | 1/5 | none
# Expected FAIL for the target rule
resource "aws_apigatewayv2_api" "api_309_1" {
  name = "example-309-1"
  protocol_type = "HTTP"
}

resource "aws_apigatewayv2_route" "subject_309_1" {
  api_id = aws_apigatewayv2_api.api_309_1.id
  route_key = "GET /items"
  authorization_type = "NONE"
}

# MOOLE_CR_AWS_309 | 2/5 | omitted
# Expected FAIL for the target rule
resource "aws_apigatewayv2_api" "api_309_2" {
  name = "example-309-2"
  protocol_type = "HTTP"
}

resource "aws_apigatewayv2_route" "subject_309_2" {
  api_id = aws_apigatewayv2_api.api_309_2.id
  route_key = "GET /items"
}

# MOOLE_CR_AWS_309 | 3/5 | websocket connect
# Expected FAIL for the target rule
resource "aws_apigatewayv2_api" "api_309_3" {
  name = "example-309-3"
  protocol_type = "WEBSOCKET"
  route_selection_expression = "$request.body.action"
}

resource "aws_apigatewayv2_route" "subject_309_3" {
  api_id = aws_apigatewayv2_api.api_309_3.id
  route_key = "$connect"
  authorization_type = "NONE"
}

# MOOLE_CR_AWS_309 | 4/5 | none single instance
# Expected FAIL for the target rule
resource "aws_apigatewayv2_api" "api_309_4" {
  name = "example-309-4"
  protocol_type = "HTTP"
}

resource "aws_apigatewayv2_route" "subject_309_4" {
  count = 1
  api_id = aws_apigatewayv2_api.api_309_4.id
  route_key = "GET /items"
  authorization_type = "NONE"
}

# MOOLE_CR_AWS_309 | 5/5 | omitted keyed instance
# Expected FAIL for the target rule
resource "aws_apigatewayv2_api" "api_309_5" {
  name = "example-309-5"
  protocol_type = "HTTP"
}

resource "aws_apigatewayv2_route" "subject_309_5" {
  for_each = { primary = true }
  api_id = aws_apigatewayv2_api.api_309_5.id
  route_key = "GET /items"
}

# MOOLE2_CR_AWS_29 | 1/5 | missing
# Expected FAIL for the target rule
resource "aws_api_gateway_rest_api" "api_v29_1" {
  name = "api"
  endpoint_configuration {
    types = ["REGIONAL"]
  }
}

resource "aws_api_gateway_stage" "subject_v29_1" {
  rest_api_id = aws_api_gateway_rest_api.api_v29_1.id
  stage_name = "prod1"
  deployment_id = "abc123"
}

# MOOLE2_CR_AWS_29 | 2/5 | missing single instance
# Expected FAIL for the target rule
resource "aws_api_gateway_rest_api" "api_v29_2" {
  name = "api"
  endpoint_configuration {
    types = ["REGIONAL"]
  }
}

resource "aws_api_gateway_stage" "subject_v29_2" {
  count = 1
  rest_api_id = aws_api_gateway_rest_api.api_v29_2.id
  stage_name = "prod2"
  deployment_id = "abc123"
}

# MOOLE2_CR_AWS_29 | 3/5 | missing keyed instance
# Expected FAIL for the target rule
resource "aws_api_gateway_rest_api" "api_v29_3" {
  name = "api"
  endpoint_configuration {
    types = ["REGIONAL"]
  }
}

resource "aws_api_gateway_stage" "subject_v29_3" {
  for_each = { primary = true }
  rest_api_id = aws_api_gateway_rest_api.api_v29_3.id
  stage_name = "prod3"
  deployment_id = "abc123"
}

# MOOLE2_CR_AWS_29 | 4/5 | missing conditional instance
# Expected FAIL for the target rule
resource "aws_api_gateway_rest_api" "api_v29_4" {
  name = "api"
  endpoint_configuration {
    types = ["REGIONAL"]
  }
}

resource "aws_api_gateway_stage" "subject_v29_4" {
  count = true ? 1 : 0
  rest_api_id = aws_api_gateway_rest_api.api_v29_4.id
  stage_name = "prod4"
  deployment_id = "abc123"
}

# MOOLE2_CR_AWS_29 | 5/5 | missing set instance
# Expected FAIL for the target rule
resource "aws_api_gateway_rest_api" "api_v29_5" {
  name = "api"
  endpoint_configuration {
    types = ["REGIONAL"]
  }
}

resource "aws_api_gateway_stage" "subject_v29_5" {
  for_each = toset(["primary"])
  rest_api_id = aws_api_gateway_rest_api.api_v29_5.id
  stage_name = "prod5"
  deployment_id = "abc123"
}

# MOOLE2_CR_AWS_4 | 1/5 | missing
# Expected FAIL for the target rule
resource "aws_api_gateway_rest_api" "api_v4_1" {
  name = "api"
  endpoint_configuration {
    types = ["REGIONAL"]
  }
}

resource "aws_api_gateway_stage" "subject_v4_1" {
  rest_api_id = aws_api_gateway_rest_api.api_v4_1.id
  stage_name = "prod1"
  deployment_id = "abc123"
}

# MOOLE2_CR_AWS_4 | 2/5 | off
# Expected FAIL for the target rule
resource "aws_api_gateway_rest_api" "api_v4_2" {
  name = "api"
  endpoint_configuration {
    types = ["REGIONAL"]
  }
}

resource "aws_api_gateway_stage" "subject_v4_2" {
  rest_api_id = aws_api_gateway_rest_api.api_v4_2.id
  stage_name = "prod2"
  deployment_id = "abc123"
}

resource "aws_api_gateway_method_settings" "log_v4_2" {
  rest_api_id = aws_api_gateway_rest_api.api_v4_2.id
  stage_name = aws_api_gateway_stage.subject_v4_2.stage_name
  method_path = "*/*"
  settings {
    logging_level = "OFF"
  }
}

# MOOLE2_CR_AWS_4 | 3/5 | missing single instance
# Expected FAIL for the target rule
resource "aws_api_gateway_rest_api" "api_v4_3" {
  name = "api"
  endpoint_configuration {
    types = ["REGIONAL"]
  }
}

resource "aws_api_gateway_stage" "subject_v4_3" {
  count = 1
  rest_api_id = aws_api_gateway_rest_api.api_v4_3.id
  stage_name = "prod3"
  deployment_id = "abc123"
}

# MOOLE2_CR_AWS_4 | 4/5 | off keyed instance
# Expected FAIL for the target rule
resource "aws_api_gateway_rest_api" "api_v4_4" {
  name = "api"
  endpoint_configuration {
    types = ["REGIONAL"]
  }
}

resource "aws_api_gateway_stage" "subject_v4_4" {
  for_each = { primary = true }
  rest_api_id = aws_api_gateway_rest_api.api_v4_4.id
  stage_name = "prod4"
  deployment_id = "abc123"
}

resource "aws_api_gateway_method_settings" "log_v4_4" {
  rest_api_id = aws_api_gateway_rest_api.api_v4_4.id
  stage_name = aws_api_gateway_stage.subject_v4_4["primary"].stage_name
  method_path = "*/*"
  settings {
    logging_level = "OFF"
  }
}

# MOOLE2_CR_AWS_4 | 5/5 | missing conditional instance
# Expected FAIL for the target rule
resource "aws_api_gateway_rest_api" "api_v4_5" {
  name = "api"
  endpoint_configuration {
    types = ["REGIONAL"]
  }
}

resource "aws_api_gateway_stage" "subject_v4_5" {
  count = true ? 1 : 0
  rest_api_id = aws_api_gateway_rest_api.api_v4_5.id
  stage_name = "prod5"
  deployment_id = "abc123"
}

# MOOLE_CR_AWS_193 | 1/5 | omitted
# Expected FAIL for the target rule
resource "aws_appsync_graphql_api" "subject_193_1" {
  name = "example"
  authentication_type = "AWS_IAM"
}

# MOOLE_CR_AWS_193 | 2/5 | omitted single instance
# Expected FAIL for the target rule
resource "aws_appsync_graphql_api" "subject_193_2" {
  count = 1
  name = "example"
  authentication_type = "AWS_IAM"
}

# MOOLE_CR_AWS_193 | 3/5 | omitted keyed instance
# Expected FAIL for the target rule
resource "aws_appsync_graphql_api" "subject_193_3" {
  for_each = { primary = true }
  name = "example"
  authentication_type = "AWS_IAM"
}

# MOOLE_CR_AWS_193 | 4/5 | omitted conditional instance
# Expected FAIL for the target rule
resource "aws_appsync_graphql_api" "subject_193_4" {
  count = true ? 1 : 0
  name = "example"
  authentication_type = "AWS_IAM"
}

# MOOLE_CR_AWS_193 | 5/5 | omitted set instance
# Expected FAIL for the target rule
resource "aws_appsync_graphql_api" "subject_193_5" {
  for_each = toset(["primary"])
  name = "example"
  authentication_type = "AWS_IAM"
}

# MOOLE2_CR_AWS_33 | 1/5 | unprotected
# Expected FAIL for the target rule
resource "aws_appsync_graphql_api" "subject_v33_1" {
  name = "example-v33-1"
  authentication_type = "AWS_IAM"
  visibility = "GLOBAL"
}

# MOOLE2_CR_AWS_33 | 2/5 | unprotected single instance
# Expected FAIL for the target rule
resource "aws_appsync_graphql_api" "subject_v33_2" {
  count = 1
  name = "example-v33-2"
  authentication_type = "AWS_IAM"
  visibility = "GLOBAL"
}

# MOOLE2_CR_AWS_33 | 3/5 | unprotected keyed instance
# Expected FAIL for the target rule
resource "aws_appsync_graphql_api" "subject_v33_3" {
  for_each = { primary = true }
  name = "example-v33-3"
  authentication_type = "AWS_IAM"
  visibility = "GLOBAL"
}

# MOOLE2_CR_AWS_33 | 4/5 | unprotected conditional instance
# Expected FAIL for the target rule
resource "aws_appsync_graphql_api" "subject_v33_4" {
  count = true ? 1 : 0
  name = "example-v33-4"
  authentication_type = "AWS_IAM"
  visibility = "GLOBAL"
}

# MOOLE2_CR_AWS_33 | 5/5 | unprotected set instance
# Expected FAIL for the target rule
resource "aws_appsync_graphql_api" "subject_v33_5" {
  for_each = toset(["primary"])
  name = "example-v33-5"
  authentication_type = "AWS_IAM"
  visibility = "GLOBAL"
}
