# MySQL + phpMyAdmin Docker Compose Stack

A production-ready, modular MySQL stack with built-in healthchecks, persistent storage, initialization script mounting, and optional phpMyAdmin Web GUI.

## Features
- **MySQL 8.4 LTS** default (configurable via `.env`).
- **phpMyAdmin** for easy web-based database management.
- **Auto-Initialization**: Any `.sql` or `.sh` files in `./init/` run automatically on initial startup.
- **Healthcheck**: Uses `mysqladmin ping` with retry and start period logic.
- **Persistent Storage**: Data stored in a named Docker volume (`mysql_data`).

## Quick Start

1. **Copy the environment configuration**:
   ```bash
   cp .env.example .env
   ```
2. **Start the containers**:
   ```bash
   docker compose up -d
   ```
3. **Verify running services**:
   ```bash
   docker compose ps
   ```

## Connection Details

| Service | Host | Port | Credentials |
| :--- | :--- | :--- | :--- |
| **MySQL** | `localhost` | `3306` | User: `dev_user` / Password: `user_secure_password`<br>Root: `root` / Password: `root_secure_password` |
| **phpMyAdmin** | `http://localhost:8080` | `8080` | Login with MySQL user or root credentials |

## Database Initialization
To pre-populate tables or run migrations on the very first boot:
- Place any `.sql` or `.sh` script into the `./init/` folder.
- Scripts are run in alphabetical order when the volume is empty.

## Stopping & Teardown
- Stop containers: `docker compose down`
- Stop and wipe all database data: `docker compose down -v`
