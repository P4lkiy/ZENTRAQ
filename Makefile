.PHONY: up down restart logs ps migrate seed test lint

# --- Docker ---
up:
	docker compose up --build -d

down:
	docker compose down

restart:
	docker compose down && docker compose up --build -d

logs:
	docker compose logs -f

ps:
	docker compose ps

# --- Database ---
migrate:
	docker compose exec api alembic upgrade head

seed:
	docker compose exec api python scripts/dev/seed.py

# --- Development ---
test:
	docker compose exec api pytest

lint:
	docker compose exec api ruff check .