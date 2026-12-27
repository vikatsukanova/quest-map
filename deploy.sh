#!/bin/sh
# Stamp a new version into index.html + version.json, then commit and push.
set -e
cd "$(dirname "$0")"
V=$(date +%Y.%m.%d-%H%M)
sed -i '' -E "s/const APP_VERSION = \"[^\"]*\"/const APP_VERSION = \"$V\"/" index.html
printf '{"version":"%s"}\n' "$V" > version.json
git add -A
git commit -q -m "${1:-Update} ($V)

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>"
git push -q
echo "deployed $V"
