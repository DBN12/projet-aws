# Phase 4 — Conteneurisation avec Docker et ECR

## Architecture

```
[Code source]
     │
     ▼
[Docker build]
     │
     ▼
[Image Docker]
     │
     ▼
[Amazon ECR] ← stockage de l'image
     │
     ▼
[EC2 / ECS] ← execution du conteneur
```

## Ressources creees

| Ressource | Description |
|-----------|-------------|
| ECR Repository | Stockage des images Docker |
| Lifecycle Policy | Garde les 5 dernieres images |

## Deploiement

```bash
# 1. Creer le repository ECR
terraform init
terraform apply

# 2. Installer Docker sur le serveur
apt install docker.io -y

# 3. Builder et pusher l'image
chmod +x deploy.sh
./deploy.sh
```

## Test local

```bash
docker run -p 8080:80 \
  -e APP_DB_HOST=<RDS_ENDPOINT> \
  -e APP_DB_USER=nodeapp \
  -e APP_DB_PASSWORD=student12 \
  -e APP_DB_NAME=STUDENTS \
  student-records-app:latest
```

## Test sur EC2

```bash
# Installer Docker
sudo apt install docker.io -y
sudo usermod -aG docker ubuntu

# Recuperer l'image depuis ECR
aws ecr get-login-password --region us-east-1 | \
  docker login --username AWS --password-stdin <ACCOUNT_ID>.dkr.ecr.us-east-1.amazonaws.com

docker pull <ECR_URL>:latest

docker run -d -p 80:80 \
  -e APP_PORT=80 \
  <ECR_URL>:latest
```
