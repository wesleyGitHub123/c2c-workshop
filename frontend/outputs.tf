
output "site_url" {
  description = "Your website URL"
  value       = "http://${aws_s3_bucket_website_configuration.site.website_endpoint}"
}

output "bucket_name" {
  description = "Your S3 bucket name"
  value       = aws_s3_bucket.site.bucket
}
