resource "aws_secretsmanager_secret" "db_credentials" {
  name                    = "Mydbsecret"
  recovery_window_in_days = 0

  tags = {
    Name        = "${var.project_name}-db-secret"
    Environment = var.environment
  }
}

resource "aws_secretsmanager_secret_version" "db_credentials" {
  secret_id = aws_secretsmanager_secret.db_credentials.id

  secret_string = jsonencode({
    user     = var.db_username
    password = var.db_password
    host     = aws_db_instance.main.address
    db       = var.db_name
  })
}
