# Redis + Redis Commander Docker Compose Stack

A persistent, secure Redis cache and key-value store with web-based inspection UI.

## Features
- **Redis 7 Alpine**: Lightweight and secure.
- **Append-Only File (AOF) Persistence**: Prevents data loss across container restarts.
- **Password Authentication**: Secured by default.
- **Redis Commander UI**: Web interface to inspect keys, TTLs, and data types.
- **Healthcheck**: Automated ping check verifying authentication and service response.

## Quick Start
```bash
cp .env.example .env
docker compose up -d
```

## Connection Details

| Service | Host | Port | Auth |
| :--- | :--- | :--- | :--- |
| **Redis Server** | `localhost` | `6379` | Password: `redis_secure_password` |
| **Redis Commander** | `http://localhost:8082` | `8082` | Auto-connected |

## Testing with redis-cli
```bash
docker exec -it redis_container redis-cli -a redis_secure_password ping
```
