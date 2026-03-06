# 📁 Fichiers de configuration - Explication

## ✅ Fichiers créés/modifiés

---

## Frontend (games-frontend/)

### `.env` - DÉVELOPPEMENT (LOCAL)
```env
VITE_API_URL=http://localhost:3000/games
```
**Utilisé par:** `npm run dev` (mode développement)  
**Contient:** API backend en local

### `.env.production` - PRODUCTION (CLOUD) ⭐ À METTRE À JOUR!
```env
VITE_API_URL=https://games-backend-xxxxx.run.app/games
```
**Utilisé par:** `npm run build` (production)  
**À remplacer:** `games-backend-xxxxx.run.app` par votre URL réelle

### `Dockerfile` - Image Docker
```dockerfile
# Multi-stage build
# 1. Build l'app React
# 2. Sert les fichiers statiques avec "serve"
```
**Utilisé par:** Cloud Run pour déployer l'app  
**Port:** 3001

### `cloudbuild.yaml` - Pipeline CI/CD
```yaml
# 1. Build l'image Docker
# 2. Pousse l'image dans Google Container Registry
# 3. Déploie sur Cloud Run
```
**Utilisé par:** Cloud Build (auto-trigger sur git push)

### `deploy-gcp.sh` - Script de déploiement
```bash
bash deploy-gcp.sh
```
**Fait:** Build local + push gcloud + deploy

### `GUIDE_COMPLET.md` - Documentation complète
Explication détaillée de toutes les étapes

### `SIMPLE.md` - Commandes rapides ⭐ À CONSULTER
Juste les commandes à copier-coller

### `DIAGRAMS.md` - Visualisations
Diagrammes ASCII pour comprendre l'architecture

---

## Backend (project/)

### `src/main.ts` - Point d'entrée NestJS
**Changements:**
```typescript
app.enableCors({
  origin: (origin, callback) => {
    // Accepte localhost ET domaines .run.app
  },
  credentials: true,
});

SwaggerModule.setup('/api-docs', app, document); // Pas à la racine
```

### `.env` - DÉVELOPPEMENT (LOCAL)
```env
FRONTEND_URL=http://localhost:3001
```
**Pour:** Développement local

### `.env.production` - PRODUCTION (CLOUD) ⭐ À METTRE À JOUR!
```env
FRONTEND_URL=https://games-frontend-xxxxx.run.app
```
**À remplacer:** `games-frontend-xxxxx.run.app` par votre URL réelle  
**Quand:** Après déploiement du frontend

### `cloudbuild.yaml` - Pipeline CI/CD (existant)
Redéploie automatiquement quand vous poussez du code

---

## 🔄 Flux de configuration (étapes)

```
┌─ LOCAL DEV ─────────────────────┐
│ Frontend: http://localhost:5173 │
│ Backend:  http://localhost:3000 │
│ (.env et .env du backend)       │
└─────────────────────────────────┘
              ↓
┌─ DEPLOY BACKEND ────────────────┐
│ gcloud run deploy games-backend │
│ Backend: https://games-b-xx.rapp │
└─────────────────────────────────┘
              ↓
        (COPIER L'URL)
              ↓
┌─ UPDATE FRONTEND ───────────────┐
│ .env.production:                │
│ VITE_API_URL=https://games-b../ │
│ games                           │
└─────────────────────────────────┘
              ↓
┌─ DEPLOY FRONTEND ───────────────┐
│ gcloud run deploy games-fronten │
│ Frontend: https://games-f-xx.app │
└─────────────────────────────────┘
              ↓
        (COPIER L'URL)
              ↓
┌─ UPDATE BACKEND CORS ───────────┐
│ .env.production:                │
│ FRONTEND_URL=https://games-f.. │
└─────────────────────────────────┘
              ↓
┌─ REDEPLOY BACKEND ──────────────┐
│ git push (auto-redeploy)        │
│ ✅ CORS correctement configuré  │
└─────────────────────────────────┘
```

---

## 🎯 Checklist de configuration

### Frontend
- [ ] `.env` configuré (dev local)
- [ ] `.env.production` avec l'URL du backend cloud
- [ ] `Dockerfile` prêt
- [ ] `cloudbuild.yaml` prêt
- [ ] `App.tsx` utilise `import.meta.env.VITE_API_URL`

### Backend
- [ ] `src/main.ts` avec CORS configuré
- [ ] `.env.production` avec `FRONTEND_URL`
- [ ] `cloudbuild.yaml` prêt

---

## 🔐 Variables critiques

| Variable | Fichier | Valeur locale | Valeur cloud |
|----------|---------|---------------|--------------|
| `VITE_API_URL` | `.env.production` | ❌ Non utilisé | ✅ `https://games-backend-xxx.run.app/games` |
| `FRONTEND_URL` | Backend `.env.production` | ✅ `http://localhost:3001` | ✅ `https://games-frontend-xxx.run.app` |

---

## 📋 Avant de déployer - Vérifier

```bash
# Frontend - Vérifier que le build marche
cd games-frontend
npm run build
npm run preview
# Ouvrir http://localhost:4173 et tester

# Backend - Vérifier que Swagger marche
cd ../project
npm start
# Ouvrir http://localhost:3000/api-docs
```

---

## 🚀 Après déploiement - Vérifier

```bash
# Frontend accessible
curl https://games-frontend-xxxxx.run.app

# Backend accessible
curl https://games-backend-xxxxx.run.app/games

# CORS fonctionne
# Ouvrir la console du navigateur (F12)
# Pas d'erreur CORS = ✅

# Tester le CRUD complet
# Créer → Lire → Modifier → Supprimer
```

---

## 🆘 Problèmes courants - Fichiers à check

| Problème | Fichier | À vérifier |
|----------|---------|-----------|
| "Cannot GET /" | Frontend `Dockerfile` | Port 3001, PATH `/` |
| "API 404" | Frontend `.env.production` | URL exacte du backend |
| "CORS error" | Backend `src/main.ts` | FRONTEND_URL correcte |
| "Build échoue" | `cloudbuild.yaml` | Syntaxe YAML, permissions |

---

## 📖 Aller plus loin

- **SIMPLE.md** ← Commandes rapides ⭐ COMMENCER ICI
- **GUIDE_COMPLET.md** - Explications détaillées
- **DIAGRAMS.md** - Visualisations et diagrammes
- **DEPLOYMENT.md** - Guide avancé
