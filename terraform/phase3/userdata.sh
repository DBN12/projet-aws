#!/bin/bash -xe
apt update -y
apt install nodejs unzip wget npm mysql-client awscli python3 -y

wget https://aws-tc-largeobjects.s3.us-west-2.amazonaws.com/CUR-TF-200-ACCAP1-1-91571/1-lab-capstone-project-1/code.zip -P /home/ubuntu
cd /home/ubuntu
unzip code.zip -x "resources/codebase_partner/node_modules/*"
cd resources/codebase_partner
npm install aws aws-sdk

SECRET=$(aws secretsmanager get-secret-value \
  --secret-id Mydbsecret \
  --region us-east-1 \
  --query SecretString \
  --output text)

export APP_DB_HOST=$(echo $SECRET | python3 -c "import sys,json; print(json.load(sys.stdin)['host'])")
export APP_DB_USER=$(echo $SECRET | python3 -c "import sys,json; print(json.load(sys.stdin)['user'])")
export APP_DB_PASSWORD=$(echo $SECRET | python3 -c "import sys,json; print(json.load(sys.stdin)['password'])")
export APP_DB_NAME=$(echo $SECRET | python3 -c "import sys,json; print(json.load(sys.stdin)['db'])")
export APP_PORT=80

npm start &

cat > /etc/rc.local << 'RCEOF'
#!/bin/bash -xe
cd /home/ubuntu/resources/codebase_partner

SECRET=$(aws secretsmanager get-secret-value \
  --secret-id Mydbsecret \
  --region us-east-1 \
  --query SecretString \
  --output text)

export APP_DB_HOST=$(echo $SECRET | python3 -c "import sys,json; print(json.load(sys.stdin)['host'])")
export APP_DB_USER=$(echo $SECRET | python3 -c "import sys,json; print(json.load(sys.stdin)['user'])")
export APP_DB_PASSWORD=$(echo $SECRET | python3 -c "import sys,json; print(json.load(sys.stdin)['password'])")
export APP_DB_NAME=$(echo $SECRET | python3 -c "import sys,json; print(json.load(sys.stdin)['db'])")
export APP_PORT=80

npm start
RCEOF

chmod +x /etc/rc.local
