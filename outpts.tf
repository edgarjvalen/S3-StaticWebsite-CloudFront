output "bucket_name" {
  description = "bucket name"
  value       = aws_s3_bucket.static-s3-website.bucket
}

output "cloudfront_domain" {
  description = "cloudfront domain"
  value       = aws_cloudfront_distribution.cloudfront-distro.domain_name
}

output "cloudfront_distribution_id" {
  description = "CloudFront distribution ID for cache invalidation"
  value       = aws_cloudfront_distribution.cloudfront-distro.id
}

