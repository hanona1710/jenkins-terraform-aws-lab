output "bucket_name" {
  value = aws_s3_bucket.jenkins_bucket.bucket
}

output "environment" {
  value = var.environment
}