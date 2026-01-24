#!/bin/bash
# OSM Tile Cache Cleanup Script
# 
# Usage: ./cleanup-cache.sh [CACHE_DIR] [MAX_AGE_DAYS] [MAX_SIZE_BYTES]
#
# Example cron entry (every 5 days at 3am):
# 0 3 */5 * * /path/to/cleanup-cache.sh /path/to/cache 13 1073741824

# Configuration - override via command line arguments
CACHE_DIR="${1:-./cache}"
MAX_AGE_DAYS="${2:-13}"
MAX_SIZE_BYTES="${3:-1073741824}"  # 1GB default

echo "Cache cleanup started: $(date)"
echo "Cache dir: $CACHE_DIR"
echo "Max age: $MAX_AGE_DAYS days"
echo "Max size per folder: $((MAX_SIZE_BYTES / 1024 / 1024))MB"

# Validate cache directory exists
if [ ! -d "$CACHE_DIR" ]; then
    echo "Error: Cache directory does not exist: $CACHE_DIR"
    exit 1
fi

# Delete files older than MAX_AGE_DAYS
echo "Deleting files older than $MAX_AGE_DAYS days..."
deleted_old=$(find "$CACHE_DIR" -type f -mtime +$MAX_AGE_DAYS -delete -print | wc -l)
echo "Deleted $deleted_old old files"

# Shrink folders over max size by deleting oldest files
echo "Checking folder sizes..."
for dir in "$CACHE_DIR"/*/; do
    [ -d "$dir" ] || continue
    deleted_size=0
    while true; do
        size=$(du -sb "$dir" 2>/dev/null | cut -f1)
        [ -z "$size" ] && break
        [ "$size" -le $MAX_SIZE_BYTES ] && break
        
        oldest=$(find "$dir" -type f -printf '%T+ %p\n' 2>/dev/null | sort | head -1 | cut -d' ' -f2-)
        [ -z "$oldest" ] && break
        rm -f "$oldest"
        ((deleted_size++))
    done
    [ $deleted_size -gt 0 ] && echo "Deleted $deleted_size files from $(basename "$dir") (over size limit)"
done

# Remove empty directories
echo "Removing empty directories..."
deleted_dirs=$(find "$CACHE_DIR" -type d -empty -delete -print | wc -l)
echo "Deleted $deleted_dirs empty directories"

echo "Cache cleanup completed: $(date)"
