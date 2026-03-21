.DEFAULT_GOAL := help

help: ## Show this help
	@echo "Available commands:"
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-20s\033[0m %s\n", $$1, $$2}'

build: ## Build Docker containers
	docker compose build

up: ## Start Docker containers
	docker compose up -d

down: ## Stop Docker containers
	docker compose down

install: up ## Install dependencies and setup database
	docker compose exec php composer install
	docker compose exec php bin/console doctrine:database:create --if-not-exists --env=test
	docker compose exec php bin/console doctrine:schema:create --env=test

test: ## Run all Behat tests
	docker compose exec php php -d memory_limit=1G vendor/bin/behat --strict --no-interaction

test-ui: ## Run Behat tests with UI (non-headless)
	docker compose exec php php -d memory_limit=1G vendor/bin/behat --strict --no-interaction --tags="@ui"

test-dry: ## Dry run Behat tests (check scenarios are loadable)
	docker compose exec php php -d memory_limit=1G vendor/bin/behat --dry-run

phpstan: ## Run PHPStan static analysis
	docker compose exec php vendor/bin/phpstan analyse

shell: ## Open shell in PHP container
	docker compose exec php sh

logs: ## Show logs from all containers
	docker compose logs -f

clean: down ## Clean up containers and volumes
	docker compose down -v
	rm -rf var/ vendor/ composer.lock

.PHONY: help build up down install test test-ui test-dry phpstan shell logs clean
