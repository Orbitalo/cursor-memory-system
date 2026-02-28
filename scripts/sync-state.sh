#!/bin/bash
# ============================================================
# cursor-memory-system — Auto-Sync Script
# Runs every 15 min via cron on your server
# Updates STATE.md files with live data, commits and pushes
#
# Setup:
#   1. Copy to your server: /opt/my-brain/scripts/sync-state.sh
#   2. chmod +x sync-state.sh
#   3. Edit the CONFIGURATION section below
#   4. Add to crontab: */15 * * * * /opt/my-brain/scripts/sync-state.sh
# ============================================================

set -euo pipefail

# ─────────────────────────────────────────────────────
# CONFIGURATION — edit these values
# ─────────────────────────────────────────────────────

REPO="/opt/my-brain"                    # Path to your homelab-brain repo
GIT_REMOTE="http://YOUR_GIT_REMOTE"    # e.g. http://user:token@gitea.local/user/repo.git
GIT_BRANCH="main"

# Optional: Telegram alerts (leave empty to disable)
TG_TOKEN=""       # Your Telegram bot token
TG_CHAT_ID=""     # Your Telegram chat ID

# ─────────────────────────────────────────────────────
# HELPERS
# ─────────────────────────────────────────────────────

DATE=$(date '+%Y-%m-%d %H:%M')
CHANGED=0

log() { echo "[$(date '+%H:%M:%S')] $1"; }

tg_alert() {
    local msg="$1"
    [ -z "$TG_TOKEN" ] && return
    curl -s -X POST "https://api.telegram.org/bot${TG_TOKEN}/sendMessage" \
        -d "chat_id=${TG_CHAT_ID}" \
        -d "text=${msg}" > /dev/null 2>&1
}

cd "$REPO"
git pull --quiet 2>/dev/null || true

# ─────────────────────────────────────────────────────
# STATE COLLECTION
# Edit this section to collect your actual service data
# ─────────────────────────────────────────────────────

log "Collecting service status..."

# Example: Check if a systemd service is running
# SERVICE_STATUS=$(systemctl is-active your-service 2>/dev/null || echo "unknown")

# Example: Check a Docker container
# DOCKER_STATUS=$(docker inspect --format='{{.State.Status}}' your-container 2>/dev/null || echo "unknown")

# Example: Get disk usage
DISK_USAGE=$(df -h / | awk 'NR==2{print $5 " of " $2}')

# Example: Check HTTP endpoint
# HTTP_STATUS=$(curl -s -o /dev/null -w "%{http_code}" --connect-timeout 3 https://your-service.example.com || echo "unreachable")

# ─────────────────────────────────────────────────────
# WRITE STATE FILES
# Customize per project
# ─────────────────────────────────────────────────────

# Example: Infrastructure STATE
cat > "$REPO/infrastructure/STATE.md" << EOF
# Infrastructure — Live State
> Auto-generated: $DATE

## Server Status
| Resource | Value |
|----------|-------|
| Disk (/) | $DISK_USAGE |
| Last sync | $DATE |

## Services
| Service | Status |
|---------|--------|
| Example | $(systemctl is-active example 2>/dev/null || echo "not installed") |

EOF
CHANGED=1
log "Infrastructure STATE.md updated"

# Add more project STATE updates here following the same pattern

# ─────────────────────────────────────────────────────
# COMMIT AND PUSH
# ─────────────────────────────────────────────────────

if [ "$CHANGED" -eq 1 ]; then
    log "Committing changes..."
    git add -A
    git -c user.email="sync@homelab" -c user.name="Auto-Sync" \
        commit -m "Auto-Sync: $DATE" --quiet || true

    if git push "$GIT_REMOTE" "$GIT_BRANCH" --quiet 2>/tmp/git-push-err; then
        log "Push successful"
    else
        ERR=$(cat /tmp/git-push-err | head -1)
        log "Push FAILED: $ERR"
        tg_alert "⚠️ Git sync failed: ${ERR}"
    fi
else
    log "No changes"
fi

log "Sync complete"
