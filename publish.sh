#!/usr/bin/env bash
# Publish sd.js to the public renderer repo and pin url.txt to the new commit (jsDelivr serves gh/<repo>@<sha>).
set -euo pipefail
cd "$(dirname "$0")"
node --check sd.js
git add sd.js README.md .gitignore publish.sh
git diff --cached --quiet || git commit -q -m "Update renderer" -m "Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>"
git push -q origin HEAD:main
sha=$(git rev-parse --short=12 HEAD)
url="https://cdn.jsdelivr.net/gh/lionisakis/status-dashboard-renderer@${sha}/sd.js"
for i in 1 2 3 4 5 6; do curl -fsS -o /dev/null "$url" && break; sleep 5; done
echo "$url $(shasum -a 256 sd.js | cut -d" " -f1)" > url.txt   # collect.py uses the CDN only while sd.js still has this hash
echo "pinned: $url"
