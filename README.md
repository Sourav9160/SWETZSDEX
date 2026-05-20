# SWETZS — Neural Pokédex

Futuristic Pokémon encyclopedia (Gen 1–4) with glassmorphism cyber UI, Express API, MongoDB, Redis caching, and JWT authentication.

## Stack

| Layer | Tech |
|-------|------|
| Frontend | Next.js 14, React, Tailwind CSS, Framer Motion |
| Backend | Node.js, Express, Mongoose, JWT, Redis |
| Data | MongoDB (493 Pokémon from PokeAPI) |

## Local development

### 1. Start the databases

```bash
docker compose up -d
```

### 2. Backend

```bash
cd backend
npm install
cp .env.example .env   # if needed
npm run seed           # ~5–10 min — fetches Gen 1–4 from PokeAPI
npm run dev
```

API: http://localhost:5000

### 3. Frontend

```bash
cd frontend
npm install
npm run dev
```

App: http://localhost:3000

## Production deployment with Docker Compose

1. Copy the root env example:

```bash
cp .env.example .env
```

2. Build and start all services:

```bash
docker compose up --build -d
```

3. Open the app:

- Frontend: http://localhost:3000
- Backend API: http://localhost:5000/api

## Features

- **Dex** — search, type/gen/region filters, pagination
- **Detail** — stats, lore, evolution chain
- **Favorites** — JWT-protected saved Pokémon
- **Compare** — side-by-side stat matrix (up to 4)
- **Auth** — register / login

## API Endpoints

| Method | Path | Description |
|--------|------|-------------|
| GET | `/api/pokemon` | List with filters |
| GET | `/api/pokemon/:id` | Detail + evolution |
| GET | `/api/pokemon/meta/filters` | Filter metadata |
| POST | `/api/auth/register` | Create account |
| POST | `/api/auth/login` | Login |
| GET | `/api/favorites` | User favorites |
| POST | `/api/favorites/:dexNumber` | Add favorite |
| GET | `/api/compare` | Compare list |

## Environment

**Root** (`.env`): `MONGODB_URI`, `REDIS_URL`, `JWT_SECRET`, `JWT_EXPIRES_IN`, `CORS_ORIGIN`, `NEXT_PUBLIC_API_URL`

**Backend** (`backend/.env`): optional when running outside Docker; otherwise the container uses root `.env` values.

**Frontend** (`frontend/.env.local`): optional when running outside Docker; otherwise `NEXT_PUBLIC_API_URL` is passed at build time via Docker.
