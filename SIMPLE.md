# 🎯 GUIDE ULTRA-SIMPLE

Copier-coller les commandes dans l'ordre.

---

## 🧪 PHASE 1: TEST LOCAL (Facultatif)

### Terminal 1: Backend
```bash
cd "C:\Users\pierr\Desktop\EPSI\M1\Dev Cloud\project"
npm install
npm start
```

**Résultat attendu:**
```
Application is running on: http://0.0.0.0:3000
```

### Terminal 2: Frontend
```bash
cd "C:\Users\pierr\Desktop\EPSI\M1\Dev Cloud\games-frontend"
npm install
npm run dev
```

**Résultat attendu:**
```
➜  Local:   http://localhost:5173/
```

### Tester:
- Ouvrir http://localhost:5173
- Créer un jeu (titre, genre, plateforme, année)
- Si ça marche → Prêt pour le cloud!

---

## ☁️ PHASE 2: DEPLOYMENT CLOUD

### Étape 1: Authentification Google Cloud

```bash
gcloud auth login
gcloud config set project YOUR_PROJECT_ID
```

**Remplacer `YOUR_PROJECT_ID` par votre vrai ID**

### Étape 2: Déployer le BACKEND

```bash
cd "C:\Users\pierr\Desktop\EPSI\M1\Dev Cloud\project"

gcloud run deploy games-backend ^
  --source . ^
  --region europe-west1 ^
  --platform managed ^
  --allow-unauthenticated ^
  --memory 512Mi
```

⏳ **Attendre la fin (2-3 minutes)**

**Récupérer l'URL:**
```bash
gcloud run services describe games-backend --region europe-west1 --platform managed --format='value(status.url)'
```

**Copier l'URL** (ex: `https://games-backend-xxxxx.run.app`)

---

### Étape 3: Mettre à jour FRONTEND avec l'URL du backend

```bash
cd "C:\Users\pierr\Desktop\EPSI\M1\Dev Cloud\games-frontend"
```

**Éditer `.env.production`:**
```
VITE_API_URL=https://games-backend-xxxxx.run.app/games
```

**Remplacer `games-backend-xxxxx.run.app` par L'URL QUE VOUS AVEZ COPIÉE**

---

### Étape 4: Déployer le FRONTEND

```bash
gcloud run deploy games-frontend ^
  --source . ^
  --region europe-west1 ^
  --platform managed ^
  --allow-unauthenticated ^
  --memory 512Mi
```

⏳ **Attendre la fin (2-3 minutes)**

**Récupérer l'URL:**
```bash
gcloud run services describe games-frontend --region europe-west1 --platform managed --format='value(status.url)'
```

**Copier l'URL** (ex: `https://games-frontend-xxxxx.run.app`)

---

### Étape 5: Configurer CORS du backend

```bash
cd "C:\Users\pierr\Desktop\EPSI\M1\Dev Cloud\project"
```

**Éditer `.env.production`:**
```
FRONTEND_URL=https://games-frontend-xxxxx.run.app
```

**Remplacer par L'URL DU FRONTEND QUE VOUS AVEZ COPIÉE**

**Redéployer le backend:**
```bash
git add .
git commit -m "Update CORS for frontend"
git push
```

⏳ **Cloud Build va redéployer automatiquement (1-2 minutes)**

---

## 🧪 PHASE 3: TEST CLOUD

### Ouvrir l'interface:
```
https://games-frontend-xxxxx.run.app
```

### Tester le CRUD:
1. ✅ Créer un jeu
2. ✅ Voir la liste
3. ✅ Modifier un jeu
4. ✅ Supprimer un jeu

---

## 📊 Résumé

| Étape | Commande | Résultat |
|-------|----------|----------|
| 1 | `gcloud auth login` | Authentification |
| 2 | Deploy backend | `https://games-backend-xxxxx.run.app` |
| 3 | Update frontend `.env.production` | Config avec URL backend |
| 4 | Deploy frontend | `https://games-frontend-xxxxx.run.app` |
| 5 | Update backend `.env.production` | CORS configuré |
| 6 | Redeploy backend | Prêt! |

---

## ✨ Résultat final

**Frontend:** https://games-frontend-xxxxx.run.app  
**Backend:** https://games-backend-xxxxx.run.app  
**API communicante:** ✅

---

## 🆘 Problèmes courants

| Problème | Solution |
|----------|----------|
| "CORS error" | Vérifier `.env.production` du backend (FRONTEND_URL correcte) |
| "API 404" | Vérifier `.env.production` du frontend (`/games` à la fin de l'URL) |
| Build échoue | `gcloud builds log --stream` pour voir les détails |
| Can't login | `gcloud auth login` puis `gcloud config set project YOUR_ID` |

**Plus d'info:** voir `GUIDE_COMPLET.md`
