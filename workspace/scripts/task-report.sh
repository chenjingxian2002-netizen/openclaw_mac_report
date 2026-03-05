#!/bin/bash

# Task Progress Reporter - Execute any command and report back

# Usage: ./task-report.sh "Your task description" "command"

TASK_DESC="${1:-Running task}"
COMMAND="${2:-echo 'Task completed'}"

echo "══════════════════════════════════════════════════════════════════"
echo "📊 TASK EXECUTION REPORT"
echo "══════════════════════════════════════════════════════════════════"
echo ""
echo "📋 Task Description: $TASK_DESC"
echo "⏰ Start Time: $(date '+%Y-%m-%d %H:%M:%S')"
echo ""
echo "Executing: $COMMAND"
echo "───────────────────────────────────────────────────────────────────"

# Execute command
eval $COMMAND

EXIT_CODE=$?
END_TIME=$(date '+%Y-%m-%d %H:%M:%S')

echo ""
echo "══════════════════════════════════════════════════════════════════"
echo "📊 EXECUTION RESULT"
echo "══════════════════════════════════════════════════════════════════"
echo ""
echo "⏰ End Time: $END_TIME"
echo "⏱️  Duration: $(date -u -d "0 $END_TIME sec - 0 $START_TIME sec" '+%H:%M:%S') 2>/dev/null || echo 'Unknown'"
echo "✅ Exit Code: $EXIT_CODE"
echo ""
echo "───────────────────────────────────────────────────────────────────"

if [ $EXIT_CODE -eq 0 ]; then
    echo "✅ TASK COMPLETED SUCCESSFULLY"
else
    echo "❌ TASK FAILED"
    echo ""
    echo "🔍 Failure Analysis:"
    echo "   - Command: $COMMAND"
    echo "   - Exit Code: $EXIT_CODE"
    echo "   - Error: $? (unknown)"

    # Try to get more error info
    if [ $EXIT_CODE -eq 1 ]; then
        echo "   - Common Cause: Command not found or invalid syntax"
        echo "   - Action Required: Check command syntax and try again"
    elif [ $EXIT_CODE -eq 127 ]; then
        echo "   - Common Cause: Command not found"
        echo "   - Action Required: Install required tool or check path"
    elif [ $EXIT_CODE -eq 126 ]; then
        echo "   - Common Cause: Command cannot be executed"
        echo "   - Action Required: Check file permissions"
    fi
fi

echo ""
echo "══════════════════════════════════════════════════════════════════"
echo ""
