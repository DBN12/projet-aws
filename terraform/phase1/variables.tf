variable "aws_region" {
  description = "Région AWS pour le déploiement"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Nom du projet (utilisé pour nommer les ressources)"
  type        = string
  default     = "student-records-app"
}

variable "environment" {
  description = "Environnement (phase1, phase2...)"
  type        = string
  default     = "phase1"
}

variable "vpc_cidr" {
  description = "Plage d'adresses IP du réseau virtuel"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "Plage d'adresses IP du sous-réseau public"
  type        = string
  default     = "10.0.1.0/24"
}

variable "availability_zone" {
  description = "Zone de disponibilité AWS"
  type        = string
  default     = "us-east-1a"
}

variable "instance_type" {
  description = "Type d'instance EC2 (taille de la VM)"
  type        = string
  default     = "t2.micro" # Éligible au free tier AWS
}

variable "key_name" {
  description = "Nom de la clé SSH pour accéder à l'instance EC2"
  type        = string
  default     = ""         # Laisser vide si pas de clé SSH
}

variable "allowed_ssh_cidr" {
  description = "Adresse IP autorisée pour SSH (mettez votre IP ici)"
  type        = string
  default     = "0.0.0.0/0" # ⚠️ À restreindre à votre IP en production
}
