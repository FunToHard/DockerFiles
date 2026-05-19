# Frontend Single-Page App (SPA) Dockerfile Template

A production-grade multi-stage Dockerfile serving React, Vue, Angular, or Svelte static builds via a tuned Nginx Alpine instance.

## Features
- **Multi-Stage Build**: Keeps all Node.js and build tools out of the final runtime web server.
- **Client-Side Routing**: Includes Nginx `try_files $uri $uri/ /index.html;` so deep linking in React Router / Vue Router works properly without 404s.
- **Gzip Compression**: Compresses JS, CSS, JSON, and SVG assets on the fly.
- **Security Headers**: Injects `X-Frame-Options`, `X-Content-Type-Options`, and `Referrer-Policy`.
- **Static Asset Caching**: 1-year cache headers on fingerprinted assets (`/assets/*.js`, etc.).
- **Healthcheck**: Built-in `/healthz` endpoint with `wget` health monitoring.

## Usage

```bash
docker build -t my-frontend-app .
docker run -p 80:80 my-frontend-app
```
