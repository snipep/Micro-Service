.PHONY: up up_build down logs auth broker logger listener mail front

## up: start everything in the background
up:
	docker compose up -d

## up_build: rebuild the images, then start everything
up_build:
	docker compose up --build -d

## down: stop everything
down:
	docker compose down

## logs: follow the logs of every service
logs:
	docker compose logs -f

# Rebuild and restart a single service, e.g. `make auth`
auth:
	docker compose up --build -d authentication-service
broker:
	docker compose up --build -d broker-service
logger:
	docker compose up --build -d logger-service
listener:
	docker compose up --build -d listener-service
mail:
	docker compose up --build -d mailer-service
front:
	docker compose up --build -d front-end
