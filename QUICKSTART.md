# ⚡ Quick Start - Frontend sur Google Cloud

## 🎯 Objectif
- Backend déjà en production: `https://my-nest-app-928838177334.europe-west1.run.app`
- Déployer le frontend sur Cloud Run pour qu'ils communiquent

## 🚀 3 options de déploiement

### Option 1: Déploiement via le script (Recommandé)
```bash
cd games-frontend
bash deploy-gcp.sh
```

### Option 2: Déploiement manuel avec gcloud
```bash
cd games-frontend

# Remplacez PROJECT_ID par votre ID Google Cloud
gcloud run deploy games-frontend \
  --source . \
  --region europe-west1 \
  --allow-unauthenticated \
  --set-env-vars VITE_API_URL=https://my-nest-app-928838177334.europe-west1.run.app/games
```

### Option 3: Via Git + Cloud Build automatique
```bash
# Pousser vers GitHub/GitLab
git push origin main

# Cloud Build va automatiquement déployer 
# (si connecté via "gcloud builds connect")
```

---

## 📝 Configuration requise avant déploiement

### 1. Fichier à vérifier: `.env.production`
```env
VITE_API_URL=https://my-nest-app-928838177334.europe-west1.run.app/games
```

### 2. Backend CORS déjà configuré ✅
Le backend accepte tous les domaines `.run.app` grâce à la nouvelle configuration.

---

## ✅ Après le déploiement

1. **Récupérer l'URL du frontend** (ex: `https://games-frontend-xxxxx.run.app`)
2. **Mettre à jour CORS du backend:**
   - Modifiez `project/.env.production`
   - `FRONTEND_URL=https://games-frontend-xxxxx.run.app`
   - Re-déployez le backend
3. **Tester:** Accédez au frontend et testez le CRUD

---

## 🔗 URLs après déploiement

| Ressource | URL |
|-----------|-----|
| Frontend | https://games-frontend-xxxxx.run.app |
| Backend API | https://my-nest-app-928838177334.europe-west1.run.app/games |
| Swagger Backend | https://my-nest-app-928838177334.europe-west1.run.app/api-docs |

---

## 🆘 Que faire si ça ne marche pas?

**Erreur CORS?**
```bash
# Vérifiez que le backend contient la bonne FRONTEND_URL
gcloud run services describe my-nest-app --region europe-west1 --platform managed
```

**API non accessible?**
```bash
# Vérifiez VITE_API_URL dans le frontend
# Doit exactement matcher l'URL du backend + /games
```

**Build échoue?**
```bash
# Voyez les logs
gcloud builds log --stream
```

---

## 📚 Documentation complète
Voir [DEPLOYMENT.md](./DEPLOYMENT.md)
