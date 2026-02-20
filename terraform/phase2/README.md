# Phase 2 — Découplage base de données / serveur web

## Architecture

```
Internet
   │
   ▼
[Internet Gateway]
   │
   ▼
[VPC 10.0.0.0/16]
   ├── [Subnet Public 10.0.1.0/24]  → AZ us-east-1a
   │       ├── EC2 (App Node.js)
   │       └── Cloud9 (administration)
   │
   ├── [Subnet Privé 1 10.0.2.0/24] → AZ us-east-1a
   │       └── RDS MySQL
   │
   └── [Subnet Privé 2 10.0.3.0/24] → AZ us-east-1b
           └── RDS MySQL (subnet group requis)

[Secrets Manager] ← EC2 lit les credentials DB au démarrage
```

## Ressources créées

| Ressource | Description |
|-----------|-------------|
| VPC | 10.0.0.0/16 |
| Subnet public | EC2 + Cloud9 |
| Subnet privé x2 | RDS (2 AZ requises pour le subnet group) |
| Internet Gateway | Accès Internet |
| Security Group web | Ports 80 et 22 |
| Security Group RDS | Port 3306 depuis le SG web uniquement |
| RDS MySQL 8.0 | db.t3.micro, 20Go |
| Secrets Manager | Credentials DB (host, user, password, dbname) |
| IAM Role + Profile | Permet à l'EC2 de lire Secrets Manager |
| EC2 t2.micro | App Node.js connectée à RDS |
| Cloud9 | Environnement pour les scripts CLI |

## Déploiement

```bash
terraform init
terraform plan
terraform apply
```

> RDS prend environ 5-10 minutes à créer. L'EC2 attend que RDS soit prêt avant de démarrer.

## Après le déploiement

1. Accéder à l'app via l'URL dans les outputs
2. Ouvrir Cloud9 via l'URL dans les outputs
3. Utiliser Script-3 du fichier cloud9-scripts.yml pour migrer les données depuis l'ancienne DB

## Choix techniques

- **Subnets privés** : RDS inaccessible depuis Internet
- **Secrets Manager** : aucun credential en dur dans le code
- **IAM Role** : authentification sécurisée sans clé d'accès
- **2 subnets privés** : requis par AWS pour le DB subnet group
- **skip_final_snapshot = true** : pour faciliter les tests en environnement lab
