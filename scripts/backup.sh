#!/usr/bin/env bash
# Monthly backup: zips the committed repo (no build output) into ./backups/
# Copy the resulting file to cloud storage or an external drive.
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p backups
out="backups/tractor-ref-$(date +%Y-%m-%d).zip"
git archive --format=zip --output="$out" HEAD
echo "Wrote $out. Now copy it somewhere off this computer."
