# Setup Guide

## Option A: Minimal (10 minutes, no server needed)

This gives you the core benefit: AI remembers your project context between sessions.

### Step 1: Get the templates

```bash
git clone https://github.com/Orbitalo/cursor-memory-system.git
```

Or simply download the `templates/` folder manually.

### Step 2: Set up `.cursorrules`

Copy `templates/cursorrules-template` to the **root of your Cursor workspace** and rename it to `.cursorrules`:

```bash
cp templates/cursorrules-template /path/to/your/workspace/.cursorrules
```

Edit it: replace the example rows in the routing table with your actual projects.

### Step 3: Create your first STATE.md

```bash
mkdir -p /path/to/your/workspace/my-project
cp templates/STATE-template.md /path/to/your/workspace/my-project/STATE.md
```

Fill it in with your project's actual details: server IPs, credentials, tech stack, current status.

### Step 4: Restart Cursor

That's it. On next session start, Cursor reads `.cursorrules` and knows where to look.

**Test it:** Open a new Cursor chat and ask something about your project. The AI should answer without asking for context.

---

## Option B: Full Setup with Auto-Sync (30 minutes, Linux server required)

This adds automatic live updates: STATE.md files reflect real-time service status.

### Prerequisites

- Linux server (Debian/Ubuntu recommended)
- Git repository (GitHub, Gitea, Forgejo, GitLab, etc.)
- Cron access on the server

### Step 1: Create your brain repository

```bash
# On your server
mkdir -p /opt/my-brain/{scripts,infrastructure,project-a}
cd /opt/my-brain
git init
git remote add origin YOUR_GIT_REPO_URL
```

### Step 2: Copy files

```bash
cp /path/to/cursor-memory-system/templates/cursorrules-template /opt/my-brain/.cursorrules
cp /path/to/cursor-memory-system/templates/STATE-template.md /opt/my-brain/infrastructure/STATE.md
cp /path/to/cursor-memory-system/scripts/sync-state.sh /opt/my-brain/scripts/
chmod +x /opt/my-brain/scripts/sync-state.sh
```

### Step 3: Configure the sync script

Edit `/opt/my-brain/scripts/sync-state.sh`:

```bash
# Set your repo path
REPO="/opt/my-brain"

# Set your git remote (with credentials if needed)
GIT_REMOTE="https://YOUR_TOKEN@github.com/yourname/your-brain-repo.git"

# Optional: Telegram alerts
TG_TOKEN="your-bot-token"
TG_CHAT_ID="your-chat-id"
```

Customize the STATE COLLECTION section to query your actual services.

### Step 4: Add to crontab

```bash
crontab -e
```

Add this line:
```
*/15 * * * * /opt/my-brain/scripts/sync-state.sh >> /var/log/brain-sync.log 2>&1
```

### Step 5: Connect Cursor

In Cursor settings, set your workspace to `/opt/my-brain` (or create a symlink).

Alternatively, clone your brain repo to your local machine and keep it synced with `git pull`.

---

## Troubleshooting

### AI ignores `.cursorrules`

- Make sure the file is in the **root** of your Cursor workspace (not a subfolder)
- Check that Cursor has the file indexed (try `Ctrl+P` and type `.cursorrules`)
- Some Cursor versions need a restart after adding new root files

### Auto-sync not running

```bash
# Check cron is running
systemctl status cron

# Test the script manually
bash /opt/my-brain/scripts/sync-state.sh

# Check logs
tail -f /var/log/brain-sync.log
```

### Git push failing

Make sure your `GIT_REMOTE` includes authentication:
```bash
# GitHub with token
GIT_REMOTE="https://ghp_YOURTOKEN@github.com/yourname/repo.git"

# Gitea/Forgejo with token
GIT_REMOTE="http://username:TOKEN@your-gitea.local/username/repo.git"
```

---

## Tips

**Keep STATE.md files focused.** They should contain what the AI needs for the *current task* — not a full history. Move old entries to a `CHANGELOG.md` if needed.

**Use the routing table actively.** When you start a new task, tell the AI which project you're working on. It will load the right STATE.md automatically.

**One STATE.md per concern.** Don't mix infrastructure and application details. Separate files → better routing → less context waste.
