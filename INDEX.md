# 📚 INDEX - Guides Complets

## 🎯 Commencez ici!

### ⭐ [SIMPLE.md](./SIMPLE.md) - Commandes rapides
Copier-coller les commandes pour tester en local et déployer sur Google Cloud

---

## 📖 Tous les guides

### 🧪 Pour tester localement
- [SIMPLE.md - Étape 1: Test Local](./SIMPLE.md#-phase-1-test-local-facultatif)
- [GUIDE_COMPLET.md - Phase 1](./GUIDE_COMPLET.md#-phase-1-tester-en-local)

### ☁️ Pour déployer sur Google Cloud
- [SIMPLE.md - Étapes 2-3](./SIMPLE.md#-phase-2-deployment-cloud)
- [GUIDE_COMPLET.md - Phase 2 & 3](./GUIDE_COMPLET.md#-phase-2-déploiement-sur-google-cloud)

### 📊 Pour comprendre l'architecture
- [DIAGRAMS.md](./DIAGRAMS.md) - Visualisations ASCII
- [ARCHITECTURE.md](./ARCHITECTURE.md) - Détails techniques

### 🔍 Pour déboguer/configurer
- [CONFIG_REFERENCE.md](./CONFIG_REFERENCE.md) - Explication de tous les fichiers
- [DEPLOYMENT.md](./DEPLOYMENT.md) - Guide avancé

### ⚡ Pour commencer rapidement
- [QUICKSTART.md](./QUICKSTART.md) - Version courte

---

## 🎯 Roadmap

```
1️⃣ Lire SIMPLE.md
   ↓
2️⃣ Tester en LOCAL
   ├─ Terminal: npm start (backend)
   ├─ Terminal: npm run dev (frontend)
   └─ Ouvrir http://localhost:5173
   ↓
3️⃣ Déployer BACKEND
   └─ gcloud run deploy games-backend
   ↓
4️⃣ Déployer FRONTEND
   └─ gcloud run deploy games-frontend
   ↓
5️⃣ Configurer CORS
   └─ Update backend .env.production
   ↓
✅ Succès!
```

---

## 🎓 Par cas d'usage

### Je veux comprendre comment ça fonctionne
→ [DIAGRAMS.md](./DIAGRAMS.md)

### Je veux déployer rapidement
→ [SIMPLE.md](./SIMPLE.md)

### Je veux les détails techniques
→ [GUIDE_COMPLET.md](./GUIDE_COMPLET.md)

### J'ai une erreur, c'est quoi?
→ [CONFIG_REFERENCE.md](./CONFIG_REFERENCE.md) + [GUIDE_COMPLET.md - Troubleshooting](./GUIDE_COMPLET.md#-troubleshooting)

### Je veux automatiser le déploiement
→ [deploy-gcp.sh](./deploy-gcp.sh) ou [deploy-complete.sh](./deploy-complete.sh)

---

## 📁 Fichiers créés

### Documentation (vous lisez ça)
- `README.md` - Ce fichier
- `SIMPLE.md` - Commandes rapides ⭐
- `GUIDE_COMPLET.md` - Explications détaillées
- `DIAGRAMS.md` - Visualisations
- `CONFIG_REFERENCE.md` - Référence des fichiers
- `DEPLOYMENT.md` - Guide avancé
- `QUICKSTART.md` - Démarrage rapide
- `ARCHITECTURE.md` - Architecture générale

### Code et configuration
- `Dockerfile` - Image Docker pour Cloud Run
- `cloudbuild.yaml` - Pipeline CI/CD
- `.env` - Configuration développement
- `.env.production` - Configuration production ⭐ À mettre à jour!
- `src/App.tsx` - Composant React CRUD
- `src/App.css` - Styles
- `deploy-gcp.sh` - Script de déploiement
- `deploy-complete.sh` - Script complet (local + cloud)

---

## 🚀 Étapes principales

### Phase 1: Préparation (5 min)
```bash
npm install
npm run dev
# Vérifier http://localhost:5173
```

### Phase 2: Déploiement (15 min)
```bash
# Backend
gcloud run deploy games-backend --source . --region europe-west1

# Frontend (après avoir récupéré l'URL du backend)
gcloud run deploy games-frontend --source . --region europe-west1

# Configure CORS
# (Editer .env.production du backend)
git push
```

### Phase 3: Test (5 min)
```bash
# Ouvrir https://games-frontend-xxxxx.run.app
# Tester le CRUD
```

---

## 🆘 Emergency Checklist

Si ça ne marche pas:

1. **CORS error?**
   - Vérifier `.env.production` du backend
   - FRONTEND_URL doit matcher l'URL réelle du frontend

2. **API 404?**
   - Vérifier `.env.production` du frontend
   - VITE_API_URL doit être complet avec `/games`

3. **Build fail?**
   - `gcloud builds log --stream`
   - Vérifier les dépendances

4. **Can't deploy?**
   - `gcloud auth login`
   - `gcloud config set project YOUR_ID`

---

## 📞 Ressources externes

- **Google Cloud Documentation:** https://cloud.google.com/run/docs
- **Cloud Build:** https://cloud.google.com/build/docs
- **NestJS:** https://docs.nestjs.com
- **React:** https://react.dev
- **Vite:** https://vite.dev

---

**Version:** 1.0  
**Dernière mise à jour:** Mars 2026  
**Status:** ✅ Production Ready
