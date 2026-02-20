variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "project_name" {
  type    = string
  default = "student-records-app"
}

variable "environment" {
  type    = string
  default = "phase3"
}

variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  type    = string
  default = "10.0.1.0/24"
}

variable "public_subnet_cidr_2" {
  type    = string
  default = "10.0.4.0/24"
}

variable "private_subnet_cidr_1" {
  type    = string
  default = "10.0.2.0/24"
}

variable "private_subnet_cidr_2" {
  type    = string
  default = "10.0.3.0/24"
}

variable "az_1" {
  type    = string
  default = "us-east-1a"
}

variable "az_2" {
  type    = string
  default = "us-east-1b"
}

variable "instance_type" {
  type    = string
  default = "t2.micro"
}

variable "key_name" {
  type    = string
  default = ""
}

variable "db_name" {
  type    = string
  default = "STUDENTS"
}

variable "db_username" {
  type    = string
  default = "nodeapp"
}

variable "db_password" {
  type      = string
  sensitive = true
  default   = "student12"
}

variable "db_instance_class" {
  type    = string
  default = "db.t3.micro"
}

variable "asg_min_size" {
  type    = number
  default = 2
}

variable "asg_max_size" {
  type    = number
  default = 6
}

variable "asg_desired_capacity" {
  type    = number
  default = 2
}
