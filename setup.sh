.#!/bin/bash
set -e

echo "===== Updating System ====="
sudo apt update -y
sudo apt upgrade -y

echo "===== Installing Basic Tools ====="
sudo apt install -y git curl wget apt-transport-https ca-certificates gnupg software-properties-common

# -----------------------------------
# INSTALL JAVA 17
# -----------------------------------
echo "===== Installing Java 17 ====="
sudo apt install -y openjdk-17-jdk

# -----------------------------------
# INSTALL MAVEN
# -----------------------------------
echo "===== Installing Maven ====="
sudo apt install -y maven

# -----------------------------------
# INSTALL DOCKER (Correct for Ubuntu 24.04)
# -----------------------------------
echo "===== Installing Docker ====="

sudo install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg

echo \
"deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] \
https://download.docker.com/linux/ubuntu noble stable" | \
sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

sudo apt update -y
sudo apt install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

echo "===== Adding user to Docker group ====="
sudo usermod -aG docker $USER
sudo systemctl enable docker
sudo systemctl start docker

# -----------------------------------
# INSTALL JENKINS (Correct method for Ubuntu 24.04)
# -----------------------------------
echo "===== Installing Jenkins ====="

curl -fsSL https://pkg.jenkins.io/debian/jenkins.io.key | sudo tee \
  /usr/share/keyrings/jenkins-keyring.asc > /dev/null

echo "deb [signed-by=/usr/share/keyrings/jenkins-keyring.asc] \
https://pkg.jenkins.io/debian binary/" | \
sudo tee /etc/apt/sources.list.d/jenkins.list > /dev/null

sudo apt update -y
sudo apt install -y fontconfig openjdk-17-jre jenkins

sudo systemctl enable jenkins
sudo systemctl start jenkins

# -----------------------------------
# INSTALL MYSQL 8.0
# -----------------------------------
echo "===== Installing MySQL 8.0 ====="
sudo apt install -y mysql-server

sudo systemctl enable mysql
sudo systemctl start mysql

echo "===== Setup Complete ====="
echo "Jenkins running on: http://YOUR-EC2-PUBLIC-IP:8080"
echo "Get initial password:"
echo "sudo cat /var/lib/jenkins/secrets/initialAdminPassword"