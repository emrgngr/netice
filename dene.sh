#!/bin/bash
# dene.sh <Electron klasörü>: Mac App Store sürümünü iki işlemci için derler, geçici imza ve gerçek korumalı alanla açar, yanıt verip vermediğine bakar.
KOK="$PWD"; cd "$1" || exit 1; R="$RUNNER_TEMP/sonuc"; mkdir -p "$R"; N=$(node -p "require('./package.json').build.productName"); ID=$(node -p "require('./package.json').build.appId"); T=NETICETEST
security find-certificate -a -Z -c 'Apple Root CA' /System/Library/Keychains/SystemRootCertificates.keychain | grep -E 'SHA-256|labl'
npm ci --no-audit --no-fund > "$R/npm.txt" 2>&1 || { tail -20 "$R/npm.txt"; exit 1; }
CSC_IDENTITY_AUTO_DISCOVERY=false npx electron-builder --mac mas --universal --publish never -c.mac.identity=null -c.mas.identity=null > "$R/derleme.txt" 2>&1; tail -25 "$R/derleme.txt"
A=$(ls -d dist/mas-universal/*.app | head -1); [ -d "$A" ] || { ls -R dist | head -30; exit 1; }
lipo -archs "$A/Contents/MacOS/$N"; /usr/libexec/PlistBuddy -c "Add :ElectronTeamID string $T" "$A/Contents/Info.plist"; cat "$A/Contents/Info.plist" > "$R/Info.plist.txt"
cp ana.plist t.plist; /usr/libexec/PlistBuddy -c 'Add :com.apple.security.application-groups array' -c "Add :com.apple.security.application-groups:0 string $T.$ID" t.plist
F="$A/Contents/Frameworks"; find "$F" \( -name '*.dylib' -o -name '*.node' \) -exec codesign -f -s - {} \; 2>/dev/null
find "$F" -name '*.framework' -maxdepth 1 -exec codesign -f -s - {} \; 2>/dev/null; find "$A/Contents" -name '*.app' -exec codesign -f -s - --entitlements alt.plist {} \; 2>/dev/null
codesign -f -s - --entitlements t.plist "$A" && codesign --verify --deep --strict "$A" && echo 'imza doğru'
"$A/Contents/MacOS/$N" --remote-debugging-port=9333 --remote-allow-origins=* --enable-logging=stderr > "$R/program.txt" 2>&1 & P=$!
for i in $(seq 1 30); do sleep 2; for q in 8090 8290 8270 8310 8190 8320; do curl -s -m 3 "http://127.0.0.1:$q/" -o /tmp/s && { echo "yanıt: $q, $((i * 2)). sn"; O=$q; break 2; }; done; kill -0 $P 2>/dev/null || { echo 'program kapandı'; break; }; done
node "$KOK/bak.js" "$PROGRAM" "$R"; screencapture -x "$R/ekran.png"; sips -s format jpeg -s formatOptions 45 -Z 1300 "$R/ekran.png" --out "$R/0-ekran.jpg" >/dev/null; rm -f "$R/ekran.png"; ps -axo pid,command | grep "$N" | grep -v grep | cut -c1-160; C=~/Library/Containers/$ID; ls -la "$C/Data/Library/Application Support" 2>&1 | head; find "$C" -name '*.db' 2>/dev/null
echo '--- program çıktısı'; tail -40 "$R/program.txt"; ls -t ~/Library/Logs/DiagnosticReports 2>/dev/null | head; sleep 3; for c in $(ls -t ~/Library/Logs/DiagnosticReports/*.ips 2>/dev/null | head -1); do echo "--- çökme $c"; head -c 6000 "$c"; echo; done; defaults read "$PWD/$A/Contents/Info.plist" | grep -a 'CFBundle.*Name'; mdls -name kMDItemDisplayName "$A"
kill $P 2>/dev/null; sleep 2; echo '--- şifre sıfırlama'; ("$A/Contents/MacOS/$N" --reset-admin > /tmp/r.txt 2>&1 & Q=$!; sleep 6; screencapture -x /tmp/r.png; sips -s format jpeg -s formatOptions 45 -Z 1100 /tmp/r.png --out "$R/5-sifre.jpg" >/dev/null; kill $Q; head -5 /tmp/r.txt)
for f in "$R"/*.jpg; do echo "RESIM $(basename "$f")"; base64 -i "$f" | fold -w 3000; echo RESIMSON; done
[ -n "$O" ]
