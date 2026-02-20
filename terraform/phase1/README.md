# Phase 1 — Application web basique sur une seule VM

## Architecture

```
Internet
   │
   ▼
[Internet Gateway]
   │
   ▼
[VPC 10.0.0.0/16]
   └── [Subnet Public 10.0.1.0/24]
           └── [EC2 t2.micro]
                   ├── App Node.js (port 80)
                   └── MySQL (port 3306)
```

## Ressources créées

| Ressource | Description |
|-----------|-------------|
| VPC | Réseau virtuel isolé (10.0.0.0/16) |
| Internet Gateway | Connexion vers Internet |
| Subnet Public | Sous-réseau avec IP publique (10.0.1.0/24) |
| Route Table | Routage vers Internet |
| Security Group | Pare-feu : ports 80, 22, 3306 |
| EC2 t2.micro | Serveur Ubuntu avec app + DB |

## Déploiement

```bash
# 1. Initialiser Terraform
terraform init

# 2. Vérifier ce qui va être créé
terraform plan

# 3. Déployer
terraform apply

# 4. Récupérer l'URL de l'application
terraform output application_url
```

## Après le déploiement

⏳ **Attendre 3-5 minutes** que le script d'installation se termine,
puis ouvrir l'URL affichée dans les outputs.

## Supprimer l'infrastructure

```bash
terraform destroy
```

## Choix techniques

- **t2.micro** : éligible au free tier AWS, suffisant pour un POC
- **Ubuntu 22.04 LTS** : stable et bien supporté
- **gp3** : type de disque SSD économique et performant
- **AMI dynamique** : Terraform trouve automatiquement la dernière version Ubuntu

## Limites de cette phase

- App et DB sur la même instance (pas de séparation)
- Pas de haute disponibilité (une seule VM)
- Pas de scalabilité automatique
- Credentials DB en clair dans le script → corrigé en Phase 2
