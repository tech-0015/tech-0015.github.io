#!/usr/bin/env bash
# Replace the placeholder site URL across index.html, robots.txt and sitemap.xml.
#
#   ./set-site-url.sh https://yourname.github.io
#
# Run this once, before the first deploy. Safe to run again to change the URL.
set -euo pipefail

[ $# -eq 1 ] || { echo "usage: $0 https://yourname.github.io" >&2; exit 1; }

NEW="${1%/}"                                   # strip any trailing slash
OLD_HOST="example.github.io"
NEW_HOST="$(printf '%s' "$NEW" | sed -E 's#^https?://##; s#/.*$##')"

for f in index.html robots.txt sitemap.xml; do
  [ -f "$f" ] || continue
  sed -i "s#https://${OLD_HOST}#https://${NEW_HOST}#g; s#${OLD_HOST}#${NEW_HOST}#g" "$f"
  echo "updated $f"
done

# refresh sitemap lastmod to today
sed -i "s#<lastmod>[^<]*</lastmod>#<lastmod>$(date +%F)</lastmod>#" sitemap.xml

echo
echo "Site URL set to https://${NEW_HOST}"
grep -c "${NEW_HOST}" index.html | sed 's/^/references in index.html: /'
