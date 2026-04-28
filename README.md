# ZENTRAQ

AI-powered platform for navigating bureaucratic processes in Germany.
Delivered as a Telegram Mini App.

## What is this

ZENTRAQ is not a chatbot. It is a deterministic workflow engine with LLM
as an explainer. Helps immigrants go through Anmeldung, Krankenversicherung,
Steuer-ID and other processes step by step.

## Stack

- **Backend API:** FastAPI 0.115+ / Python 3.12
- **Bot:** aiogram 3.x
- **Worker:** Celery 5.x + Redis
- **Database:** PostgreSQL 16
- **Cache / Queue:** Redis 7
- **Storage:** MinIO (dev) / S3 (prod)
- **Frontend:** React 18 + TypeScript + Vite
- **Reverse Proxy:** Nginx

## Quick Start

### Requirements

- Docker 24+
- Docker Compose v2+
- Python 3.12+
- Node.js 20+
- pnpm 8+

### Run locally

1. Clone the repository:
```bash
git clone https://github.com/your-username/zentraq.git
cd zentraq
```

2. Create `.env` from template:
```bash
cp .env.example .env
```

3. Fill `.env` with real values

4. Start services:
```bash
make up
```

5. Check everything is running:
```bash
make ps
```

## Project Structure

services/
├── api/              # FastAPI backend
├── bot/              # Telegram bot (aiogram)
├── worker/           # Celery workers
├── frontend/         # Telegram Mini App (React)
└── admin-frontend/   # Admin panel (React)
packages/
├── shared-py/        # Shared Python code
└── shared-ts/        # Shared TypeScript code
docker/               # Docker service configs
infrastructure/       # Terraform, Helm
docs/                 # Documentation

## Branches

- `main` — stable production code
- `develop` — main development branch
- `feature/*` — feature branches

## Documentation

- [Architecture](docs/architecture/)
- [API](docs/api/)
- [Security](docs/security/)
- [Runbooks](docs/runbooks/)

## Security

If you found a vulnerability — see [SECURITY.md](SECURITY.md)