#!/bin/bash
set -e
echo "[*] تثبيت الأدوات..."
sudo apt update
sudo apt install -y \
    python3-tk \
    aircrack-ng \
    reaver \
    bully \
    pixiewps \
    wash \
    hydra \
    hashcat \
    hcxtools \
    crunch \
    iw \
    wireless-tools \
    network-manager

echo "[*] نسخ التطبيق..."
mkdir -p ~/.local/share/phantom
cp phantom.py ~/.local/share/phantom/phantom.py
chmod +x ~/.local/share/phantom/phantom.py

echo "[*] إنشاء أيقونة..."
mkdir -p ~/.local/share/applications
cat > ~/.local/share/applications/phantom.desktop << EOF
[Desktop Entry]
Type=Application
Name=PHANTOM FROST
Comment=واجهة فحص واختراق الوايفاي
Exec=sudo python3 ~/.local/share/phantom/phantom.py
Icon=network-wireless
Terminal=false
Categories=Network;Security;
EOF

cp ~/.local/share/applications/phantom.desktop ~/Desktop/
chmod +x ~/Desktop/phantom.desktop

echo "✅ تم التثبيت — ابحث عن PHANTOM FROST على سطح المكتب"