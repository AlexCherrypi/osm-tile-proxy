#!/bin/bash
# OSM Tile Cache Cleanup Script
# Usage: ./cleanup-cache.sh [CACHE_DIR]
# Cron: 0 3 */5 * * /path/to/cleanup-cache.sh /path/to/cache

CACHE_DIR="${1:?Usage: $0 CACHE_DIR}"
MAX_AGE_DAYS=13
MAX_SIZE_BYTES=1073741824  # 1GB per style folder

# Delete files older than MAX_AGE_DAYS
find "$CACHE_DIR" -type f -mtime +$MAX_AGE_DAYS -delete

# Shrink folders over 1GB by deleting oldest files
for dir in "$CACHE_DIR"/*/; do
    [ -d "$dir" ] || continue
    while true; do
        size=$(du -sb "$dir" 2>/dev/null | cut -f1)
        [ -z "$size" ] && break
        [ "$size" -le $MAX_SIZE_BYTES ] && break
        
        oldest=$(find "$dir" -type f -printf '%T+ %p\n' 2>/dev/null | sort | head -1 | cut -d' ' -f2-)
        [ -z "$oldest" ] && break
        rm -f "$oldest"
    done
done

# Remove empty directories
find "$CACHE_DIR" -type d -empty -delete