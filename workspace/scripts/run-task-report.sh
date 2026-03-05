#!/bin/bash

# Scan entire workspace for temporary and test files

echo "🔍 Scanning Workspace for Temporary Files"
echo "══════════════════════════════════════════════════════════════════"
echo ""

echo "📅 Current Time: $(date '+%Y-%m-%d %H:%M:%S')")
echo ""

cd /Users/jenny.chen/.openclaw/workspace

echo "Step 1: Scanning scripts/ directory..."
echo ""
echo "All shell scripts:"
ls -lh scripts/*.sh 2>/dev/null | awk '{print $9, $5}'

echo ""
echo "══════════════════════════════════════════════════════════════════"

echo ""
echo "Step 2: Scanning logs/ directory..."
echo ""
echo "All log files:"
find logs/ -type f -name "*.log" 2>/dev/null | head -20
echo ""

echo "Step 3: Scanning backup files..."
echo ""
echo "Backup files:"
find . -name "*.tar.gz" -type f 2>/dev/null
echo ""

echo "Step 4: Scanning temporary files..."
echo ""
echo "Temporary files:"
find . -name "*.tmp" -o -name "*.bak" -o -name "*.old" 2>/dev/null | head -10
echo ""

echo "Step 5: Scanning test directories..."
echo ""
echo "Test directories:"
find . -name "test-*" -type d 2>/dev/null | head -5
find . -name "*-test" -type d 2>/dev/null | head -5
echo ""

echo "Step 6: Scanning other temporary files..."
echo ""
echo "Files with temp in name:"
find . -name "*temp*" -type f 2>/dev/null | head -10
echo ""

echo "══════════════════════════════════════════════════════════════════"
echo "📊 Scan Complete"
echo "══════════════════════════════════════════════════════════════════"
