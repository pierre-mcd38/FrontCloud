# 🧪 Test Local + 🚀 Déploiement Google Cloud

## 📍 Phase 1: Tester en LOCAL

### Étape 1.1: Vérifier les URLs locales

**Backend** écoute sur:
- API: `http://localhost:3000`
- CRUD Games: `http://localhost:3000/games`
- Swagger: `http://localhost:3000/api-docs`

**Frontend** sur:
- Dev: `http://localhost:5173`

### Étape 1.2: Démarrer le backend

```bash
cd "C:\Users\pierr\Desktop\EPSI\M1\Dev Cloud\project"

# Installation des dépendances
npm install

# Démarrer en mode développement
npm start
```

**Résultat attendu:**
```
Application is running on: http://0.0.0.0:3000
```

**Test rapide:**
```bash
# Dans un autre terminal
curl http://localhost:3000/games
# Devrait retourner: []
```

### Étape 1.3: Démarrer le frontend

```bash
cd "C:\Users\pierr\Desktop\EPSI\M1\Dev Cloud\games-frontend"

# Installation des dépendances
npm install

# Mode développement
npm run dev
```

**Résultat attendu:**
```
VITE v7.3.1  ready in XXX ms
➜  Local:   http://localhost:5173/
```

### Étape 1.4: Tester la communication

1. **Ouvrir l'interface:** http://localhost:5173
2. **Créer un jeu:**
   - Titre: "Elden Ring"
   - Genre: "Action RPG"
   - Plateforme: "PC"
   - Année: 2022
   - Cliquer "➕ Ajouter"

3. **Vérifier Swagger** (optional): http://localhost:3000/api-docs
   - Tester les endpoints manuellement

**Si ça marche:** ✅ Vous êtes prêt pour le cloud !

---

## ☁️ Phase 2: Déploiement sur Google Cloud

### Étape 2.1: Configuration initiale

#### Prérequis:
- Google Cloud account
- `gcloud` CLI installé
- Docker installé
- Project ID Google Cloud

#### Installation gcloud:
```bash
# Si pas encore installé
# https://cloud.google.com/sdk/docs/install

# Vérifier l'installation
gcloud --version
```

### Étape 2.2: S'authentifier avec Google Cloud

```bash
# Authentification
gcloud auth login

# Définir le PROJECT_ID
gcloud config set project YOUR_PROJECT_ID

# Vérifier
gcloud config list
```

### Étape 2.3: Préparer les dépôts Git

#### A) Backend
```bash
cd "C:\Users\pierr\Desktop\EPSI\M1\Dev Cloud\project"

# Si pas déjà pushé
git init
git add .
git commit -m "Backend NestJS - Games CRUD"
git remote add origin https://github.com/YOUR_USERNAME/games-backend.git
git push -u origin main
```

#### B) Frontend
```bash
cd "C:\Users\pierr\Desktop\EPSI\M1\Dev Cloud\games-frontend"

git init
git add .
git commit -m "Frontend React - Games CRUD"
git remote add origin https://github.com/YOUR_USERNAME/games-frontend.git
git push -u origin main
```

### Étape 2.4: Déployer le Backend FIRST

**Pourquoi d'abord le backend?** Vous aurez besoin de son URL pour le frontend.

```bash
cd "C:\Users\pierr\Desktop\EPSI\M1\Dev Cloud\project"

# Déployer sur Cloud Run
gcloud run deploy games-backend \
  --source . \
  --region europe-west1 \
  --platform managed \
  --allow-unauthenticated \
  --memory 512Mi
```

**Attendez la fin du déploiement...**

**Récupérer l'URL du backend:**
```bash
gcloud run services describe games-backend \
  --region europe-west1 \
  --platform managed \
  --format='value(status.url)'
```

**Résultat:** `https://games-backend-xxxxx.europe-west1.run.app`

**Test rapide:**
```bash
curl https://games-backend-xxxxx.europe-west1.run.app/games
# Devrait retourner: []
```

### Étape 2.5: Déployer le Frontend

Maintenant que le backend est déployé, vous avez l'URL réelle.

**Mettre à jour le .env.production du frontend:**

```bash
cd "C:\Users\pierr\Desktop\EPSI\M1\Dev Cloud\games-frontend"
```

**Éditer `.env.production`:**
```env
VITE_API_URL=https://games-backend-xxxxx.europe-west1.run.app/games
```

**Commit et push:**
```bash
git add .env.production
git commit -m "Update backend URL for production"
git push origin main
```

**Déployer sur Cloud Run:**
```bash
gcloud run deploy games-frontend \
  --source . \
  --region europe-west1 \
  --platform managed \
  --allow-unauthenticated \
  --memory 512Mi
```

**Récupérer l'URL du frontend:**
```bash
gcloud run services describe games-frontend \
  --region europe-west1 \
  --platform managed \
  --format='value(status.url)'
```

**Résultat:** `https://games-frontend-xxxxx.europe-west1.run.app`

### Étape 2.6: Configurer CORS du Backend

Maintenant que le frontend est déployé, actualiser le CORS du backend:

**Éditer `project/.env.production`:**
```bash
cd "C:\Users\pierr\Desktop\EPSI\M1\Dev Cloud\project"
```

```env
FRONTEND_URL=https://games-frontend-xxxxx.europe-west1.run.app
```

**Commit et push (redéploie automatiquement):**
```bash
git add .env.production
git commit -m "Add frontend CORS origin for production"
git push origin main
```

**Vérifier le redéploiement:**
```bash
gcloud builds list
# Devrait montrer un nouveau build en cours
```

---

## 🧪 Phase 3: Tester sur le Cloud

### Étape 3.1: Accéder au frontend

Ouvrir dans le navigateur:
```
https://games-frontend-xxxxx.europe-west1.run.app
```

### Étape 3.2: Tester le CRUD complet

1. **Créer un jeu:**
   - Titre: "Baldur's Gate 3"
   - Genre: "RPG"
   - Plateforme: "PC"
   - Année: 2023
   - ✅ Cliquer "Ajouter"

2. **Lire la liste:** Vérifier qu'il apparaît

3. **Modifier le jeu:**
   - ✏️ Cliquer sur le crayon
   - Changer l'année en 2024
   - ✅ Cliquer "Modifier"

4. **Supprimer le jeu:**
   - 🗑️ Cliquer sur la poubelle
   - ✅ Confirmer

### Étape 3.3: Vérifier les logs

```bash
# Logs du frontend
gcloud run services logs read games-frontend --region europe-west1 --limit 50

# Logs du backend
gcloud run services logs read games-backend --region europe-west1 --limit 50
```

---

## 📊 Vue d'ensemble - Avant et Après

### ✅ LOCAL
```
You (PC)
  ├─ Frontend: http://localhost:5173
  ├─ Backend API: http://localhost:3000/games
  └─ Swagger: http://localhost:3000/api-docs
```

### ✅ CLOUD
```
Internet
  └─ Frontend: https://games-frontend-xxxxx.run.app
       └─ API calls to: https://games-backend-xxxxx.run.app/games
```

---

## 🔗 URLs finales à mémoriser

| Service | URL |
|---------|-----|
| Frontend Cloud | https://games-frontend-xxxxx.europe-west1.run.app |
| Backend Cloud | https://games-backend-xxxxx.europe-west1.run.app |
| API CRUD | https://games-backend-xxxxx.europe-west1.run.app/games |
| Swagger Doc | https://games-backend-xxxxx.europe-west1.run.app/api-docs |

---

## ✨ Points clés

✅ **Backend d'abord** - Besoin de l'URL pour configurer le frontend  
✅ **CORS correctement configuré** - Frontend peut appeler le backend  
✅ **Variables d'env** - Différentes entre local et production  
✅ **Logs accessibles** - `gcloud run services logs read ...`  
✅ **Scalabilité automatique** - Cloud Run gère la charge  

---

## 🆘 Troubleshooting

### "CORS error" sur le cloud
```bash
# Vérifier que FRONTEND_URL est correct dans le backend
gcloud run services describe games-backend --region europe-west1 --platform managed

# Redéployer si nécessaire
cd project
git push origin main
```

### "API not found" depuis le frontend
```bash
# Vérifier VITE_API_URL est correct
# Doit être: https://games-backend-xxxxx.europe-west1.run.app/games
```

### Build échoue
```bash
# Voir les logs détaillés
gcloud builds log LATEST --stream
```

### Besoin de voir les logs en temps réel
```bash
gcloud run services logs read games-frontend \
  --region europe-west1 \
  --follow
```

---

## 📋 Checklist Final

- [ ] Backend testé localement ✅
- [ ] Frontend testé localement ✅
- [ ] Backend déployé sur Cloud Run
- [ ] Frontend déployé sur Cloud Run
- [ ] CORS configuré des deux côtés
- [ ] Pouvez créer/lire/modifier/supprimer un jeu sur le cloud
- [ ] Logs visibles dans gcloud
