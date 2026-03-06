#!/bin/bash

# Script de déploiement rapide du frontend sur Google Cloud

PROJECT_ID="votre-project-id"
REGION="europe-west1"
SERVICE_NAME="games-frontend"
BACKEND_URL="https://my-nest-app-928838177334.europe-west1.run.app"

echo "🚀 Déploiement du frontend Games CRUD sur Google Cloud"
echo "=========================================="
echo ""

# Vérifier que gcloud est installé
if ! command -v gcloud &> /dev/null; then
    echo "❌ gcloud CLI n'est pas installé"
    exit 1
fi

# Définir le PROJECT_ID
gcloud config set project $PROJECT_ID

echo "📦 Build et push de l'image Docker..."
docker build -t eu.gcr.io/$PROJECT_ID/$SERVICE_NAME:latest .
docker push eu.gcr.io/$PROJECT_ID/$SERVICE_NAME:latest

echo ""
echo "🚀 Déploiement sur Cloud Run..."
gcloud run deploy $SERVICE_NAME \
  --image eu.gcr.io/$PROJECT_ID/$SERVICE_NAME:latest \
  --region $REGION \
  --platform managed \
  --allow-unauthenticated \
  --port 3001 \
  --set-env-vars VITE_API_URL=$BACKEND_URL/games \
  --memory 512Mi \
  --cpu 1

echo ""
echo "✅ Déploiement terminé!"
echo ""

# Récupérer l'URL du service
SERVICE_URL=$(gcloud run services describe $SERVICE_NAME --platform managed --region $REGION --format='value(status.url)')
echo "🌐 Frontend disponible sur: $SERVICE_URL"
echo ""
echo "📝 N'oubliez pas de mettre à jour FRONTEND_URL dans le backend:"
echo "   FRONTEND_URL=$SERVICE_URL"
echo ""
