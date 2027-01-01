cat << 'EOF' > build_ternak.sh
#!/usr/bin/env bash
set -e
git clone https://github.com/adiristiana4/ternak-ayam-simulator.git
cd ternak-ayam-simulator
git rm -f TernakAyamBrebes3D-v2.zip || true
rm -rf /tmp/extract_godot && mkdir -p /tmp/extract_godot
unzip -o ~/Downloads/TernakAyamBrebes3D-v2.zip -d /tmp/extract_godot
cp -r /tmp/extract_godot/TernakAyamBrebes3D/. .
git add .
git commit -m "Extract TernakAyamBrebes3D v2 project for GitHub Actions"
git push origin main
gh workflow run "Build Android APK (Godot 4)" --repo adiristiana4/ternak-ayam-simulator --ref main
sleep 3
RUN_ID=$(gh run list --repo adiristiana4/ternak-ayam-simulator --limit 1 --json databaseId --jq '.[0].databaseId')
gh run watch "$RUN_ID" --repo adiristiana4/ternak-ayam-simulator
gh run download "$RUN_ID" --repo adiristiana4/ternak-ayam-simulator -n TernakAyamBrebes3D-APK -D ./apk_out
ls -lh ./apk_out
EOF
chmod +x build_ternak.sh && ./build_ternak.sh
