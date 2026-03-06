#!/usr/bin/env bash

# ⚡ SCRIPT COMPLET DE TEST LOCAL + DEPLOYMENT CLOUD ⚡

set -e

PROJECT_ID="YOUR_PROJECT_ID"
BACKEND_REGION="europe-west1"
FRONTEND_REGION="europe-west1"

# Couleurs pour les logs
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

print_step() {
    echo -e "${YELLOW}===> $1${NC}"
}

print_success() {
    echo -e "${GREEN}✅ $1${NC}"
}

print_error() {
    echo -e "${RED}❌ $1${NC}"
}

# ============================================================================
# PHASE 1: TEST LOCAL
# ============================================================================

echo ""
echo -e "${YELLOW}========================================${NC}"
echo -e "${YELLOW}   PHASE 1: TEST LOCAL${NC}"
echo -e "${YELLOW}========================================${NC}"

read -p "Voulez-vous tester en local? (y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    print_step "Démarrage du backend..."
    cd "./project"
    npm install
    npm start &
    BACKEND_PID=$!
    sleep 5
    print_success "Backend lancé (PID: $BACKEND_PID)"
    
    print_step "Démarrage du frontend..."
    cd "../games-frontend"
    npm install
    npm run dev &
    FRONTEND_PID=$!
    sleep 5
    print_success "Frontend lancé (PID: $FRONTEND_PID)"
    
    echo ""
    echo -e "${GREEN}🎮 Interface disponible sur: http://localhost:5173${NC}"
    echo -e "${GREEN}📡 API disponible sur: http://localhost:3000/games${NC}"
    echo -e "${GREEN}📚 Swagger disponible sur: http://localhost:3000/api-docs${NC}"
    echo ""
    read -p "Appuyez sur ENTER après avoir testé..."
    
    # Arrêter les processus
    kill $BACKEND_PID $FRONTEND_PID
    wait $BACKEND_PID $FRONTEND_PID 2>/dev/null
    print_success "Services arrêtés"
fi

# ============================================================================
# PHASE 2: DEPLOYMENT CLOUD
# ============================================================================

echo ""
echo -e "${YELLOW}========================================${NC}"
echo -e "${YELLOW}   PHASE 2: DEPLOYMENT CLOUD${NC}"
echo -e "${YELLOW}========================================${NC}"

read -p "Voulez-vous déployer sur Google Cloud? (y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    
    read -p "Entrez votre Google Cloud PROJECT_ID: " PROJECT_ID
    
    print_step "Configuration gcloud..."
    gcloud config set project $PROJECT_ID
    gcloud auth login
    
    # ====== BACKEND DEPLOYMENT ======
    print_step "Déploiement du BACKEND..."
    cd "./project"
    git add .
    git commit -m "Backend deployment to Cloud Run" || true
    git push origin main
    
    gcloud run deploy games-backend \
        --source . \
        --region $BACKEND_REGION \
        --platform managed \
        --allow-unauthenticated \
        --memory 512Mi
    
    BACKEND_URL=$(gcloud run services describe games-backend \
        --region $BACKEND_REGION \
        --platform managed \
        --format='value(status.url)')
    
    print_success "Backend déployé: $BACKEND_URL"
    
    # ====== FRONTEND DEPLOYMENT ======
    print_step "Mise à jour de la config frontend..."
    cd "../games-frontend"
    
    # Mettre à jour .env.production
    echo "VITE_API_URL=$BACKEND_URL/games" > .env.production
    
    git add .env.production
    git commit -m "Update backend URL for production: $BACKEND_URL" || true
    git push origin main
    
    print_step "Déploiement du FRONTEND..."
    gcloud run deploy games-frontend \
        --source . \
        --region $FRONTEND_REGION \
        --platform managed \
        --allow-unauthenticated \
        --memory 512Mi
    
    FRONTEND_URL=$(gcloud run services describe games-frontend \
        --region $FRONTEND_REGION \
        --platform managed \
        --format='value(status.url)')
    
    print_success "Frontend déployé: $FRONTEND_URL"
    
    # ====== CONFIGURE CORS ======
    print_step "Configuration CORS du backend..."
    cd "../project"
    
    # Mettre à jour .env.production
    echo "FRONTEND_URL=$FRONTEND_URL" > .env.production
    
    git add .env.production
    git commit -m "Add frontend CORS origin: $FRONTEND_URL" || true
    git push origin main
    
    print_success "CORS du backend configuré"
    
    # ====== RESULTS ======
    echo ""
    echo -e "${GREEN}========================================${NC}"
    echo -e "${GREEN}   ✅ DEPLOYMENT TERMINÉ${NC}"
    echo -e "${GREEN}========================================${NC}"
    echo ""
    echo "🌐 Frontend (à ouvrir dans le navigateur):"
    echo -e "${GREEN}   $FRONTEND_URL${NC}"
    echo ""
    echo "📡 Backend API:"
    echo -e "${GREEN}   $BACKEND_URL/games${NC}"
    echo ""
    echo "📚 Swagger:"
    echo -e "${GREEN}   $BACKEND_URL/api-docs${NC}"
    echo ""
fi

# ============================================================================
# PHASE 3: TEST CLOUD
# ============================================================================

echo ""
echo -e "${YELLOW}========================================${NC}"
echo -e "${YELLOW}   PHASE 3: TEST CLOUD${NC}"
echo -e "${YELLOW}========================================${NC}"

read -p "Ouvrir l'interface frontend dans le navigateur? (y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    if command -v xdg-open &> /dev/null; then
        xdg-open "$FRONTEND_URL"
    elif command -v open &> /dev/null; then
        open "$FRONTEND_URL"
    else
        echo "Ouvrez manuellement: $FRONTEND_URL"
    fi
fi

echo ""
print_success "Script terminé!"
