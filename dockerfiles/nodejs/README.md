# Node.js Multi-Stage Dockerfile Template

A production-ready, hardened multi-stage Dockerfile for Node.js (Express, Nest.js, Fastify, TypeScript).

## Features
- **Multi-Stage Build**: Keeps the runtime image minimal by separating compilation/devDependencies from production artifacts.
- **Package Manager Agnostic**: Auto-detects `package-lock.json`, `yarn.lock`, or `pnpm-lock.yaml`.
- **Security**: Runs under unprivileged `node` user (`USER node`).
- **Signal Handling**: Uses `dumb-init` for graceful `SIGTERM`/`SIGINT` shutdowns.
- **Layer Caching**: Copies lockfiles before code to maximize cache hits.

## Usage

### 1. Production Build
```bash
docker build -t my-node-app .
docker run -p 3000:3000 my-node-app
```

### 2. Development Mode (with Live Reload)
```bash
docker build -f Dockerfile.dev -t my-node-app:dev .
docker run -p 3000:3000 -v $(pwd):/app -v /app/node_modules my-node-app:dev
```
