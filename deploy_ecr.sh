#!/usr/bin/env bash
set -e

# Configuracion basica
AWS_REGION="us-east-2"
AWS_ACCOUNT_ID="802655955683"
ECR_REPO_NAME="so-mle-lambda-final-fastapi"

IMAGE_NAME="${ECR_REPO_NAME}"
IMAGE_TAG="latest"

# 0. Hacer login en ECR
echo "Haciendo login en ECR..."
aws ecr get-login-password --region "${AWS_REGION}" \
  | docker login --username AWS --password-stdin "${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com"

# 1. Construir y subir la imagen a ECR en formato compatible con Lambda
echo "Construyendo y subiendo la imagen para Lambda..."
docker buildx build \
  --platform linux/amd64 \
  --provenance=false \
  -t ${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com/${ECR_REPO_NAME}:${IMAGE_TAG} \
  --push .

# 2. Mostrar la URI final de la imagen
ECR_IMAGE_URI="${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com/${ECR_REPO_NAME}:${IMAGE_TAG}"
echo "Imagen publicada en: ${ECR_IMAGE_URI}"
