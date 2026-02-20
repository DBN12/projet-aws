# Phase 3 — Haute disponibilite et scalabilite

## Architecture

```
Internet
   │
   ▼
[Application Load Balancer]
   ├── public-subnet-1 (us-east-1a)
   └── public-subnet-2 (us-east-1b)
         │
         ▼
[Auto Scaling Group] min=2 max=6
   ├── EC2 (us-east-1a)
   └── EC2 (us-east-1b)
         │
         ▼
[RDS MySQL - subnets prives]
[Secrets Manager]
```

## Ressources creees

| Ressource | Description |
|-----------|-------------|
| ALB | Load balancer sur 2 AZ |
| Target Group | Health check sur port 80 |
| Listener | Port 80 → Target Group |
| Launch Template | Configuration des EC2 ASG |
| Auto Scaling Group | min=2, max=6, desired=2 |
| CloudWatch Alarms | Scale up >70% CPU, scale down <30% CPU |
| Security Group ALB | Port 80 depuis Internet |
| Security Group EC2 | Port 80 depuis ALB seulement |
| Security Group RDS | Port 3306 depuis EC2 seulement |

## Deploiement

```bash
terraform init
terraform plan
terraform apply
```

## Test de charge (depuis Cloud9)

```bash
npm install -g loadtest
loadtest --rps 1000 -c 500 -k http://<ALB_DNS>
```

## Verification du scaling

Dans la console AWS → EC2 → Auto Scaling Groups → surveiller le nombre d'instances.
