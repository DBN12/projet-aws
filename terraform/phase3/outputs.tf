output "alb_dns_name" {
  value = aws_lb.main.dns_name
}

output "application_url" {
  value = "http://${aws_lb.main.dns_name}"
}

output "vpc_id" {
  value = aws_vpc.main.id
}

output "rds_endpoint" {
  value = aws_db_instance.main.address
}

output "secret_name" {
  value = aws_secretsmanager_secret.db_credentials.name
}

output "asg_name" {
  value = aws_autoscaling_group.main.name
}
