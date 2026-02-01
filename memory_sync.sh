#!/bin/bash
# Memory Sync - Memory system synchronization

MEMORY_DIR="${HOME}/clawd/memory"
SYNC_DIR="${HOME}/clawd/.sync"

echo "🧠 Memory Sync"
echo "=============="

# Create sync directory
mkdir -p "$SYNC_DIR"

# Sync daily logs
echo "Syncing daily logs..."
cp -r "$MEMORY_DIR"/2*.md "$SYNC_DIR"/ 2>/dev/null || true

# Sync priority files
echo "Syncing priority files..."
cp "$MEMORY_DIR"/retrieval-priority.json "$SYNC_DIR"/ 2>/dev/null || true

echo "✅ Memory sync complete"
ls -la "$SYNC_DIR"
