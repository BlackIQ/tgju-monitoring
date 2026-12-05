COMPOSE_MONITORING = docker compose -p tgju-monitoring -f cdocker-compose.yml

.PHONY: pull up down restart logs ps network pull-images

network:
	docker network inspect tgju-network >/dev/null 2>&1 || docker network create tgju-network

pull:
	git pull

pull-images:
	$(COMPOSE_MONITORING) pull

up: network
	$(COMPOSE_MONITORING) up -d

down:
	$(COMPOSE_MONITORING) down

restart: down pull up

logs:
	$(COMPOSE_MONITORING) logs -f

ps:
	$(COMPOSE_MONITORING) ps
