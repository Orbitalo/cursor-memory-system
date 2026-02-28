# STATE: [Project Name]
**Last updated: [DATE]**

---

## Status

✅ / ⚠️ / ❌ **[One-line status summary]**

---

## Access

| What        | Value                              |
|-------------|------------------------------------|
| URL         | https://yourproject.example.com    |
| Admin URL   | https://yourproject.example.com/admin |
| Login       | username / password                |
| Server IP   | 192.168.x.x                       |
| SSH         | ssh user@192.168.x.x              |

---

## Stack

```
[Service name]    [Technology]    [Port]
[Service name]    [Technology]    [Port]
[Service name]    [Technology]    [Port]
```

Example:
```
web-app       Node.js / Express    :3000
database      PostgreSQL 15        :5432
cache         Redis 7              :6379
reverse-proxy Nginx                :80/:443
```

---

## Key Paths

| What       | Path                        |
|------------|-----------------------------|
| App        | /opt/your-app/              |
| Config     | /opt/your-app/.env          |
| Data       | /opt/your-app/data/         |
| Logs       | /opt/your-app/logs/         |

---

## Commands

```bash
# Status
cd /opt/your-app && docker compose ps

# Logs
docker logs your-container -f

# Restart
docker compose restart

# Deploy (after code change)
git pull && docker compose build && docker compose up -d
```

---

## Current Development State

- Last completed: [what was last finished]
- In progress: [what is being worked on]
- Next up: [what comes next]
- Known issues: [any open bugs or problems]

---

## Architecture Notes

[Anything the AI should know about design decisions, constraints, or quirks]

Example:
- Uses Cloudflare Tunnel — no ports are open on the firewall
- Database backups run daily at 03:00 via cron
- Environment variables are in .env — never committed to git

---

## Changelog

- [DATE]: [what changed]
- [DATE]: [what changed]
