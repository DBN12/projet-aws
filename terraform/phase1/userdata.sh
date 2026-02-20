#!/bin/bash -xe
# ============================================================
# Ce script s'exécute automatiquement au 1er démarrage de l'EC2
# Il installe et configure tout le nécessaire
# ============================================================

# Mise à jour des paquets système
apt update -y

# Installation des dépendances :
# - nodejs : moteur JavaScript côté serveur
# - npm : gestionnaire de paquets Node.js
# - mysql-server : base de données
# - unzip / wget : outils pour télécharger et décompresser le code
apt install nodejs unzip wget npm mysql-server -y

# Téléchargement du code source de l'application
wget https://aws-tc-largeobjects.s3.us-west-2.amazonaws.com/CUR-TF-200-ACCAP1-1-91571/1-lab-capstone-project-1/code.zip -P /home/ubuntu

# Décompression du code (sans les node_modules pour gagner du temps)
cd /home/ubuntu
unzip code.zip -x "resources/codebase_partner/node_modules/*"

# Installation des dépendances Node.js de l'application
cd resources/codebase_partner
npm install aws aws-sdk

# ---- Configuration de MySQL ----

# Création d'un utilisateur MySQL dédié à l'application
mysql -u root -e "CREATE USER 'nodeapp' IDENTIFIED WITH mysql_native_password BY 'student12'";

# Donner tous les droits à cet utilisateur
mysql -u root -e "GRANT all privileges on *.* to 'nodeapp'@'%';"

# Création de la base de données
mysql -u root -e "CREATE DATABASE STUDENTS;"

# Création de la table des étudiants
mysql -u root -e "USE STUDENTS; CREATE TABLE students(
            id INT NOT NULL AUTO_INCREMENT,
            name VARCHAR(255) NOT NULL,
            address VARCHAR(255) NOT NULL,
            city VARCHAR(255) NOT NULL,
            state VARCHAR(255) NOT NULL,
            email VARCHAR(255) NOT NULL,
            phone VARCHAR(100) NOT NULL,
            PRIMARY KEY ( id ));"

# Permettre à MySQL d'accepter des connexions depuis n'importe quelle IP
# (nécessaire car l'app et la DB sont sur la même machine mais communiquent via IP locale)
sed -i 's/.*bind-address.*/bind-address = 0.0.0.0/' /etc/mysql/mysql.conf.d/mysqld.cnf

# Démarrage automatique de MySQL au boot
systemctl enable mysql
service mysql restart

# ---- Démarrage de l'application ----

# Variables d'environnement : indiquent à l'app comment se connecter à la DB
export APP_DB_HOST=$(curl http://169.254.169.254/latest/meta-data/local-ipv4)  # IP privée de l'instance
export APP_DB_USER=nodeapp
export APP_DB_PASSWORD=student12
export APP_DB_NAME=STUDENTS
export APP_PORT=80

# Lancement de l'application en arrière-plan
npm start &

# Script de démarrage automatique (pour que l'app redémarre après un reboot)
echo '#!/bin/bash -xe
cd /home/ubuntu/resources/codebase_partner
export APP_DB_HOST=$(curl http://169.254.169.254/latest/meta-data/local-ipv4)
export APP_DB_USER=nodeapp
export APP_DB_PASSWORD=student12
export APP_DB_NAME=STUDENTS
export APP_PORT=80
npm start' > /etc/rc.local
chmod +x /etc/rc.local
