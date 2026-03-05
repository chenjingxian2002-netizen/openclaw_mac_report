#!/bin/bash
# Diagnostic script to identify execution issue

set -e

echo "🔍 Diagnosing execution issue..."
echo "══════════════════════════════════════════════════════════════════"

echo ""
echo "1. Checking if we have bash access..."
if [ -n "$BASH_VERSION" ]; then
    echo "   ✅ Bash is available (version $BASH_VERSION)"
else
    echo "   ❌ Bash is not available"
fi

echo ""
echo "2. Testing simple command..."
date
echo "   ✅ date command works"

echo ""
echo "3. Testing file operations..."
touch /tmp/test-access.txt
if [ $? -eq 0 ]; then
    echo "   ✅ File creation works"
    rm -f /tmp/test-access.txt
else
    echo "   ❌ File creation failed"
fi

echo ""
echo "4. Testing himalaya command..."
which himalaya
if [ -n "$(which himalaya)" ]; then
    echo "   ✅ Himalaya is installed at: $(which himalaya)"
    himalaya --version 2>&1 || echo "   ⚠️  Version check failed"
else
    echo "   ❌ Himalaya is not installed"
fi

echo ""
echo "5. Checking user permissions..."
whoami
id

echo ""
echo "6. Testing write permissions..."
test_dir="/Users/jenny.chen/.openclaw/workspace/logs/test-write"
mkdir -p "$test_dir"
echo "test" > "$test_dir/access-test.txt"
if [ $? -eq 0 ]; then
    echo "   ✅ Write permissions OK"
    rm -rf "$test_dir"
else
    echo "   ❌ Write permissions issue"
fi

echo ""
echo "══════════════════════════════════════════════════════════════════"
echo "🔍 Diagnostic complete"
echo "══════════════════════════════════════════════════════════════════"
