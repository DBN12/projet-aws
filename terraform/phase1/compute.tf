# ============================================================
# SOURCE DE DONNÉES : AMI Ubuntu
# Au lieu de coder en dur un ID d'AMI (qui change selon la région),
# on laisse Terraform trouver automatiquement la dernière version
# d'Ubuntu 22.04 disponible dans votre région.
# ============================================================

data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"]  # ID officiel de Canonical (éditeur d'Ubuntu)

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
    # ubuntu-jammy = Ubuntu 22.04 LTS
    # amd64 = architecture 64 bits standard
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]  # HVM = type de virtualisation moderne et performant
  }
}

# ============================================================
# INSTANCE EC2 (la machine virtuelle)
# C'est votre serveur dans le cloud.
# Il hébergera à la fois l'app Node.js ET la base MySQL.
# ============================================================

resource "aws_instance" "web_server" {
  # Quel OS utiliser (Ubuntu récupéré ci-dessus)
  ami = data.aws_ami.ubuntu.id

  # Taille de la VM : t2.micro = 1 vCPU + 1Go RAM (free tier)
  instance_type = var.instance_type

  # Dans quel sous-réseau placer l'instance
  subnet_id = aws_subnet.public.id

  # Quel pare-feu appliquer
  vpc_security_group_ids = [aws_security_group.web_server.id]

  # Clé SSH pour se connecter (optionnel mais recommandé)
  # Si key_name est vide (""), Terraform ignore cet attribut
  key_name = var.key_name != "" ? var.key_name : null

  # ============================================================
  # USER DATA : Script exécuté automatiquement au 1er démarrage
  # C'est ici que toute l'installation se fait :
  # - Installation Node.js, MySQL, npm
  # - Téléchargement du code de l'application
  # - Création de la base de données et de la table students
  # - Démarrage de l'application sur le port 80
  # ============================================================
  user_data = file("${path.module}/userdata.sh")

  # Pour forcer le remplacement de l'instance si le script change
  user_data_replace_on_change = true

  # Disque dur de l'instance
  root_block_device {
    volume_size = 20          # 20 Go (le script installe beaucoup de choses)
    volume_type = "gp3"       # gp3 = disque SSD moderne et économique
    delete_on_termination = true  # Supprime le disque quand l'instance est détruite
  }

  tags = {
    Name        = "${var.project_name}-web-server"
    Environment = var.environment
    Project     = var.project_name
    Phase       = "1"
  }
}
