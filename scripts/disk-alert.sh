#!/usr/bin/env bash
set -euo pipefail
THRESHOLD="${1:-80}"
df -hP | awk -v threshold="$THRESHOLD" 'NR>1 {gsub("%","",$5); if ($5+0 >= threshold) print "WARNING:", $6, "is", $5"% full"}'
