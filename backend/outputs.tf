
output "api_url" {
  description = "Your API's address"
  value       = aws_apigatewayv2_api.counter.api_endpoint
}

