output "vpc_id" {
  value = aws_vpc.main.id
}

output "application_url" {
  value = "http://${aws_instance.web_server.public_ip}"
}

output "web_server_public_ip" {
  value = aws_instance.web_server.public_ip
}

output "rds_endpoint" {
  value = aws_db_instance.main.address
}

output "secret_name" {
  value = aws_secretsmanager_secret.db_credentials.name
}

output "cloud9_url" {
  value = "https://${var.aws_region}.console.aws.amazon.com/cloud9/ide/${aws_cloud9_environment_ec2.main.id}"
}
