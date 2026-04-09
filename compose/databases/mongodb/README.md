# MongoDB + Mongo Express Docker Compose Stack

A ready-to-run MongoDB document database environment with root authentication, persistent volume, and Mongo Express web administration.

## Features
- **MongoDB 7.0+**: Document database configured with admin credentials.
- **Mongo Express**: Lightweight web-based administrative interface.
- **Data Persistence**: Preserves data in named volume `mongo_data`.
- **Healthcheck**: Uses `mongosh` ping command.

## Quick Start
```bash
cp .env.example .env
docker compose up -d
```

## Connection Details

| Service | Host / URL | Port | Credentials |
| :--- | :--- | :--- | :--- |
| **MongoDB** | `mongodb://localhost:27017` | `27017` | User: `mongoadmin` / Pass: `secret_mongo_password` |
| **Mongo Express** | `http://localhost:8083` | `8083` | Basic Auth: `admin` / `admin` |

## Connection String
```
mongodb://mongoadmin:secret_mongo_password@localhost:27017/?authSource=admin
```
