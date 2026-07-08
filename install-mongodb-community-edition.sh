#!/bin/bash

sudo apt install gnupg curl

curl -fsSL https://pgp.mongodb.com/server-8.0.asc | \
   sudo gpg -o /usr/share/keyrings/mongodb-server-8.0.gpg \
   --dearmor

echo "deb [ arch=amd64,arm64 signed-by=/usr/share/keyrings/mongodb-server-8.0.gpg ] https://repo.mongodb.org/apt/ubuntu noble/mongodb-org/8.3 multiverse" | sudo tee /etc/apt/sources.list.d/mongodb-org-8.3.list

sudo apt update

echo "installation mongodb..."
sudo apt install -y mongodb-org
echo "lancement de mongodb..."
sudo systemctl start mongod
echo "verification du status de mongodb..."
sudo systemctl status mongod
sudo systemctl enable mongod

