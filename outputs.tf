output "ec2_instance_id" {
  description = "ID of the EC2 instance"
  value       = aws_instance.web.id
}

output "ec2_url" {
  description = "Web page served by the EC2 instance"
  value       = "http://${aws_instance.web.public_ip}"
}

output "rds_endpoint" {
  description = "MySQL endpoint (reachable only from the EC2 instance)"
  value       = aws_db_instance.mysql.endpoint
}

output "s3_bucket_name" {
  description = "Name of the S3 bucket"
  value       = aws_s3_bucket.storage.bucket
}

output "db_password" {
  description = "MySQL master password (view with: terraform output -raw db_password)"
  value       = random_password.db.result
  sensitive   = true
}
