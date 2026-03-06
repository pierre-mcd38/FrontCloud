# 🚀 Guide Déploiement Google Cloud - Frontend + Backend

## 📋 Prérequis

- Google Cloud Project créé
- `gcloud` CLI installé et configuré
- Docker installé
- 2 dépôts Git séparés (un pour le backend, un pour le frontend)

---

## 🏗️ Architecture

```
User → https://games-frontend-xxxxx.run.app (Frontend Cloud Run)
            ↓ (API calls)
       https://my-nest-app-928838177334.europe-west1.run.app (Backend Cloud Run)
            ↓
       Database / Services
```

---

## 1️⃣ BACKEND (déjà en production)

**L'URL actuelle:** `https://my-nest-app-928838177334.europe-west1.run.app`

### Mettre à jour le CORS pour le frontend

Après que le frontend soit déployé, récupérez son URL et mettez à jour le backend :

```bash
# Dans project/.env.production
FRONTEND_URL=https://games-frontend-xxxxx.europe-west1.run.app
```

Puis redéployez le backend :

```bash
cd project
git push  # Push vers votre dépôt backend
# Cloud Build va reconstruire automatiquement
```

---

## 2️⃣ FRONTEND - Premier déploiement

### Étape 1: Initialiser Cloud Build pour le frontend

```bash
cd games-frontend
git init
git add .
git commit -m "Initial frontend deployment"
git remote add origin https://github.com/VOTRE_USERNAME/games-frontend.git
git push -u origin main
```

### Étape 2: Connecter le dépôt à Cloud Build

```bash
gcloud builds connect --repository-name=games-frontend \
  --repository-owner=VOTRE_USERNAME \
  --branch-pattern="^main$" \
  --build-config="cloudbuild.yaml" \
  --region=europe-west1
```

### Étape 3: Déclencher le build manuellement (optionnel)

```bash
gcloud builds submit --config=cloudbuild.yaml \
  --substitutions=_FRONTEND_URL="https://games-frontend-xxxxx.europe-west1.run.app"
```

### Étape 4: Vérifier le déploiement

```bash
gcloud run services list --platform managed --region europe-west1
```

Cherchez `games-frontend` dans la liste et notez son URL.

---

## 🔄 Après déploiement du frontend

### Mettre à jour CORS du backend

Une fois le frontend déployé, vous aurez une URL comme :
`https://games-frontend-xxxxx.europe-west1.run.app`

**Mettez à jour le backend:**

1. Modifiez `project/.env.production`
2. Mettez à jour la valeur `FRONTEND_URL`
3. Committez et poussez
4. Cloud Build du backend va redéployer automatiquement

---

## 🧪 Tester la communication

### En local (avant déploiement)

Terminal 1 - Backend:
```bash
cd project
npm start
# http://localhost:3000/games
```

Terminal 2 - Frontend:
```bash
cd games-frontend
npm run dev
# http://localhost:5173
```

### En production (après déploiement)

Accédez à l'URL du frontend Cloud Run et testez les opérations CRUD.

---

## 📊 URLs de référence

| Service | Local Dev | Cloud Run |
|---------|-----------|-----------|
| Backend | http://localhost:3000 | https://my-nest-app-928838177334.europe-west1.run.app |
| Frontend | http://localhost:5173 | https://games-frontend-xxxxx.europe-west1.run.app |
| Swagger | http://localhost:3000/api-docs | https://my-nest-app-928838177334.europe-west1.run.app/api-docs |

---

## 🔧 Variables d'environnement

### Frontend (games-frontend/.env.production)
```env
VITE_API_URL=https://my-nest-app-928838177334.europe-west1.run.app/games
```

### Backend (project/.env.production)
```env
FRONTEND_URL=https://games-frontend-xxxxx.europe-west1.run.app
```

---

## ❌ Troubleshooting

**Erreur: "CORS error"**
- Vérifiez que `FRONTEND_URL` match exactement l'URL du frontend
- Redéployez le backend avec la bonne URL

**Erreur: "Frontend ne peut pas appeler l'API"**
- Assurez-vous que `VITE_API_URL` est correct
- Vérifiez que le port 3001 est bien exposé

**Cloud Build échoue**
- Vérifiez les logs: `gcloud builds log --stream`
- Vérifiez que les permissions Docker sont correctes

---

## 📝 Commandes utiles

```bash
# Voir les déploiements en cours
gcloud builds list

# Voir les logs d'un build
gcloud builds log BUILD_ID --stream

# Voir tous les services Cloud Run
gcloud run services list --platform managed

# Voir les logs d'un service
gcloud run services describe games-frontend --platform managed --region europe-west1

# Redéployer manuellement
gcloud run deploy games-frontend --image eu.gcr.io/PROJECT_ID/games-frontend:latest
```

---

## ✅ Checklist final

- [ ] Backend déployé et accessible
- [ ] Frontend déployé et accessible
- [ ] CORS configuré dans les deux directions
- [ ] URLs d'API correctes dans le frontend
- [ ] Swagger accessible sur `/api-docs`
- [ ] CRUD fonctionne complètement (créer, lire, modifier, supprimer)
