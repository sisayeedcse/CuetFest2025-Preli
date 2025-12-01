# Docker Services:
#   up - Start services (use: make up [service...] or make up MODE=prod, ARGS="--build" for options)
#   down - Stop services (use: make down [service...] or make down MODE=prod, ARGS="--volumes" for options)
#   build - Build containers (use: make build [service...] or make build MODE=prod)
#   logs - View logs (use: make logs [service] or make logs SERVICE=backend, MODE=prod for production)
#   restart - Restart services (use: make restart [service...] or make restart MODE=prod)
#   shell - Open shell in container (use: make shell [service] or make shell SERVICE=gateway, MODE=prod, default: backend)
#   ps - Show running containers (use MODE=prod for production)
#
# Convenience Aliases (Development):
#   dev-up - Alias: Start development environment
#   dev-down - Alias: Stop development environment
#   dev-build - Alias: Build development containers
#   dev-logs - Alias: View development logs
#   dev-restart - Alias: Restart development services
#   dev-shell - Alias: Open shell in backend container
#   dev-ps - Alias: Show running development containers
#   backend-shell - Alias: Open shell in backend container
#   gateway-shell - Alias: Open shell in gateway container
#   mongo-shell - Open MongoDB shell
#
# Convenience Aliases (Production):
#   prod-up - Alias: Start production environment
#   prod-down - Alias: Stop production environment
#   prod-build - Alias: Build production containers
#   prod-logs - Alias: View production logs
#   prod-restart - Alias: Restart production services
#
# Backend:
#   backend-build - Build backend TypeScript
#   backend-install - Install backend dependencies
#   backend-type-check - Type check backend code
#   backend-dev - Run backend in development mode (local, not Docker)
#
# Database:
#   db-reset - Reset MongoDB database (WARNING: deletes all data)
#   db-backup - Backup MongoDB database
#
# Cleanup:
#   clean - Remove containers and networks (both dev and prod)
#   clean-all - Remove containers, networks, volumes, and images
#   clean-volumes - Remove all volumes
#
# Utilities:
#   status - Alias for ps
#   health - Check service health
#
# Help:
#   help - Display this help message

.PHONY: help up down build logs restart ps shell status health \
        dev-up dev-down dev-build dev-logs dev-restart dev-shell dev-ps \
        prod-up prod-down prod-build prod-logs prod-restart \
        backend-shell gateway-shell mongo-shell \
        backend-build backend-install backend-type-check backend-dev \
        db-reset db-backup clean clean-all clean-volumes

# Default mode is development
MODE ?= dev
COMPOSE_FILE_DEV = docker/compose.development.yaml
COMPOSE_FILE_PROD = docker/compose.production.yaml

# Select compose file based on MODE
ifeq ($(MODE),prod)
    COMPOSE_FILE = $(COMPOSE_FILE_PROD)
else ifeq ($(MODE),production)
    COMPOSE_FILE = $(COMPOSE_FILE_PROD)
else
    COMPOSE_FILE = $(COMPOSE_FILE_DEV)
endif

# Docker compose command with environment file
DOCKER_COMPOSE = docker compose -f $(COMPOSE_FILE) --env-file .env

# Service selection (can be overridden)
SERVICE ?= backend
SERVICES ?=
ARGS ?=

# Help command
help:
	@echo "==================================================================="
	@echo "  E-Commerce Microservices - Docker Development Environment"
	@echo "==================================================================="
	@echo ""
	@echo "Core Docker Commands:"
	@echo "  make up              - Start services (MODE=dev|prod, ARGS='--build')"
	@echo "  make down            - Stop services (MODE=dev|prod, ARGS='--volumes')"
	@echo "  make build           - Build containers (MODE=dev|prod)"
	@echo "  make logs            - View logs (SERVICE=backend, MODE=dev|prod)"
	@echo "  make restart         - Restart services (MODE=dev|prod)"
	@echo "  make ps              - Show running containers (MODE=dev|prod)"
	@echo ""
	@echo "Development Shortcuts:"
	@echo "  make dev-up          - Start development environment"
	@echo "  make dev-down        - Stop development environment"
	@echo "  make dev-build       - Build development containers"
	@echo "  make dev-logs        - View development logs"
	@echo "  make dev-restart     - Restart development services"
	@echo "  make dev-ps          - Show development containers"
	@echo ""
	@echo "Production Shortcuts:"
	@echo "  make prod-up         - Start production environment"
	@echo "  make prod-down       - Stop production environment"
	@echo "  make prod-build      - Build production containers"
	@echo "  make prod-logs       - View production logs"
	@echo "  make prod-restart    - Restart production services"
	@echo ""
	@echo "Shell Access:"
	@echo "  make shell           - Open shell (SERVICE=backend, MODE=dev|prod)"
	@echo "  make backend-shell   - Open shell in backend container"
	@echo "  make gateway-shell   - Open shell in gateway container"
	@echo "  make mongo-shell     - Open MongoDB shell"
	@echo ""
	@echo "Backend Operations:"
	@echo "  make backend-build   - Build TypeScript locally"
	@echo "  make backend-install - Install dependencies locally"
	@echo "  make backend-type-check - Type check backend code"
	@echo "  make backend-dev     - Run backend locally (non-Docker)"
	@echo ""
	@echo "Database Operations:"
	@echo "  make db-reset        - Reset database (WARNING: deletes all data)"
	@echo "  make db-backup       - Backup MongoDB database"
	@echo ""
	@echo "Cleanup Operations:"
	@echo "  make clean           - Remove containers and networks"
	@echo "  make clean-all       - Remove everything (including volumes/images)"
	@echo "  make clean-volumes   - Remove all volumes"
	@echo ""
	@echo "Utilities:"
	@echo "  make status          - Alias for ps"
	@echo "  make health          - Check service health"
	@echo "==================================================================="

# ==============================================================================
# Core Docker Commands
# ==============================================================================

up:
	@echo "Starting services in $(MODE) mode..."
	$(DOCKER_COMPOSE) up -d $(ARGS) $(SERVICES)
	@echo "Services started! Gateway available at http://localhost:5921"

down:
	@echo "Stopping services in $(MODE) mode..."
	$(DOCKER_COMPOSE) down $(ARGS)

build:
	@echo "Building containers in $(MODE) mode..."
	$(DOCKER_COMPOSE) build $(ARGS) $(SERVICES)

logs:
	@if [ -z "$(SERVICES)" ]; then \
		echo "Viewing logs for $(SERVICE) in $(MODE) mode..."; \
		$(DOCKER_COMPOSE) logs -f $(SERVICE); \
	else \
		echo "Viewing logs for all services in $(MODE) mode..."; \
		$(DOCKER_COMPOSE) logs -f $(SERVICES); \
	fi

restart:
	@echo "Restarting services in $(MODE) mode..."
	$(DOCKER_COMPOSE) restart $(SERVICES)

ps:
	@echo "Running containers in $(MODE) mode:"
	@$(DOCKER_COMPOSE) ps

shell:
	@echo "Opening shell in $(SERVICE) container ($(MODE) mode)..."
	@$(DOCKER_COMPOSE) exec $(SERVICE) /bin/sh

status: ps

# ==============================================================================
# Development Aliases
# ==============================================================================

dev-up:
	@$(MAKE) up MODE=dev

dev-down:
	@$(MAKE) down MODE=dev

dev-build:
	@$(MAKE) build MODE=dev

dev-logs:
	@$(MAKE) logs MODE=dev SERVICES=""

dev-restart:
	@$(MAKE) restart MODE=dev

dev-shell:
	@$(MAKE) shell MODE=dev SERVICE=backend

dev-ps:
	@$(MAKE) ps MODE=dev

# ==============================================================================
# Production Aliases
# ==============================================================================

prod-up:
	@$(MAKE) up MODE=prod

prod-down:
	@$(MAKE) down MODE=prod

prod-build:
	@$(MAKE) build MODE=prod

prod-logs:
	@$(MAKE) logs MODE=prod SERVICES=""

prod-restart:
	@$(MAKE) restart MODE=prod

# ==============================================================================
# Shell Commands
# ==============================================================================

backend-shell:
	@$(MAKE) shell SERVICE=backend

gateway-shell:
	@$(MAKE) shell SERVICE=gateway

mongo-shell:
	@echo "Opening MongoDB shell in $(MODE) mode..."
	@$(DOCKER_COMPOSE) exec mongo mongosh -u $(MONGO_INITDB_ROOT_USERNAME) -p $(MONGO_INITDB_ROOT_PASSWORD)

# ==============================================================================
# Backend Operations (Local Development)
# ==============================================================================

backend-build:
	@echo "Building backend TypeScript..."
	@cd backend && npm run build

backend-install:
	@echo "Installing backend dependencies..."
	@cd backend && npm install

backend-type-check:
	@echo "Type checking backend code..."
	@cd backend && npm run type-check

backend-dev:
	@echo "Running backend in development mode (local, not Docker)..."
	@echo "Make sure MongoDB is running and .env is configured!"
	@cd backend && npm run dev

# ==============================================================================
# Database Operations
# ==============================================================================

db-reset:
	@echo "⚠️  WARNING: This will DELETE ALL DATA in the MongoDB database!"
	@echo "Press Ctrl+C to cancel, or wait 5 seconds to continue..."
	@timeout /t 5 /nobreak > nul 2>&1 || sleep 5
	@echo "Dropping database..."
	@$(DOCKER_COMPOSE) exec -T mongo mongosh -u $(MONGO_INITDB_ROOT_USERNAME) -p $(MONGO_INITDB_ROOT_PASSWORD) --eval "db.getSiblingDB('$(MONGO_DATABASE)').dropDatabase()"
	@echo "Database reset complete!"

db-backup:
	@echo "Creating MongoDB backup..."
	@if not exist "backups" mkdir backups
	@$(DOCKER_COMPOSE) exec -T mongo mongodump --username=$(MONGO_INITDB_ROOT_USERNAME) --password=$(MONGO_INITDB_ROOT_PASSWORD) --db=$(MONGO_DATABASE) --archive > backups/mongodb-backup-$(shell powershell -Command "Get-Date -Format 'yyyy-MM-dd-HHmmss'").archive
	@echo "Backup saved to backups/ directory"

# ==============================================================================
# Cleanup Commands
# ==============================================================================

clean:
	@echo "Removing containers and networks..."
	@docker compose -f $(COMPOSE_FILE_DEV) down 2>nul || echo "Dev environment already stopped"
	@docker compose -f $(COMPOSE_FILE_PROD) down 2>nul || echo "Prod environment already stopped"
	@echo "Cleanup complete!"

clean-all:
	@echo "⚠️  WARNING: This will remove ALL containers, networks, volumes, and images!"
	@echo "Press Ctrl+C to cancel, or wait 5 seconds to continue..."
	@timeout /t 5 /nobreak > nul 2>&1 || sleep 5
	@echo "Removing everything..."
	@docker compose -f $(COMPOSE_FILE_DEV) down --volumes --rmi all 2>nul || echo "Dev cleanup done"
	@docker compose -f $(COMPOSE_FILE_PROD) down --volumes --rmi all 2>nul || echo "Prod cleanup done"
	@echo "All Docker resources removed!"

clean-volumes:
	@echo "⚠️  WARNING: This will remove ALL volumes (data will be lost)!"
	@echo "Press Ctrl+C to cancel, or wait 5 seconds to continue..."
	@timeout /t 5 /nobreak > nul 2>&1 || sleep 5
	@echo "Removing volumes..."
	@docker compose -f $(COMPOSE_FILE_DEV) down --volumes 2>nul || echo "Dev volumes removed"
	@docker compose -f $(COMPOSE_FILE_PROD) down --volumes 2>nul || echo "Prod volumes removed"
	@echo "All volumes removed!"

# ==============================================================================
# Utility Commands
# ==============================================================================

health:
	@echo "Checking service health..."
	@echo ""
	@echo "Gateway Health:"
	@curl -s http://localhost:5921/health | jq . || echo "Gateway not responding"
	@echo ""
	@echo "Backend Health (via Gateway):"
	@curl -s http://localhost:5921/api/health | jq . || echo "Backend not responding"
	@echo ""
	@echo "Testing direct backend access (should fail - security check):"
	@curl -s --max-time 2 http://localhost:3847/api/health && echo "⚠️  WARNING: Backend is exposed!" || echo "✓ Backend properly isolated"
	@echo ""

