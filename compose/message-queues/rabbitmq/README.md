# RabbitMQ + Management UI Docker Compose Stack

Production-ready AMQP message broker with pre-configured web management interface and persistent storage.

## Features
- **RabbitMQ 3.13 / 4.0 Management Alpine**: Built-in HTTP management web interface and stats monitoring.
- **Persistent Storage**: Retains queue metadata and message bodies across restarts in `rabbitmq_data`.
- **Healthcheck**: Uses `rabbitmq-diagnostics -q ping`.

## Quick Start
```bash
cp .env.example .env
docker compose up -d
```

## Access Endpoints

| Protocol / Tool | Host / URL | Port | Credentials |
| :--- | :--- | :--- | :--- |
| **AMQP Protocol** | `localhost:5672` | `5672` | `guest` / `guest` |
| **Management UI** | `http://localhost:15672` | `15672` | `guest` / `guest` |
