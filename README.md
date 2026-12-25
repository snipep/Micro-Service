# Go Microservices

[![CI](https://github.com/snipep/Micro-Service/actions/workflows/ci.yml/badge.svg)](https://github.com/snipep/Micro-Service/actions/workflows/ci.yml)

A set of Go services that communicate over HTTP, RPC, gRPC and RabbitMQ, with a small web page for trying each one.

| Service | Role | Uses |
| --- | --- | --- |
| `front-end` | Test page | Port 80 |
| `broker-service` | Single entry point that forwards requests | Port 8080 |
| `authentication-service` | Checks user logins | PostgreSQL |
| `logger-service` | Stores log entries. Accepts HTTP, RPC and gRPC | MongoDB |
| `listener-service` | Reads RabbitMQ messages and passes them to the logger | RabbitMQ |
| `mail-service` | Sends email | Mailhog, a fake mailbox |

## Run

Requires Docker with Compose and `make`.

```bash
cd project
cp .env.example .env     # then choose your own passwords
make up_build
```

Open <http://localhost> and use the buttons. Sent mail appears at <http://localhost:8025>. The first start can take about a minute while the databases and RabbitMQ get ready.

| Command | Purpose |
| --- | --- |
| `make up` | Start without rebuilding |
| `make logs` | Follow the logs |
| `make auth` | Rebuild one service. Also `broker`, `logger`, `listener`, `mail`, `front` |
| `make down` | Stop everything |

Databases and Mailhog are reachable only from your own machine. Changing a password in `.env` after the first start has no effect on existing data in `project/db-data`.

## Before deploying it

This is a learning project. `project/init/users.sql` creates a demo login (`admin@example.com`) with a public password, so remove it. The broker accepts requests from anyone, and traffic between services is not encrypted.
