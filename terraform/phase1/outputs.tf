# ============================================================
# OUTPUTS : Informations affichées après "terraform apply"
# Ces valeurs vous permettent de savoir comment accéder
# à vos ressources sans aller chercher dans la console AWS.
# ============================================================

output "vpc_id" {
  description = "ID du VPC créé"
  value       = aws_vpc.main.id
}

output "public_subnet_id" {
  description = "ID du sous-réseau public"
  value       = aws_subnet.public.id
}

output "web_server_id" {
  description = "ID de l'instance EC2"
  value       = aws_instance.web_server.id
}

output "web_server_public_ip" {
  description = "IP publique du serveur (peut changer si l'instance redémarre)"
  value       = aws_instance.web_server.public_ip
}

output "web_server_public_dns" {
  description = "Nom DNS public du serveur"
  value       = aws_instance.web_server.public_dns
}

output "application_url" {
  description = "URL pour accéder à l'application web"
  value       = "http://${aws_instance.web_server.public_ip}"
}

output "ssh_command" {
  description = "Commande pour se connecter en SSH au serveur"
  value       = var.key_name != "" ? "ssh -i ${var.key_name}.pem ubuntu@${aws_instance.web_server.public_ip}" : "Aucune clé SSH configurée"
}

output "note_demarrage" {
  description = "Information importante sur le démarrage"
  value       = "⏳ Attendez 3-5 minutes après le déploiement avant d'accéder à l'URL. Le script d'installation prend du temps."
}
