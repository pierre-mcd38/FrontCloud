# ✅ À FAIRE MAINTENANT

## 🎯 Vous avez 2 projets prêts

### 📁 Backend
**Dossier:** `C:\Users\pierr\Desktop\EPSI\M1\Dev Cloud\project`
**Status:** ✅ Prêt pour Cloud

### 📁 Frontend  
**Dossier:** `C:\Users\pierr\Desktop\EPSI\M1\Dev Cloud\games-frontend`
**Status:** ✅ Prêt pour Cloud

---

## 📝 Checklist rapide

### Avant de commencer
- [ ] Vous avoir un Google Cloud Project ID
- [ ] `gcloud` CLI installé sur votre machine
- [ ] Vous avez fait `gcloud auth login`

### Pour tester en local (optionnel)
- [ ] Backend: `npm start` (terminal 1)
- [ ] Frontend: `npm run dev` (terminal 2)
- [ ] Ouvrir http://localhost:5173
- [ ] Créer/modifier/supprimer un jeu

### Pour déployer sur Google Cloud
- [ ] Backend: `gcloud run deploy games-backend --source . --region europe-west1 --allow-unauthenticated`
- [ ] Copier l'URL du backend (ex: `https://games-backend-xxxxx.run.app`)
- [ ] Frontend: Éditer `.env.production` avec l'URL
- [ ] Frontend: `gcloud run deploy games-frontend --source . --region europe-west1 --allow-unauthenticated`
- [ ] Copier l'URL du frontend (ex: `https://games-frontend-xxxxx.run.app`)
- [ ] Backend: Éditer `.env.production` avec l'URL du frontend
- [ ] Backend: `git push` (auto-redeploy)
- [ ] Tester l'interface sur le cloud

---

## 🚀 Commandes à exécuter (dans l'ordre)

### Étape 1: Google Cloud Auth
```bash
gcloud auth login
gcloud config set project YOUR_PROJECT_ID
```

### Étape 2: Deploy Backend
```bash
cd "C:\Users\pierr\Desktop\EPSI\M1\Dev Cloud\project"
gcloud run deploy games-backend --source . --region europe-west1 --allow-unauthenticated
```
⏳ **Attendre 2-3 minutes**

**NOTER L'URL:** `https://games-backend-xxxxx.run.app`

### Étape 3: Update Frontend + Deploy
```bash
cd "C:\Users\pierr\Desktop\EPSI\M1\Dev Cloud\games-frontend"

# Éditer .env.production
# Remplacer games-backend-xxxxx.run.app par votre URL

gcloud run deploy games-frontend --source . --region europe-west1 --allow-unauthenticated
```
⏳ **Attendre 2-3 minutes**

**NOTER L'URL:** `https://games-frontend-xxxxx.run.app`

### Étape 4: Update Backend CORS + Redeploy
```bash
cd "C:\Users\pierr\Desktop\EPSI\M1\Dev Cloud\project"

# Éditer .env.production
# Ajouter: FRONTEND_URL=https://games-frontend-xxxxx.run.app

git add .
git commit -m "Update CORS for production"
git push
```
⏳ **Cloud Build redéploie automatiquement (~1-2 minutes)**

### Étape 5: Test
Ouvrir dans le navigateur:
```
https://games-frontend-xxxxx.run.app
```

Tester:
- ✅ Créer un jeu
- ✅ Voir la liste
- ✅ Modifier
- ✅ Supprimer

---

## 📊 Résumé

| Service | Port Local | URL Cloud |
|---------|-----------|-----------|
| Frontend | `:5173` | `https://games-frontend-xxxxx.run.app` |
| Backend | `:3000` | `https://games-backend-xxxxx.run.app` |
| API | `/games` | `/games` |
| Swagger | `/api-docs` | `/api-docs` |

---

## 🆘 Si vous êtes perdu

**Je veux just copier-coller des commandes**
→ Lisez [SIMPLE.md](./SIMPLE.md)

**Je veux comprendre comment ça marche**
→ Lisez [DIAGRAMS.md](./DIAGRAMS.md)

**J'ai une erreur**
→ Consultez [GUIDE_COMPLET.md](./GUIDE_COMPLET.md) section "Troubleshooting"

**Je dois configurer quelque chose**
→ Consultez [CONFIG_REFERENCE.md](./CONFIG_REFERENCE.md)

---

## 📚 Important: Les fichiers à modifier

### ⭐ `.env.production` du FRONTEND
```
Avant:
VITE_API_URL=https://my-nest-app-928838177334.europe-west1.run.app/games

Après déploiement du backend:
VITE_API_URL=https://games-backend-xxxxx.run.app/games
```

### ⭐ `.env.production` du BACKEND
```
Avant:
FRONTEND_URL=https://games-frontend-xxxxx.europe-west1.run.app

Après déploiement du frontend:
FRONTEND_URL=https://games-frontend-xxxxx.run.app
```

---

## ⚡ Time Estimate

| Phase | Durée | Actions |
|-------|-------|---------|
| Préparation | 5 min | npm install, vérifier gcloud |
| Test local (optionnel) | 10 min | Démarrer 2 terminaux, tester CRUD |
| Deploy backend | 5 min | gcloud run deploy + attendre |
| Deploy frontend | 5 min | gcloud run deploy + attendre |
| Config CORS | 2 min | Éditer .env.production |
| Redeploy backend | 3 min | git push + attendre |
| Test cloud | 5 min | Ouvrir URL, tester CRUD |
| **TOTAL** | **~35 min** | ✅ Production Ready! |

---

## 🎉 Après le déploiement

Votre infrastructure est prête pour:
- ✅ Scalabilité automatique
- ✅ Logs en temps réel
- ✅ CI/CD automatique (git push → redeploy)
- ✅ Monitoring et alertes
- ✅ Domaine personnalisé (optionnel)
- ✅ Authentification (ajoutable)
- ✅ Base de données (ajoutable)

---

**Bon déploiement! 🚀**
