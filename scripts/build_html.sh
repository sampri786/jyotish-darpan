#!/usr/bin/env bash
# web/app.b64.part* (xz + base64) se app.html banata hai, phir astronomy-engine library
# (npm se) andar daal kar app/src/main/assets/index.html likhta hai.
set -euo pipefail
cd "$(dirname "$0")/.."
cat web/app.b64.part* | base64 -d | xz -d > /tmp/app.html
tmp=$(mktemp -d)
( cd "$tmp" && npm pack astronomy-engine@2.1.19 --silent >/dev/null && tar xzf astronomy-engine-2.1.19.tgz )
mkdir -p app/src/main/assets
awk -v lib="$tmp/package/astronomy.browser.min.js" \
  '/\/\*__ASTRONOMY_LIB__\*\//{while((getline l < lib)>0) print l; next}{print}' \
  /tmp/app.html > app/src/main/assets/index.html
echo "fec69aa8e04b7fd54b11da0aa6475539320705bc51c82051442eaaedf7cdc9e3  app/src/main/assets/index.html" | sha256sum -c -
