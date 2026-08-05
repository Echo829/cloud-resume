output "s3_bucket_endpoint" {
	description = "Endpoint of the new bucket."
	value = aws_s3_bucket_website_configuration.resume.website_endpoint
}

output "s3_bucket_arn" {
	description = "ARN of the new bucket."
	value = aws_s3_bucket.resume.arn
}