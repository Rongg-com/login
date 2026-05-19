.PHONY: help up down build logs restart migrate seed tinker fresh

help:
	@echo "Available commands:"
	@echo "  make up          - Start containers"
	@echo "  make down        - Stop containers"
	@echo "  make build       - Build containers"
	@echo "  make logs        - View logs"
	@echo "  make restart     - Restart containers"
	@echo "  make migrate     - Run migrations"
	@echo "  make seed        - Seed database"
	@echo "  make fresh       - Fresh migration and seed"
	@echo "  make tinker      - Open Laravel Tinker"
	@echo "  make bash        - Open backend bash"
	@echo "  make clean       - Clean everything"

up:
	docker-compose up -d

down:
	docker-compose down

build:
	docker-compose up -d --build

logs:
	docker-compose logs -f

restart:
	docker-compose restart

migrate:
	docker-compose exec backend php artisan migrate

seed:
	docker-compose exec backend php artisan db:seed

fresh:
	docker-compose exec backend php artisan migrate:fresh --seed

tinker:
	docker-compose exec backend php artisan tinker

bash:
	docker-compose exec backend bash

clean:
	docker-compose down -v
	find . -type d -name node_modules -exec rm -rf {} +
	find . -name ".DS_Store" -delete

.DEFAULT_GOAL := help
