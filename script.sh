#Install MySQL Client
sudo dnf update -y
sudo dnf install mariadb105 -y
mysql -h "aurora-endpoint" \
      -P 3306 \
      -u admin \
      -p

mysql --version

#Install NodeJS 22.x
sudo yum update -y
sudo yum remove -y nodejs
sudo dnf install -y nodejs22
node -v   # Nên ra v22.x.x
npm -v

#Install Artillery
sudo npm install -g artillery@latest
artillery run load-test.yml