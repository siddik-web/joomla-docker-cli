#!/bin/bash
# ----------------------------------------------------------------------------
#  Joomla Docker CLI - List Sites Script
#  Author: Md Siddiqur Rahman
#  Description: dashboard to view all running sites, ports, and status.
# ----------------------------------------------------------------------------

# Header
printf "%-25s %-10s %-15s %-30s\n" "SITE NAME" "PORT" "STATUS" "URL"
printf "%-25s %-10s %-15s %-30s\n" "---------" "----" "------" "---"

# Loop through subdirectories in sites/
for d in ./sites/* ; do
    if [ -d "$d" ]; then
        SITE_NAME=$(basename "$d")
        COMPOSE_FILE="$d/compose.yml"
        
        if [ -f "$COMPOSE_FILE" ]; then
             # Extract port from compose file (looking for host_port:80)
             PORT=$(grep -oE "[0-9]+:80" "$COMPOSE_FILE" | cut -d: -f1 | head -n 1)
             
             if [ -z "$PORT" ]; then PORT="???"; fi
             
             # Check status checking if container with exact name is running
             if [ "$(docker ps -q -f name=^${SITE_NAME}$)" ]; then
                 STATUS="Running 🟢"
             else
                 STATUS="Stopped 🔴"
             fi
             
             URL="http://localhost:$PORT"
             
             printf "%-25s %-10s %-15s %-30s\n" "$SITE_NAME" "$PORT" "$STATUS" "$URL"
        fi
    fi
done
