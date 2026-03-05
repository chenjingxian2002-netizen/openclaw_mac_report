#!/bin/bash

# Emergency backup right NOW - create immediate backup before any more changes

WORKSPACE="/Users/jenny.chen/.openclaw/workspace"
BACKUP_DIR="/Users/jenny.chen/.openclaw/backups"

echo "🚨 EMERGENCY BACKUP - NOW!"
echo "══════════════════════════════════════════════════════════════════"
echo "Creating immediate backup to prevent data loss..."
echo ""

mkdir -p "$BACKUP_DIR"
cd "$WORKSPACE"

backup_name="workspace-EMERGENCY-$(date +%Y-%m-%d-%H-%M-%S).tar.gz"
backup_path="$BACKUP_DIR/$backup_name"

echo "📦 Creating backup: $backup_name"
tar -czf "$backup_path" -C "$WORKSPACE" \
    --exclude='backups' \
    --exclude='.git' \
    --exclude='.DS_Store' \
    --exclude='node_modules' \
    .

if [ -f "$backup_path" ]; then
    size=$(du -h "$backup_path" | cut -f1)
    echo ""
    echo "✅ SUCCESS! Backup created:"
    echo "   📁 Path: $backup_path"
    echo "   📊 Size: $size"
    echo ""
    echo "📦 Contents:"
    tar -tzf "$backup_path" | head -20
    echo "   ..."
    echo ""
    echo "🚨 Backup complete! Workspace is now protected."
    echo "   If you lose files again, run: ./scripts/restore.sh $backup_name"
else
    echo "❌ FAILED! Backup creation failed!"
    exit 1
fi
