#!/bin/bash

set -e

echo "🚀 Starting CI/CD Deployment from Cloud Shell..."

# =====================================================
# CONFIGURATION (UPDATE THESE)
# =====================================================


#!/bin/bash

set -e

echo "🚀 Starting CI/CD Deployment from Cloud Shell..."

# =====================================================
# CONFIGURATION (UPDATE THESE)
# =====================================================

GIT_REPO="https://github.com/Sonalip-22/Kharido-becho.git"
IMAGE_NAME="sonalipawar22/kharidobecho"
APP_NAME="myapp"                   # <-- FIX: Container name added

DOCKER_USER="sonalipawar22"
DOCKER_PASS="Harshu@2024"  # <-- DO NOT store real password here


# =====================================================
# CLONE REPO
# =====================================================

echo "📁 Cloning GitHub repository..."
rm -rf Kharido-becho
git clone -b main $GIT_REPO
cd Kharido-becho

# =====================================================
# BUILD PROJECT
# =====================================================

echo "🔨 Building project using Maven..."
mvn clean package -DskipTests

# =====================================================
# DOCKER IMAGE BUILD
# =====================================================

BUILD_NUMBER=$(date +%s)

echo "🐳 Building Docker image..."
docker build -t ${IMAGE_NAME}:${BUILD_NUMBER} .
docker tag ${IMAGE_NAME}:${BUILD_NUMBER} ${IMAGE_NAME}:latest

# =====================================================
# PUSH TO DOCKER HUB
# =====================================================

echo "🔐 Logging into Docker Hub..."

#!/bin/bash

set -e

echo "🚀 Starting CI/CD Deployment from Cloud Shell..."

# =====================================================
# CONFIGURATION (UPDATE THESE)
# =====================================================

GIT_REPO="https://github.com/Sonalip-22/Kharido-becho.git"
IMAGE_NAME="sonalipawar22/kharidobecho"
APP_NAME="myapp"                   # <-- FIX: Container name added

DOCKER_USER="sonalipawar22"
DOCKER_PASS="Harshu@2024"  # <-- DO NOT store real password here


# =====================================================
# CLONE REPO
# =====================================================

echo "📁 Cloning GitHub repository..."
rm -rf Kharido-becho
git clone -b main $GIT_REPO
cd Kharido-becho

# =====================================================
# BUILD PROJECT
# =====================================================

echo "🔨 Building project using Maven..."
mvn clean package -DskipTests

# =====================================================
# DOCKER IMAGE BUILD
# =====================================================

BUILD_NUMBER=$(date +%s)

echo "🐳 Building Docker image..."
docker build -t ${IMAGE_NAME}:${BUILD_NUMBER} .
docker tag ${IMAGE_NAME}:${BUILD_NUMBER} ${IMAGE_NAME}:latest

# =====================================================
# PUSH TO DOCKER HUB
# =====================================================

echo "🔐 Logging into Docker Hub..."
echo "$DOCKER_PASS" | docker login -u "$DOCKER_USER" --password-stdin

echo "📤 Pushing images..."
docker push ${IMAGE_NAME}:${BUILD_NUMBER}
docker push ${IMAGE_NAME}:latest

# =====================================================
# DEPLOY ON EC2 (LOCAL EXECUTION)
# =====================================================

echo "🚀 Deploying Docker container..."

echo "🛑 Stopping old container..."
docker rm -f "${APP_NAME}" || true

echo "📥 Pulling latest image..."
docker pull ${IMAGE_NAME}:latest

echo "🚀 Starting new container..."
docker run -d \
    --name "${APP_NAME}" \
    -p 8081:8080 \
    ${IMAGE_NAME}:latest

echo " Deployment complete!"
echo " App running on: http://YOUR-EC2-PUBLIC-IP:8081"