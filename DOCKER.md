# Docker Setup Guide

## Prerequisites

- Docker Desktop installed ([download](https://www.docker.com/products/docker-desktop))
- Docker Compose (included with Docker Desktop)

## Quick Start

### 1. Clone and Setup

```bash
cd project
cp .env.example .env
```

### 2. Build and Run Containers

```bash
docker-compose up -d
```

This will:
- Build and start the backend (Laravel) on `http://localhost:8000`
- Build and start the frontend (React) on `http://localhost:3000`
- Start MySQL database on `localhost:3306`

### 3. Run Database Migrations

```bash
docker-compose exec backend php artisan migrate
```

### 4. Create Application Key (if needed)

```bash
docker-compose exec backend php artisan key:generate
```

## Common Commands

### View Logs

```bash
# All services
docker-compose logs -f

# Specific service
docker-compose logs -f backend
docker-compose logs -f frontend
docker-compose logs -f mysql
```

### Access Services

```bash
# Backend shell
docker-compose exec backend bash

# Frontend shell
docker-compose exec frontend sh

# MySQL
docker-compose exec mysql mysql -u cloud_user -p cloud_app
```

### Stop and Remove

```bash
# Stop containers
docker-compose down

# Remove volumes (resets database)
docker-compose down -v
```

### Rebuild Services

```bash
# Rebuild all
docker-compose up -d --build

# Rebuild specific service
docker-compose up -d --build backend
```

## Environment Variables

Edit `.env` to configure:

- `DB_DATABASE` - MySQL database name
- `DB_USERNAME` - MySQL user
- `DB_PASSWORD` - MySQL password
- `APP_KEY` - Laravel application key
- `REACT_APP_API_URL` - Frontend API endpoint

## Troubleshooting

### Port Already in Use

If ports 3000, 8000, or 3306 are in use, modify `docker-compose.yml`:

```yaml
ports:
  - "8001:8000"  # Backend on 8001 instead
  - "3001:3000"  # Frontend on 3001 instead
```

### Database Connection Error

Ensure MySQL is running and healthy:

```bash
docker-compose ps
docker-compose logs mysql
```

### Clear Everything and Start Fresh

```bash
docker-compose down -v
docker-compose up -d --build
docker-compose exec backend php artisan migrate
```

## Development Workflow

The `docker-compose.yml` mounts your local code, so:
- Edit backend files → changes reflect in container
- Edit frontend files → changes reflect in container (with hot reload)
- Frontend rebuilds on save

No need to rebuild containers unless you change dependencies.
