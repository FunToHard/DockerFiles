# PostgreSQL + Adminer Docker Compose Stack

A modular, production-ready PostgreSQL stack featuring automated initialization scripts, healthchecks, and Adminer Web UI.

## Versions Supported
- **PostgreSQL 17** (Default, Production Stable): Standard data directory (`/var/lib/postgresql/data`).
- **PostgreSQL 18+** (`compose.pg18.yaml`): Adopts the official PR #1259 versioned directory structure (`/var/lib/postgresql/MAJOR/docker`).

---

### Important: The PostgreSQL 18 Directory Structure Change (PR #1259)

In the official PostgreSQL Docker image starting with version 18:
- The internal database data path (`PGDATA`) transitioned from the legacy `/var/lib/postgresql/data` to a versioned path: `/var/lib/postgresql/MAJOR/docker` (or mounting the parent `/var/lib/postgresql`).
- If you mount a volume to `/var/lib/postgresql/data` on PostgreSQL 18+, the container entrypoint will output an error pointing to PR #1259 because PostgreSQL expects data in the versioned subdirectory.
- This repository provides `compose.yaml` (for PG 17 and earlier) and `compose.pg18.yaml` (for PG 18+).

---

## Quick Start

### 1. Standard PostgreSQL 17 (Recommended)
```bash
cp .env.example .env
docker compose up -d
```

### 2. PostgreSQL 18
```bash
cp .env.example .env
docker compose -f compose.pg18.yaml up -d
```

## Connection Details

| Service | Host | Port | Credentials |
| :--- | :--- | :--- | :--- |
| **PostgreSQL** | `localhost` | `5432` | User: `postgres` / Pass: `postgres_secure_password` / DB: `app_db` |
| **Adminer UI** | `http://localhost:8081` | `8081` | System: `PostgreSQL`, Server: `postgres`, Username: `postgres` |

## Database Initialization
Any `.sql` or `.sh` script placed inside `./init/` will execute in alphabetical order the first time the database container is initialized. A sample script (`01-init.sql`) creating a UUID extension and a sample `users` table is included.

## Teardown
```bash
# Standard stop
docker compose down

# Stop and purge volume data
docker compose down -v
```
