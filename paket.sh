#!/bin/bash
# paket.sh <program...>: imzalı .pkg üretir; YUKLE=1 ise App Store Connect'e yükler. Yükleme yapılırsa sertifika ve profil SİLİNMEZ: Apple incelemede imzayı yeniden denetler, iptal edilmiş sertifika ITMS-90721 (Invalid Binary) verir. Uygulama onaylanınca elle silinir (numaralar günlükte yazılıdır).
KOK="$PWD"; D=build/imza-mac; export BUNDLES="$(for k in "$@"; do printf 'com.netice.%s ' "$k"; done)"
pip3 install --quiet --break-system-packages pyjwt cryptography || exit 1
YUKLENEN=0
trap 'cd "$KOK"; if [ $YUKLENEN = 0 ]; then python3 mac_imza.py temizle; else echo "SERTİFİKALAR KORUNDU: $(cat $D/durum.json)"; fi; security delete-keychain "$KC" 2>/dev/null; rm -rf build "$RUNNER_TEMP"/q-*' EXIT
python3 mac_imza.py hazirla || exit 1
KC=$RUNNER_TEMP/imza.keychain-db; KCP=$(openssl rand -hex 12); security create-keychain -p "$KCP" "$KC"; security set-keychain-settings -lut 21600 "$KC"; security unlock-keychain -p "$KCP" "$KC"
for c in uygulama kurulum; do
  P=$(openssl rand -hex 12); openssl x509 -inform DER -in $D/$c.cer -out $D/$c.pem
  openssl pkcs12 -export -legacy -inkey $D/imza.key -in $D/$c.pem -out $D/$c.p12 -passout pass:$P 2>/dev/null || openssl pkcs12 -export -inkey $D/imza.key -in $D/$c.pem -out $D/$c.p12 -passout pass:$P
  security import $D/$c.p12 -k "$KC" -P "$P" -T /usr/bin/codesign -T /usr/bin/security -T /usr/bin/productbuild >/dev/null
done
security set-key-partition-list -S apple-tool:,apple:,codesign: -s -k "$KCP" "$KC" >/dev/null; security list-keychains -d user -s "$KC" $(security list-keychains -d user | tr -d '"')
H=0; for k in "$@"; do
  echo "=== $k"; cd "$KOK"; Q="$RUNNER_TEMP/q-$k"; mkdir -p "$Q"; node kasa.js ac "$ASC_KEY_PATH" $k.kasa "$RUNNER_TEMP/q-$k.tgz" && tar xzf "$RUNNER_TEMP/q-$k.tgz" -C "$Q" --strip-components 1 || { H=1; continue; }
  cp $D/com.netice.$k.provisionprofile "$Q/p.provisionprofile"; cd "$Q"; npm ci --no-audit --no-fund >/dev/null 2>&1
  CSC_KEYCHAIN="$KC" npx electron-builder --mac mas --universal --publish never -c.mas.provisioningProfile=p.provisionprofile -c.buildVersion="${GITHUB_RUN_NUMBER}" > d.txt 2>&1 || { tail -30 d.txt; H=1; continue; }
  F=$(ls dist/mas-universal/*.pkg | head -1); [ -f "$F" ] || { tail -30 d.txt; H=1; continue; }
  A=$(ls -d dist/mas-universal/*.app | head -1); codesign --verify --deep --strict "$A" && echo 'imza doğru'; codesign -d --entitlements - "$A" 2>/dev/null | grep -a 'Key\|String' | sed "s/$APPLE_TEAM_ID/TAKIM/g" | tr '\n' ' '; echo; pkgutil --check-signature "$F" | sed -n 2,3p; ls -la "$F" | cut -c20-
  /usr/libexec/PlistBuddy -c 'Print :CFBundleShortVersionString' -c 'Print :CFBundleVersion' -c 'Print :LSMinimumSystemVersion' "$A/Contents/Info.plist" | tr '\n' ' '; echo
  I=yok; [ "$YUKLE" = 1 ] && I=--upload-app; [ "$YUKLE" = 0 ] && I=--validate-app
  # Apple'ın sunucusu bazen zaman aşımına uğrar: üç kez denenir.
  for n in 1 2 3; do xcrun altool $I --type macos -f "$F" --apiKey "$(printf %s "$ASC_KEY_ID" | tr -d '[:space:]')" --apiIssuer "$(printf %s "$ASC_ISSUER_ID" | tr -d '[:space:]')" > a.txt 2>&1; R=$?; tail -25 a.txt; [ $R = 0 ] && grep -q 'No errors' a.txt && { [ "$YUKLE" = 1 ] && YUKLENEN=1; break; }; [ $n = 3 ] && H=1; sleep 20; done
done; exit $H
