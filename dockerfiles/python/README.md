# Python Multi-Stage Dockerfile Template

A production-hardened multi-stage Dockerfile for modern Python applications (FastAPI, Flask, Django).

## Features
- **Multi-Stage Build**: Keeps build-essential and compiler tools out of the final image.
- **Pre-Isolated Virtualenv**: Dependencies are stored in `/opt/venv` and cleanly copied to the runtime image.
- **Security**: Runs under an unprivileged `appuser` (UID 10001).
- **Optimized Python Environment**: `PYTHONDONTWRITEBYTECODE=1` prevents `.pyc` clutter, and `PYTHONUNBUFFERED=1` ensures instant log flushing to stdout/stderr.

## Usage

### 1. Production Build
```bash
docker build -t my-python-app .
docker run -p 8000:8000 my-python-app
```

### 2. Development Mode (with Live Reload)
```bash
docker build -f Dockerfile.dev -t my-python-app:dev .
docker run -p 8000:8000 -v $(pwd):/app my-python-app:dev
```
