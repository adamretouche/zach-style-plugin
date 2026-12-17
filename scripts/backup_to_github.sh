#!/usr/bin/env bash
# Weekly/On-demand GitHub Backup for Zach Style Plugin
set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$DIR"

if [ ! -d ".git" ]; then
    echo "Git repository not initialized in $DIR"
    exit 1
fi

git add -A
if git diff --cached --quiet; then
    echo "✔ Zach Style Plugin: لا توجد تغييرات جديدة للرفع على GitHub."
    exit 0
fi

MSG="chore(backup): weekly sync $(date '+%Y-%m-%d %H:%M')"
git commit -m "$MSG" >/dev/null
git push origin main
echo "✔ Zach Style Plugin: تم رفع التحديثات إلى GitHub بنجاح."
