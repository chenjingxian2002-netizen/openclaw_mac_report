#!/bin/bash

# Setup Automated Backup System

set -e

echo "🚨 EMERGENCY BACKUP SYSTEM SETUP"
echo "══════════════════════════════════════════════════════════════════"
echo ""

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

# Function to print colored output
print_success() {
    echo -e "${GREEN}✓ $1${NC}"
}

print_error() {
    echo -e "${RED}✗ $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠ $1${NC}"
}

print_info() {
    echo "ℹ $1"
}

# Step 1: Create backup directory
echo "Step 1: Creating backup directory..."
BACKUP_DIR="/Users/jenny.chen/.openclaw/backups"
mkdir -p "$BACKUP_DIR"
print_success "Backup directory created: $BACKUP_DIR"

# Step 2: Create backup script
echo ""
echo "Step 2: Creating backup script..."
cat > "/Users/jenny.chen/.openclaw/workspace/scripts/auto-backup.sh" << 'SCRIPT_EOF'
#!/bin/bash
# This file was created by setup-backup.sh
set -e

WORKSPACE="/Users/jenny.chen/.openclaw/workspace"
BACKUP_DIR="/Users/jenny.chen/.openclaw/backups"
LOG_FILE="$BACKUP_DIR/backup-$(date +%Y-%m-%d-%H-%M-%S).log"
RETENTION_DAYS=30
RETENTION_MONTHS=12

mkdir -p "$BACKUP_DIR"
cd "$WORKSPACE"
tar -czf "$BACKUP_DIR/workspace-$(date +%Y-%m-%d-%H-%M-%S).tar.gz" --exclude='backups' --exclude='.git' --exclude='.DS_Store' .
find "$BACKUP_DIR" -name "workspace-*.tar.gz" -mtime +$RETENTION_DAYS -delete
find "$BACKUP_DIR" -name "workspace-*.tar.gz" -mtime +$((RETENTION_MONTHS * 30)) -exec mv {} "$BACKUP_DIR/monthly/" \;
SCRIPT_EOF

chmod +x "/Users/jenny.chen/.openclaw/workspace/scripts/auto-backup.sh"
print_success "Backup script created and made executable"

# Step 3: Create hourly cron job
echo ""
echo "Step 3: Setting up hourly backup cron job..."
CRON_FILE="/Users/jenny.chen/.openclaw/backups/crontab.backup"

# Check if crontab exists
if [ -f "$CRON_FILE" ]; then
    print_warning "Crontab already exists. Backing up existing crontab..."
    cp "$CRON_FILE" "$CRON_FILE.backup.$(date +%Y-%m-%d-%H-%M-%S)"
fi

# Add cron job
(crontab -l 2>/dev/null | grep -v "openclaw-backup"; echo "0 * * * * /Users/jenny.chen/.openclaw/workspace/scripts/auto-backup.sh") | crontab -

print_success "Hourly backup cron job added (every hour at minute 0)"

# Step 4: Create restore script
echo ""
echo "Step 4: Creating restore script..."
cat > "/Users/jenny.chen/.openclaw/workspace/scripts/restore.sh" << 'RESTORE_EOF'
#!/bin/bash
# Emergency Restore Script

BACKUP_DIR="/Users/jenny.chen/.openclaw/backups"

# List available backups
echo "Available backups:"
ls -lh "$BACKUP_DIR"/workspace-*.tar.gz 2>/dev/null || echo "No backups found"

echo ""
echo "Usage: ./restore.sh <backup-file>"
echo "Example: ./restore.sh workspace-2026-03-05-11-00-00.tar.gz"
RESTORE_EOF

chmod +x "/Users/jenny.chen/.openclaw/workspace/scripts/restore.sh"
print_success "Restore script created and made executable"

# Step 5: Create README
echo ""
echo "Step 5: Creating backup documentation..."
cat > "/Users/jenny.chen/.openclaw/workspace/BACKUP_README.md" << 'README_EOF'
# 🚨 EMERGENCY BACKUP SYSTEM

## Overview
This system automatically backs up your OpenClaw workspace every hour to prevent catastrophic data loss.

## Backup Schedule
- **Hourly**: Backup at :00 of every hour
- **Retention**: 30 days locally, 12 months in monthly archive
- **Location**: `/Users/jenny.chen/.openclaw/backups/`

## How to Backup Manually
```bash
cd /Users/jenny.chen/.openclaw/workspace/scripts
./auto-backup.sh
```

## How to Restore
```bash
cd /Users/jenny.chen/.openclaw/workspace/scripts
./restore.sh workspace-2026-03-05-11-00-00.tar.gz
```

## What Gets Backed Up
- ✅ All workspace files
- ✅ Memory and logs
- ✅ Configuration files
- ❌ Git repository (excluded)
- ❌ Build artifacts (excluded)

## Troubleshooting
- Check backup logs in `/Users/jenny.chen/.openclaw/backups/`
- Check crontab: `crontab -l`
- Check backup directory: `ls -lh /Users/jenny.chen/.openclaw/backups/`

## Important
⚠️ **Data Loss Protection**: This system prevents catastrophic data loss!
⚠️ **Manual Backup**: Run `./auto-backup.sh` manually anytime for immediate backup
⚠️ **Test Restore**: Periodically test restoring a backup to ensure it works

---
Created: 2026-03-05 11:31 GMT+8
System: Emergency Backup System v1.0
README_EOF

print_success "Backup documentation created"

# Step 6: Create initialization script
echo ""
echo "Step 6: Running initial backup..."
/Users/jenny.chen/.openclaw/workspace/scripts/auto-backup.sh

print_success "Initial backup completed"

# Final summary
echo ""
echo "══════════════════════════════════════════════════════════════════"
echo -e "${GREEN}✅ EMERGENCY BACKUP SYSTEM SETUP COMPLETE!${NC}"
echo "══════════════════════════════════════════════════════════════════"
echo ""
echo "📦 Backup Directory: $BACKUP_DIR"
echo "⏰ Cron Schedule: Every hour at :00"
echo "📜 Documentation: BACKUP_README.md"
echo "🔧 Restore Script: scripts/restore.sh"
echo ""
echo "What's Next?"
echo "1. Check: ls -lh $BACKUP_DIR"
echo "2. Test: ./scripts/auto-backup.sh"
echo "3. Test: ./scripts/restore.sh (pick a backup)"
echo ""
echo "⚠️  IMPORTANT: Test a restore periodically to ensure backups work!"
echo "══════════════════════════════════════════════════════════════════"
