# Architecture Frontend-Backend Séparée

## 📁 Structure des projets

```
├── project/                    # Backend NestJS
│   ├── src/
│   │   ├── app.module.ts
│   │   ├── main.ts            # CORS et Swagger configurés
│   │   └── games/             # Module CRUD des jeux
│   └── package.json
│
└── games-frontend/            # Frontend React + Vite
    ├── src/
    │   ├── App.tsx            # Composant CRUD
    │   ├── App.css            # Styles
    │   └── main.tsx
    ├── .env                   # Configuration API URL
    └── package.json
```

## 🚀 Démarrage

### Backend (NestJS)
```bash
cd project
npm start
# Écoute sur http://localhost:3000
# Swagger sur http://localhost:3000/api-docs
# API Games sur http://localhost:3000/games
```

### Frontend (React)
```bash
cd games-frontend
npm run dev
# Dévéloppement sur http://localhost:5173
# Production: npm run build
```

## 🔗 Communication Frontend-Backend

### CORS
Le backend accepte les requêtes du frontend via CORS :
- Configuration dans `project/src/main.ts`
- Accepte HTTP://localhost:3001 par défaut (configurable via `CORS_ORIGIN`)

### Variables d'environnement

**Frontend** (games-frontend/.env):
```env
VITE_API_URL=http://localhost:3000/games
```

**Backend** (project/.env):
```env
CORS_ORIGIN=http://localhost:5173  # En production, ajouter votre domaine
```

## 📡 Endpoints API

- `GET /games` - Lister tous les jeux
- `POST /games` - Créer un jeu
- `GET /games/:id` - Obtenir un jeu
- `PUT /games/:id` - Modifier un jeu
- `DELETE /games/:id` - Supprimer un jeu

## ☁️ Déploiement Google Cloud

Le backend et le frontend peuvent être déployés séparément :

**Backend sur Cloud Run:**
```bash
cd project
npm run build
# gcloud run deploy ...
# Exposé sur votre domaine Cloud Run
```

**Frontend sur Cloud Storage + CDN:**
```bash
cd games-frontend
npm run build
# Déployer le dossier dist/ sur Cloud Storage
# Configurer CORS_ORIGIN pour accepter le domaine CDN
```

## 📝 Notes importantes

1. **CORS configuré** - Le backend accepte maintenant les requêtes cross-origin
2. **Swagger déplacé** - À `/api-docs` pour ne pas interferer avec le frontend
3. **Variables d'environnement** - À configurer selon votre environnement (dev/prod)
4. **Frontend en React/TypeScript** - Framework moderne et performant
