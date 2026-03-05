#!/bin/bash

# 🚨 EMERGENCY BACKUP SYSTEM
# Automated backup for OpenClaw workspace to prevent catastrophic data loss

set -e

# Configuration
WORKSPACE="/Users/jenny.chen/.openclaw/workspace"
BACKUP_DIR="/Users/jenny.chen/my_claw/backups"
LOG_FILE="$BACKUP_DIR/backup-$(date +%Y-%m-%d-%H-%M-%S).log"
RETENTION_DAYS=30
RETENTION_MONTHS=12

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Logging function
log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" | tee -a "$LOG_FILE"
}

# Error handler
error_handler() {
    log "${RED}❌ ERROR: $1${NC}"
    exit 1
}

# Check workspace exists
check_workspace() {
    if [ ! -d "$WORKSPACE" ]; then
        error_handler "Workspace directory not found: $WORKSPACE"
    fi
}

# Create backup directory if not exists
create_backup_dir() {
    mkdir -p "$BACKUP_DIR"
    log "${GREEN}✓ Backup directory ready: $BACKUP_DIR${NC}"
}

# Create archive
create_archive() {
    local backup_name="workspace-$(date +%Y-%m-%d-%H-%M-%S).tar.gz"
    local backup_path="$BACKUP_DIR/$backup_name"

    log "${YELLOW}📦 Creating backup archive...${NC}"

    # Create archive
    tar -czf "$backup_path" -C "$WORKSPACE" \
        --exclude='backups' \
        --exclude='.git' \
        --exclude='.DS_Store' \
        --exclude='node_modules' \
        . 2>&1 | tee -a "$LOG_FILE"

    # Check archive size
    local size=$(du -h "$backup_path" | cut -f1)
    log "${GREEN}✓ Backup created: $backup_name (Size: $size)${NC}"
}

# Cleanup old backups
cleanup_old_backups() {
    log "${YELLOW}🧹 Cleaning up old backups...${NC}"

    # Delete backups older than retention days
    find "$BACKUP_DIR" -name "workspace-*.tar.gz" -mtime +$RETENTION_DAYS -delete
    log "✓ Deleted backups older than $RETENTION_DAYS days"

    # Delete backups older than retention months (monthly archive)
    local monthly_dir="$BACKUP_DIR/monthly"
    mkdir -p "$monthly_dir"

    find "$BACKUP_DIR" -name "workspace-*.tar.gz" -mtime +$((RETENTION_MONTHS * 30)) -exec mv {} "$monthly_dir/" \;
    log "✓ Moved backups older than $RETENTION_MONTHS months to monthly archive"
}

# Copy to remote (GitHub/GitLab - if configured)
copy_to_remote() {
    log "${YELLOW}☁️  Copying to remote repository...${NC}"

    # Check if git repo exists
    if [ -d "$WORKSPACE/.git" ]; then
        cd "$WORKSPACE"

        # Add all files
        git add .

        # Commit with backup message
        git commit -m "Automated backup - $(date '+%Y-%m-%d %H:%M:%S')"

        # Push to remote (if configured)
        git push 2>&1 | tee -a "$LOG_FILE"

        log "${GREEN}✓ Remote copy successful${NC}"
    else
        log "${YELLOW}⚠️  No git repository found. Skipping remote copy.${NC}"
        log "${YELLOW}⚠️  Run: git init && git add . && git commit -m 'Initial commit' && git remote add origin <your-repo-url> && git push${NC}"
    fi
}

# Send notification (optional)
send_notification() {
    # This is a template - implement your preferred notification method
    # Examples: email, slack, telegram, etc.

    local backup_size=$(du -h "$BACKUP_DIR/workspace-*.tar.gz" | tail -1 | cut -f1)

    log "${GREEN}✅ Backup complete: $backup_size${NC}"
    log "📊 Backup log: $LOG_FILE"
}

# Main backup function
main() {
    log "══════════════════════════════════════════════════════════════════"
    log "🚨 EMERGENCY BACKUP SYSTEM - Started"
    log "══════════════════════════════════════════════════════════════════"

    check_workspace
    create_backup_dir
    create_archive
    cleanup_old_backups
    copy_to_remote
    send_notification

    log "══════════════════════════════════════════════════════════════════"
    log "✅ EMERGENCY BACKUP SYSTEM - Complete"
    log "══════════════════════════════════════════════════════════════════"
}

# Run main function
main
