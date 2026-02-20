# ============================================================
# RÉSEAU VIRTUEL (VPC)
# C'est comme créer votre propre réseau privé dans le cloud.
# Toutes vos ressources AWS vivront dans ce réseau.
# ============================================================

resource "aws_vpc" "main" {
  cidr_block           = var.vpc_cidr      # Plage IP : 10.0.0.0 → 10.0.255.255 (65536 adresses)
  enable_dns_hostnames = true              # Permet les noms DNS pour les instances
  enable_dns_support   = true             # Active le support DNS dans le VPC

  tags = {
    Name        = "${var.project_name}-vpc"
    Environment = var.environment
    Project     = var.project_name
  }
}

# ============================================================
# PASSERELLE INTERNET (Internet Gateway)
# C'est la "porte d'entrée" qui connecte votre VPC à Internet.
# Sans ça, vos instances EC2 ne peuvent pas être accessibles.
# ============================================================

resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.main.id  # On l'attache à notre VPC

  tags = {
    Name        = "${var.project_name}-igw"
    Environment = var.environment
    Project     = var.project_name
  }
}

# ============================================================
# SOUS-RÉSEAU PUBLIC
# C'est une subdivision du VPC. "Public" signifie que les
# ressources ici peuvent avoir une IP publique et être
# accessibles depuis Internet.
# ============================================================

resource "aws_subnet" "public" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = var.public_subnet_cidr  # Sous-ensemble de la plage du VPC : 10.0.1.0 → 10.0.1.255
  availability_zone       = var.availability_zone   # Dans quelle datacenter AWS (ex: us-east-1a)
  map_public_ip_on_launch = true                    # Assigne automatiquement une IP publique aux instances

  tags = {
    Name        = "${var.project_name}-public-subnet"
    Environment = var.environment
    Project     = var.project_name
  }
}

# ============================================================
# TABLE DE ROUTAGE
# C'est le "GPS" du réseau. Elle indique où envoyer le trafic.
# Ici : tout le trafic Internet (0.0.0.0/0) passe par l'IGW.
# ============================================================

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"                    # "Pour toutes les destinations..."
    gateway_id = aws_internet_gateway.main.id   # "...passe par la passerelle Internet"
  }

  tags = {
    Name        = "${var.project_name}-public-rt"
    Environment = var.environment
    Project     = var.project_name
  }
}

# ============================================================
# ASSOCIATION TABLE DE ROUTAGE ↔ SOUS-RÉSEAU
# On "branche" la table de routage sur le sous-réseau public.
# Sans ça, la table de routage n'est pas utilisée.
# ============================================================

resource "aws_route_table_association" "public" {
  subnet_id      = aws_subnet.public.id
  route_table_id = aws_route_table.public.id
}
