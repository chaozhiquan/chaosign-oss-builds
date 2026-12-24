#!/bin/bash
# usage: package_ipa.sh <app_path> <out_ipa> <license_file> <source_url> <license_name>
set -euo pipefail
APP="$1"; OUT="$2"; LIC="$3"; SRC="$4"; LICNAME="$5"
[ -d "$APP" ] || { echo "app not found: $APP"; exit 1; }
cp "$LIC" "$APP/OpenSourceLicense.txt" || true
cat > "$APP/SOURCE.txt" <<EOF
This is an unsigned build compiled from open-source upstream code.
Source: $SRC
License: $LICNAME (full text in OpenSourceLicense.txt)
Build recipe: https://github.com/chaozhiquan/chaosign-oss-builds
EOF
# strip any existing signature remnants
rm -rf "$APP/_CodeSignature" "$APP"/PlugIns/*/_CodeSignature "$APP"/Watch/*/_CodeSignature 2>/dev/null || true
rm -f "$APP/embedded.mobileprovision"
WORK="$(mktemp -d)"
mkdir -p "$WORK/Payload"
cp -R "$APP" "$WORK/Payload/"
mkdir -p "$(dirname "$OUT")"
(cd "$WORK" && zip -qry "$OLDPWD/$OUT" Payload)
ls -lh "$OUT"
unzip -l "$OUT" | head -30
