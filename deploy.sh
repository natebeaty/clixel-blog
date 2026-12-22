#!/usr/bin/env bash
# Build, then upload public/ to the clixel-blog app on Opalstack (nginx, so .htaccess does nothing)
set -euo pipefail
cd "$(dirname "$0")"
[ -z "$(git status --porcelain)" ] || { echo "✗ Commit first" >&2; exit 1; }
rm -rf public
hugo
rsync -rlt --delete --chmod=D755,F644 --exclude .DS_Store public/ nbopal:apps/clixel-blog/
for url in https://blog.clixel.com/ https://blog.clixel.com/posts/; do
  [ "$(curl -s -o /dev/null -w '%{http_code}' "$url")" = 200 ] || { echo "✗ $url isn't answering" >&2; exit 1; }
done
echo "✓ Deployed"
