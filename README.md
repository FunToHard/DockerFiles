# Reusable Dockerfiles & Compose Stacks Library

A modular, production-ready collection of optimized **Dockerfiles** (multi-stage application runtimes) and **Docker Compose stacks** (databases, message queues, and developer tooling).

---

## Repository Catalog

### 1. Application Dockerfiles (`dockerfiles/`)

All Dockerfile templates follow industry best practices: multi-stage builds, non-root users, layer caching optimization, and minimal attack surfaces.

| Runtime / Language | Path | Key Highlights | Multi-Stage | Non-Root |
| :--- | :--- | :--- | :---: | :---: |
| **Node.js (TypeScript/JS)** | [`dockerfiles/nodejs/`](./dockerfiles/nodejs) | Node 22 Alpine, `dumb-init`, lockfile detection, Dev (`Dockerfile.dev`) | Yes | `node` (1000) |
| **Python (FastAPI/Flask)** | [`dockerfiles/python/`](./dockerfiles/python) | Python 3.12 Slim, isolated `/opt/venv`, Dev hot-reload (`Dockerfile.dev`) | Yes | `appuser` (10001) |
| **Go (Golang)** | [`dockerfiles/golang/`](./dockerfiles/golang) | Go 1.23 static binary on `scratch`, SSL certs, tzdata, <15MB size | Yes | `appuser` (10001) |
| **Frontend SPA (Vite/React/Vue)** | [`dockerfiles/frontend-spa/`](./dockerfiles/frontend-spa) | Node builder -> Nginx Alpine, gzip, SPA routing fallback, security headers | Yes | Nginx default |

---

### 2. Ready-to-Run Compose Stacks (`compose/`)

Every Compose stack is pre-configured with healthchecks, persistent volumes, environment templates (`.env.example`), and web management interfaces.

| Category | Stack | Path | Ports | Web UI / Tools |
| :--- | :--- | :--- | :--- | :--- |
| **Databases** | **MySQL 8.4 LTS** | [`compose/databases/mysql/`](./compose/databases/mysql) | `3306` | phpMyAdmin (`8080`), Auto-init SQL |
| **Databases** | **PostgreSQL 17** | [`compose/databases/postgres/`](./compose/databases/postgres) | `5432` | Adminer UI (`8081`), Auto-init SQL |
| **Databases** | **PostgreSQL 18+** | [`compose/databases/postgres/compose.pg18.yaml`](./compose/databases/postgres/compose.pg18.yaml) | `5432` | Uses official PR #1259 path structure |
| **Databases** | **Redis 7** | [`compose/databases/redis/`](./compose/databases/redis) | `6379` | Redis Commander UI (`8082`), AOF persistence |
| **Databases** | **MongoDB 7** | [`compose/databases/mongodb/`](./compose/databases/mongodb) | `27017` | Mongo Express UI (`8083`) |
| **Message Queues** | **RabbitMQ 3.13** | [`compose/message-queues/rabbitmq/`](./compose/message-queues/rabbitmq) | `5672` | Management Console (`15672`) |
| **Dev Tools** | **Mailpit** | [`compose/dev-tools/mailpit/`](./compose/dev-tools/mailpit) | `1025` | Webmail Inspector (`8025`) |

---

## Architectural Guidelines & Best Practices

1. **Security & Non-Root Execution**:
   Containers avoid running as `root`. Dockerfiles switch to unprivileged users (`node`, `appuser`, `10001:10001`) after system packages are installed.
2. **Layer Caching**:
   Dependency manifests (`package.json`, `requirements.txt`, `go.mod`) are copied before application code. Dependencies are cached unless lockfiles change.
3. **Automated Initialization Scripts**:
   Database stacks mount an `./init` directory into their respective `/docker-entrypoint-initdb.d` locations, allowing custom schemas and seeds to execute on fresh volumes automatically.
4. **Environment Isolation**:
   Every compose template includes a `.env.example`. Secrets and credentials are never hardcoded.

---

## Important Technical Notes

### PostgreSQL 18+ Volume Architecture (PR #1259)
In the official PostgreSQL Docker image starting from version 18:
- The internal data directory (`PGDATA`) transitioned from `/var/lib/postgresql/data` to a versioned path: `/var/lib/postgresql/MAJOR/docker` (or mounting the parent `/var/lib/postgresql`).
- If you run PostgreSQL 18+, use `compose.pg18.yaml` which implements the versioned mount point.
- For PostgreSQL 17 and earlier, standard `compose.yaml` is used.

### Docker Context
If deploying across remote or local contexts (such as `home`), switch context prior to spinning up stacks:
```bash
docker context use home
```

---

## Quick Start Example

Running a stack is as simple as:

```bash
# Navigate to desired stack
cd compose/databases/postgres

# Copy environment configuration
cp .env.example .env

# Start stack in background
docker compose up -d

# Check service status and healthcheck
docker compose ps
```
