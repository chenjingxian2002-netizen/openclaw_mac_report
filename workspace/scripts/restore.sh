#!/bin/bash

# Emergency Restore Script for OpenClaw Workspace

BACKUP_DIR="/Users/jenny.chen/.openclaw/backups"

echo "🚨 EMERGENCY RESTORE SCRIPT"
echo "══════════════════════════════════════════════════════════════════"
echo ""

# Check if backup directory exists
if [ ! -d "$BACKUP_DIR" ]; then
    echo "❌ ERROR: Backup directory not found: $BACKUP_DIR"
    echo "   Please run backup script first: ./scripts/backup-now.sh"
    exit 1
fi

# List available backups
echo "📦 Available Backups:"
echo "══════════════════════════════════════════════════════════════════"
ls -lh "$BACKUP_DIR"/workspace-*.tar.gz 2>/dev/null || echo "No backups found in $BACKUP_DIR"
echo ""

# Ask user to select backup
read -p "Enter backup filename (e.g., workspace-2026-03-05-11-00-00.tar.gz): " backup_file

if [ ! -f "$BACKUP_DIR/$backup_file" ]; then
    echo "❌ ERROR: Backup file not found: $backup_file"
    exit 1
fi

echo ""
echo "⚠️  WARNING: This will overwrite ALL files in the workspace!"
read -p "Are you sure? Type 'YES' to confirm: " confirm

if [ "$confirm" != "YES" ]; then
    echo "❌ Cancelled. No changes made."
    exit 0
fi

echo ""
echo "📦 Restoring backup: $backup_file"
echo "   Backup location: $BACKUP_DIR/$backup_file"
echo "   Workspace: /Users/jenny.chen/.openclaw/workspace"
echo ""

# Extract backup
cd /Users/jenny.chen/.openclaw/workspace
tar -xzf "$BACKUP_DIR/$backup_file"

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ RESTORE SUCCESSFUL!"
    echo ""
    echo "📋 Restored files:"
    tar -tzf "$BACKUP_DIR/$backup_file" | head -20
    echo "   ..."
    echo ""
    echo "🚨 IMPORTANT: Verify the restore was successful!"
    echo "   Check: MEMORY.md, IDENTITY.md, USER.md"
    echo ""
else
    echo ""
    echo "❌ RESTORE FAILED!"
    echo "   Check the error messages above"
    exit 1
fi

echo "══════════════════════════════════════════════════════════════════"
