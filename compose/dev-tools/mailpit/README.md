# Mailpit Local Email Testing Stack

Mailpit is an email testing tool for developers with an SMTP server and a modern web UI. It captures all outbound emails from your apps so you can inspect them without sending emails to real inboxes.

## Quick Start
```bash
docker compose up -d
```

## Endpoints
- **SMTP Server**: `localhost:1025` (Configure in your backend `.env`, e.g. `SMTP_HOST=localhost`, `SMTP_PORT=1025`)
- **Web UI**: `http://localhost:8025`
