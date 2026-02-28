# STATE: My Blog
**Last updated: 2026-02-28**

## Status
✅ Running on production

## Access
| What      | Value                               |
|-----------|-------------------------------------|
| URL       | https://myblog.example.com          |
| WP-Admin  | https://myblog.example.com/wp-admin |
| Login     | admin / your-password-here          |
| Server    | 192.168.1.10                        |
| SSH       | ssh user@192.168.1.10               |

## Stack
```
wordpress    WordPress 6.4 + MySQL 8    :80
mysql        MySQL 8                    :3306 (internal)
```

## Key Paths
- Install: /opt/wordpress/
- Config: /opt/wordpress/.env
- Uploads: /opt/wordpress/data/uploads/

## Commands
```bash
# Status
cd /opt/wordpress && docker compose ps

# Logs
docker logs wordpress -f

# Restart
docker compose restart wordpress
```

## Current State
- 12 published articles
- RSS auto-poster: active, 3 feeds configured
- Next planned article: "My homelab journey"

## Changelog
- 2026-02-28: RSS poster configured, 3 feeds active
- 2026-02-15: WordPress installed and configured
