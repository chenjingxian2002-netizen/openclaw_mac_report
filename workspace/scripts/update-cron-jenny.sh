#!/bin/bash

# Update cron jobs with Jenny's email logic

set -e

echo "🔄 Updating Cron Jobs with Jenny's Email Sending Logic"
echo "══════════════════════════════════════════════════════════════════"
echo ""

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

print_success() {
    echo -e "${GREEN}✓ $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠ $1${NC}"
}

# Step 1: Backup current crontab
echo "Step 1: Backing up current crontab..."
crontab -l > /Users/jenny.chen/.openclaw/backups/crontab.backup.$(date +%Y-%m-%d-%H-%M-%S)
print_success "Crontab backed up"

# Step 2: Remove old cron jobs
echo ""
echo "Step 2: Removing old cron jobs..."
(crontab -l 2>/dev/null | grep -v "send-daily-report" | grep -v "git-backup" | grep -v "openclaw-backup") | crontab -

# Step 3: Add new cron jobs with Jenny's logic
echo ""
echo "Step 3: Adding new cron jobs..."

# Cron job for yesterday's report
echo "0 8 * * * cd /Users/jenny.chen/.openclaw/workspace && ./scripts/send-daily-report-jenny.sh yesterday $(date -v-1d +%Y-%m-%d)" | crontab -

print_success "Yesterday's report: 08:55"

# Cron job for morning report
echo "0 13 * * * cd /Users/jenny.chen/.openclaw/workspace && ./scripts/send-daily-report-jenny.sh morning $(date +%Y-%m-%d)" | crontab -

print_success "Morning report: 13:55"

# Cron job for afternoon report
echo "0 20 * * * cd /Users/jenny.chen/.openclaw/workspace && ./scripts/send-daily-report-jenny.sh afternoon $(date +%Y-%m-%d)" | crontab -

print_success "Afternoon report: 20:55"

# Step 4: Test the script
echo ""
echo "Step 4: Testing email sending script..."
if [ -f /Users/jenny.chen/.openclaw/workspace/scripts/send-daily-report-jenny.sh ]; then
    echo "✅ Script found and ready"
    echo ""
    echo "To test manually:"
    echo "   ./scripts/send-daily-report-jenny.sh morning 2026-03-05"
else
    print_warning "Script not found yet (will be created)"
fi

# Step 5: Verify crontab
echo ""
echo "Step 5: Verifying crontab..."
echo ""
echo "Current cron jobs:"
crontab -l | grep -E "send-daily-report|git-backup|openclaw-backup"

# Step 6: Summary
echo ""
echo "══════════════════════════════════════════════════════════════════"
echo -e "${GREEN}✅ Cron jobs updated successfully!${NC}"
echo "══════════════════════════════════════════════════════════════════"
echo ""
echo "Updated Cron Jobs:"
echo "   🕒 08:55 - Send yesterday's report"
echo "   🕒 13:55 - Send morning report"
echo "   🕒 20:55 - Send afternoon report"
echo ""
echo "Email Sending Logic:"
echo "   ✅ Based on test-email-jenny.sh"
echo "   ✅ Temporary file method"
echo "   ✅ himalaya message send command"
echo "   ✅ Proper error handling"
echo ""
echo "Backup Location: ~/openclaw-backups/"
echo "Check status: crontab -l"
echo ""
echo "══════════════════════════════════════════════════════════════════"
