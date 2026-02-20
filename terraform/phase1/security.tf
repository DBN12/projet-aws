# ============================================================
# GROUPE DE SÉCURITÉ (Security Group)
# C'est le "pare-feu" de votre instance EC2.
# Il contrôle quel trafic peut entrer (ingress) et sortir (egress).
# Par défaut AWS bloque TOUT → vous devez explicitement autoriser.
# ============================================================

resource "aws_security_group" "web_server" {
  name        = "${var.project_name}-web-sg"
  description = "Security group pour le serveur web - Phase 1"
  vpc_id      = aws_vpc.main.id

  # ---- RÈGLES ENTRANTES (ce qui peut accéder à votre instance) ----

  # Port 80 : Trafic HTTP pour l'application web
  ingress {
    description = "HTTP depuis Internet"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]  # 0.0.0.0/0 = tout Internet
  }

  # Port 22 : Connexion SSH pour administrer le serveur
  # ⚠️ En production, remplacez 0.0.0.0/0 par votre IP : "X.X.X.X/32"
  ingress {
    description = "SSH pour administration"

    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.allowed_ssh_cidr]
  }

  # Port 3306 : Base de données MySQL
  # En Phase 1, la DB est sur la même instance → on restreint au VPC uniquement
  # (pas besoin d'ouvrir sur Internet)
  ingress {
    description = "MySQL interne au VPC seulement"
    from_port   = 3306
    to_port     = 3306
    protocol    = "tcp"
    cidr_blocks = [var.vpc_cidr]  # Seulement depuis l'intérieur du VPC
  }

  # ---- RÈGLE SORTANTE (ce que votre instance peut contacter) ----

  # Tout autoriser en sortie (pour les mises à jour, téléchargements, etc.)
  egress {
    description = "Tout le trafic sortant autorise"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"            # -1 = tous les protocoles
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "${var.project_name}-web-sg"
    Environment = var.environment
    Project     = var.project_name
  }
}
