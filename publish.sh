#!/bin/sh
# Stamp a new version so installed phones refresh themselves, then publish. Usage: ./publish.sh "what changed"
set -e
cd "$(dirname "$0")"
v=$(date -u +%Y%m%d%H%M%S)
sed -i "s/<meta name=\"app-version\" content=\"[0-9]*\">/<meta name=\"app-version\" content=\"$v\">/" index.html
echo "$v" > version.txt
git add -A
git commit -qm "$1"
git push origin HEAD:main
