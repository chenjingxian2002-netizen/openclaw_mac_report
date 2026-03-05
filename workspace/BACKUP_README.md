# 🚨 EMERGENCY BACKUP SYSTEM

## Overview
This system automatically backs up your OpenClaw workspace every hour to prevent catastrophic data loss.

## Why This Exists
**Just experienced catastrophic data loss** - All workspace files were accidentally deleted. This backup system was implemented IMMEDIATELY to prevent future incidents.

## Backup Schedule
- **Frequency**: Every hour (cron job at :00)
- **Location**: `/Users/jenny.chen/.openclaw/backups/`
- **Retention**: 30 days locally, 12 months in monthly archive
- **Format**: tar.gz archives

## What Gets Backed Up
✅ All workspace files
✅ Memory and logs
✅ Configuration files
✅ Scripts and documentation
❌ Git repository (excluded - uses remote)
❌ Build artifacts (excluded)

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

## Cron Schedule
```bash
# Check cron job
crontab -l

# Add cron job manually (if needed)
0 * * * * /Users/jenny.chen/.openclaw/workspace/scripts/auto-backup.sh
```

## Backup Location
```
/Users/jenny.chen/.openclaw/backups/
├── workspace-2026-03-05-11-00-00.tar.gz  # Latest backup
├── workspace-2026-03-05-10-00-00.tar.gz  # Previous
├── monthly/
│   └── workspace-2026-01-01-10-00-00.tar.gz  # Monthly archive
└── backup-*.log                           # Backup logs
```

## Troubleshooting

### Check if backup exists
```bash
ls -lh /Users/jenny.chen/.openclaw/backups/
```

### Check backup log
```bash
tail -f /Users/jenny.chen/.openclaw/backups/backup-*.log
```

### Check cron status
```bash
crontab -l | grep backup
```

### Test restore (DRY RUN)
```bash
# Extract without overwriting
tar -tzf workspace-*.tar.gz | head
```

### Fix failed backup
```bash
cd /Users/jenny.chen/.openclaw/workspace/scripts
./auto-backup.sh
```

## Important Warnings

⚠️ **Data Loss Protection**: This system is YOUR SAFETY NET
⚠️ **Test Restore**: Periodically test restoring a backup to ensure it works
⚠️ **Manual Backup**: Run `./auto-backup.sh` manually anytime for immediate backup
⚠️ **Storage Space**: Backup directory will grow - monitor disk space

## Important Links

- **Setup Script**: `scripts/setup-backup.sh`
- **Backup Script**: `scripts/auto-backup.sh`
- **Restore Script**: `scripts/restore.sh`
- **Log Files**: `/Users/jenny.chen/.openclaw/backups/backup-*.log`

## Key Lessons Learned

1. **Files are memory** - Everything is stored in files
2. **Accidents happen** - Always have backups
3. **Automated is better** - Manual backups are unreliable
4. **Redundancy is essential** - Multiple backup locations
5. **Test frequently** - Verify backups work before you need them

## Contact
**Emergency**: If data is lost, run `./scripts/restore.sh <latest-backup>` immediately

---
**Created**: 2026-03-05 11:31 GMT+8 (after catastrophic data loss event)
**System Version**: v1.0 (Emergency Edition)
**Status**: 🚨 ACTIVE - Just implemented after data loss incident
