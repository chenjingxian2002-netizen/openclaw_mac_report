#!/bin/bash

# Test Official OpenClaw Backup Skill

set -e

echo "🧪 Testing Official OpenClaw Backup Skill"
echo "══════════════════════════════════════════════════════════════════"
echo ""

BACKUP_SCRIPT="/Users/jenny.chen/.openclaw/workspace/skills/openclaw-backup/scripts/backup.sh"

# Check if backup script exists
if [ ! -f "$BACKUP_SCRIPT" ]; then
    echo "❌ Backup script not found: $BACKUP_SCRIPT"
    exit 1
fi

echo "✅ Backup script found"
echo ""

# Make executable
chmod +x "$BACKUP_SCRIPT"
echo "✅ Script is executable"
echo ""

# Run backup
echo "📦 Running backup..."
echo ""

"$BACKUP_SCRIPT"

BACKUP_EXIT=$?

echo ""
if [ $BACKUP_EXIT -eq 0 ]; then
    echo "✅ Backup completed successfully!"
    echo ""

    # List backups
    BACKUP_DIR="$HOME/openclaw-backups"
    echo "📁 Backups in $BACKUP_DIR:"
    ls -lh "$BACKUP_DIR"/openclaw-*.tar.gz 2>/dev/null | tail -5

    echo ""
    echo "✅ Official backup skill is working perfectly!"
    echo "   Now I will delete my custom backup system and use this instead."
else
    echo "❌ Backup failed"
    echo "   Exit code: $BACKUP_EXIT"
    exit 1
fi

echo ""
echo "══════════════════════════════════════════════════════════════════"
