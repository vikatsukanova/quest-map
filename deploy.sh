#!/bin/sh
# Stamp a new version into index.html + version.json, then commit and push.
set -e
cd "$(dirname "$0")"
V=$(date +%Y.%m.%d-%H%M)
sed -i '' -E "s/const APP_VERSION = \"[^\"]*\"/const APP_VERSION = \"$V\"/" index.html
# Allow only this exact inline script to run (Content-Security-Policy hash)
python3 - <<'PY'
import re, hashlib, base64
s = open("index.html").read()
body = re.search(r"<script>(.*?)</script>", s, re.S).group(1)
h = base64.b64encode(hashlib.sha256(body.encode()).digest()).decode()
s = re.sub(r"'sha256-[^']*'", "'sha256-" + h + "'", s, count=1)
open("index.html", "w").write(s)
PY
printf '{"version":"%s"}\n' "$V" > version.json
git add -A
git commit -q -m "${1:-Update} ($V)

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>"
git push -q
echo "deployed $V"
