#!/usr/bin/env bash
# Builds the Radr coming-soon page into site/dist and site/radr-coming-soon.zip
# Usage:
#   export CONTACT_EMAIL="hello@yourdomain.com"
#   export WHATSAPP_NUMBER="2348012345678"   # digits only, with country code, no + or spaces
#   bash site/build.sh
# Nothing secret is used here. Both values end up in the public page on purpose.
set -euo pipefail
cd "$(dirname "$0")"

: "${CONTACT_EMAIL:?Set CONTACT_EMAIL first, e.g. export CONTACT_EMAIL=hello@example.com}"
: "${WHATSAPP_NUMBER:?Set WHATSAPP_NUMBER first, digits only with country code, e.g. 2348012345678}"

[[ "$CONTACT_EMAIL" =~ ^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$ ]] \
  || { echo "CONTACT_EMAIL does not look like an email address"; exit 1; }
[[ "$WHATSAPP_NUMBER" =~ ^[0-9]{8,15}$ ]] \
  || { echo "WHATSAPP_NUMBER must be 8 to 15 digits, no + or spaces"; exit 1; }

rm -rf dist radr-coming-soon.zip
mkdir dist
cp -a src/. dist/

sed -i.bak "s|{{CONTACT_EMAIL}}|${CONTACT_EMAIL}|g; s|{{WHATSAPP_NUMBER}}|${WHATSAPP_NUMBER}|g" dist/index.html
rm -f dist/index.html.bak

if grep -q '{{' dist/index.html; then
  echo "Unfilled placeholder left in dist/index.html"; exit 1
fi

if command -v zip >/dev/null 2>&1; then
  (cd dist && zip -qr ../radr-coming-soon.zip .)
  echo "Built: site/dist and site/radr-coming-soon.zip"
else
  echo "Built: site/dist (zip not installed, upload the contents of dist/ instead)"
fi
echo "Upload to cPanel: File Manager > the tech.artistradr.com document root > Upload the zip > Extract."
