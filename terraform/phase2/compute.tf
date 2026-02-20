data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

data "aws_iam_instance_profile" "lab_profile" {
  name = "LabInstanceProfile"
}

resource "aws_instance" "web_server" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.public.id
  vpc_security_group_ids = [aws_security_group.web_server.id]
  iam_instance_profile   = data.aws_iam_instance_profile.lab_profile.name
  key_name               = var.key_name != "" ? var.key_name : null

  user_data = file("${path.module}/userdata.sh")

  user_data_replace_on_change = true

  root_block_device {
    volume_size           = 20
    volume_type           = "gp3"
    delete_on_termination = true
  }

  tags = {
    Name        = "${var.project_name}-web-server"
    Environment = var.environment
    Phase       = "2"
  }

  depends_on = [aws_db_instance.main, aws_secretsmanager_secret_version.db_credentials]
}

resource "aws_cloud9_environment_ec2" "main" {
  name          = "${var.project_name}-cloud9"
  instance_type = "t2.micro"
  subnet_id     = aws_subnet.public.id
  image_id      = "amazonlinux-2023-x86_64"

  tags = {
    Environment = var.environment
  }
}
