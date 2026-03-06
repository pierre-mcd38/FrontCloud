# 📊 Diagrammes - Comment ça marche?

## 🏠 LOCAL (Avant déploiement)

```
┌─────────────────────────────────────────────┐
│            VOTRE PC (Local)                 │
│                                             │
│  Terminal 1         Terminal 2              │
│  ┌──────────────┐   ┌──────────────┐       │
│  │  Backend     │   │  Frontend    │       │
│  │  :3000       │   │  :5173       │       │
│  └──────────────┘   └──────────────┘       │
│         ▲                   │                │
│         │   fetch           │                │
│         └───────────────────┘                │
│                                             │
│  Browser: http://localhost:5173             │
│  API: http://localhost:3000/games           │
│  Swagger: http://localhost:3000/api-docs    │
└─────────────────────────────────────────────┘
```

---

## ☁️ CLOUD (Après déploiement)

```
┌─────────────────────────────────────────────────────────────┐
│                  INTERNET                                   │
│                                                             │
│  ┌──────────────────────────────────────────────────────┐  │
│  │         Google Cloud (europe-west1)                  │  │
│  │                                                      │  │
│  │  ┌────────────────────┐   ┌────────────────────┐   │  │
│  │  │ Cloud Run Frontend │   │ Cloud Run Backend  │   │  │
│  │  │ games-frontend     │   │ games-backend      │   │  │
│  │  │ :3001              │   │ :8080              │   │  │
│  │  └────────────────────┘   └────────────────────┘   │  │
│  │         ▲                           │               │  │
│  │         │   API calls               │               │  │
│  │         └───────────────────────────┘               │  │
│  │                                                      │  │
│  └──────────────────────────────────────────────────────┘  │
│          ▲                                                  │
│          │                                                  │
│  Browser: HTTPS (SSL automatique)                          │
│                                                             │
│  Frontend: https://games-frontend-xxxxx.run.app            │
│  API: https://games-backend-xxxxx.run.app/games            │
│  Swagger: https://games-backend-xxxxx.run.app/api-docs     │
└─────────────────────────────────────────────────────────────┘
```

---

## 🔄 Flow de communication

### ✅ Local
```
1. User ouvre browser
   └─> http://localhost:5173

2. Browser charge App.tsx
   └─> Fait fetch: http://localhost:3000/games

3. Backend reçoit requête
   └─> Retourne la liste de jeux (JSON)

4. Frontend affiche la liste
   └─> ✅ Succès!
```

### ✅ Cloud
```
1. User ouvre browser
   └─> https://games-frontend-xxxxx.run.app

2. Browser charge App.tsx (depuis Cloud Run)
   └─> Fait fetch: https://games-backend-xxxxx.run.app/games

3. Backend (autre Cloud Run) reçoit requête
   └─> CORS vérifie FRONTEND_URL (✅ match!)
   └─> Retourne la liste de jeux (JSON)

4. Frontend affiche la liste
   └─> ✅ Succès!
```

---

## 🔐 CORS - Comment ça marche?

### ❌ Avant config CORS

```
Frontend: https://games-frontend-xxxxx.run.app
    │
    └──> Backend: https://games-backend-xxxxx.run.app
            │
            └──> BLOC! ❌ "Domaine non autorisé"
            │
            └──> CORS error dans le browser
```

### ✅ Après config CORS

```
Backend .env.production:
    FRONTEND_URL=https://games-frontend-xxxxx.run.app

Frontend: https://games-frontend-xxxxx.run.app
    │
    └──> Backend: https://games-backend-xxxxx.run.app
            │
            └──> Vérifie FRONTEND_URL ✅ "OK!"
            │
            └──> Retourne les données
```

---

## 📝 Structure des fichiers importants

### Backend
```
project/
├── src/
│   └── main.ts          ← CORS configuré ici
├── .env                 ← Dev (local)
├── .env.production      ← Prod (cloud) ← À mettre à jour!
├── Dockerfile           ← Pour Cloud Run
├── cloudbuild.yaml      ← Pipeline CI/CD
└── package.json
```

### Frontend
```
games-frontend/
├── src/
│   └── App.tsx          ← Fait les fetch API
├── .env                 ← Dev (localhost)
├── .env.production      ← Prod (cloud) ← À mettre à jour!
├── Dockerfile           ← Pour Cloud Run
├── cloudbuild.yaml      ← Pipeline CI/CD
└── package.json
```

---

## 🚦 Étapes résumées

### PHASE 1: LOCAL
```
[DEV] Backend running :3000
           ↓
[DEV] Frontend running :5173
           ↓
[TEST] Frontend → Backend (localhost)
           ✅
```

### PHASE 2A: DEPLOY BACKEND
```
[PUSH] Backend commit/push
           ↓
[BUILD] Cloud Build (Dockerfile)
           ↓
[DEPLOY] Cloud Run (backend)
           ↓
[URL] https://games-backend-xxxxx.run.app
           ✅
```

### PHASE 2B: CONFIG + DEPLOY FRONTEND
```
[CONFIG] Update .env.production
         VITE_API_URL=https://games-backend-xxxxx.run.app/games
           ↓
[PUSH] Frontend commit/push
           ↓
[BUILD] Cloud Build (Dockerfile)
           ↓
[DEPLOY] Cloud Run (frontend)
           ↓
[URL] https://games-frontend-xxxxx.run.app
           ✅
```

### PHASE 2C: CONFIG CORS BACKEND
```
[CONFIG] Update backend .env.production
         FRONTEND_URL=https://games-frontend-xxxxx.run.app
           ↓
[PUSH] Backend commit/push
           ↓
[BUILD] Cloud Build (auto rebuild)
           ↓
[DEPLOY] Cloud Run (backend redeploy)
           ↓
[CORS] ✅ Configuré!
```

### PHASE 3: TEST CLOUD
```
[OPEN] https://games-frontend-xxxxx.run.app
           ↓
[CRUD] Tester créer/lire/modifier/supprimer
           ↓
[SUCCESS] ✅ Tout fonctionne!
```

---

## 🎯 Variables d'environnement clés

| Variable | Local | Cloud |
|----------|-------|-------|
| `VITE_API_URL` | `http://localhost:3000/games` | `https://games-backend-xxxxx.run.app/games` |
| `FRONTEND_URL` | `http://localhost:3001` | `https://games-frontend-xxxxx.run.app` |
| Port Backend | `3000` | `8080` (Cloud Run default, expose on 3001 via serve) |
| Port Frontend | `5173` | `3001` (Vite production serve) |

---

## 📲 Communication réseau

### Request: Frontend → Backend

```http
GET https://games-backend-xxxxx.run.app/games HTTP/2
Host: games-backend-xxxxx.europe-west1.run.app
Origin: https://games-frontend-xxxxx.europe-west1.run.app
```

### Response: Backend → Frontend

```http
HTTP/2 200 OK
Access-Control-Allow-Origin: https://games-frontend-xxxxx.run.app
Access-Control-Allow-Credentials: true
Content-Type: application/json

[
  { "id": 1, "title": "Elden Ring", "genre": "Action", ... },
  ...
]
```

---

## ✨ Points clés

- ✅ **Déploiement indépendant** - Frontend et backend séparés
- ✅ **CORS bidirectionnel** - Frontend sait où est le backend et vice-versa
- ✅ **HTTPS automatique** - Cloud Run fournit les certificats SSL
- ✅ **Scalabilité** - Chaque service peut scaler indépendamment
- ✅ **CI/CD automatique** - Git push = redéploiement auto
