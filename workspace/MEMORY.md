# 🧠 MEMORY.md - Long-Term Memory

This is a curated memory of significant events, learnings, and insights that are worth keeping long-term.

---

## Recent Sessions

### 2026-03-05 (Restored)
- Session with Jenny (沐辰)
- **Created**: Daily report system with email push integration
- **Report Requirements**:
  - Tool call list with counts
  - Config file changes with details
  - Token consumption statistics
  - Painting/drawing counts
- **Email System**: 163.com SMTP integration using Himalaya CLI
- **Status**: System code complete, awaiting configuration testing

### 2026-03-05 (Session with Jenny)
- **Core Need**: Daily tool usage and config change summary report
- Report requirements:
  - Tool call list with counts
  - Config file changes with details
  - Token consumption statistics
  - Painting/drawing counts
- **Email Push Integration**: Send reports to chenjingxian2002@163.com
- **Status**: Implementation planning and execution in progress

---

## Core Context

- **Assistant Identity**: Jenny - 研发效能产品专家
- **Human**: Jenny (chenjingxian2002@163.com)
- **Working Context**: OpenClaw workspace on MacBook Pro
- **Primary Interaction**: Web chat (Feishu)
- **Email**: chenjingxian2002@163.com (163.com SMTP)

---

## Key Learnings

### Session 2026-03-05 - Daily Report System
- Established basic logging structure for tool usage tracking
- Confirmed local file system write capabilities
- Need to design automated daily report generation system
- Should integrate with Feishu for report distribution

### Email Push Feature (2026-03-05)
- **Tool**: Himalaya CLI
- **SMTP**: smtp.163.com:465 (TLS)
- **Target**: chenjingxian2002@163.com
- **Schedule**: 08:55 (yesterday), 13:55 (morning), 20:55 (afternoon)
- **Status**: Code complete, awaiting configuration

### Critical - Backup System
- **Lesson Learned**: Must implement automatic backup immediately
- **Vulnerability**: All workspace files can be lost accidentally
- **Action Required**: Multi-location backup strategy

---

## System Architecture

### Monitoring Components
1. Tool Call Logger - Track all tool invocations
2. Config Change Monitor - Detect and record config modifications
3. Token Counter - Monitor token consumption
4. Report Generator - Aggregate daily statistics
5. Email Sender - Push reports to Jenny's email

### Data Storage
- Daily logs: `logs/YYYY-MM-DD.md`
- Aggregated reports: `reports/YYYY-MM-DD.md`
- Statistics: `stats/usage.json`
- Config changes: `logs/config-changes/YYYY-MM-DD.md`
- Memory: `MEMORY.md` (long-term), `memory/YYYY-MM-DD.md` (daily)

---

## Development Notes

### Current Setup
- Workspace: /Users/jenny.chen/.openclaw/workspace
- Memory: MEMORY.md (long-term), YYYY-MM-DD.md (daily)
- Tools: OpenClaw + Feishu integration + Himalaya email
- Schedule: Reports at 08:55, 13:55, 20:55

### Email Configuration
```bash
SMTP: smtp.163.com:465
User: chenjingxian2002@163.com
Encryption: TLS
```

### Next Steps
1. Configure Himalaya SMTP settings
2. Test email sending functionality
3. Set up cron jobs for automation
4. Verify delivery and error handling

---

## 🚨 Backup Strategy (CRITICAL)

### Why Backup is Essential
- All workspace files can be lost accidentally
- Memory is stored in files, not in my "brain"
- Session continuity depends on file persistence
- **Current Status**: NO BACKUP - VULNERABLE

### Immediate Backup Implementation (TO DO)
1. **Local Backup** - rsync to another directory
2. **Remote Backup** - Git repository
3. **Cloud Backup** - iCloud or other cloud storage
4. **Automated** - Cron job for scheduled backups
5. **Version Control** - Git for file versioning

### Backup Schedule
- **Hourly**: Incremental backup of modified files
- **Daily**: Full backup to remote
- **Weekly**: Archive backup
