#!/bin/bash
# Installe SEB dans ~/Applications/seb et ajoute la session dediee (mot de passe demande).
set -e
cd "$(dirname "$(readlink -f "$0")")"
D="$HOME/Applications/seb"
F=safe-exam-browser-qt-x86_64.AppImage
SHA=7400aab2cf3df306d0d8819777f811356d5d246b805b845b6572d3e0d112ddab
# AppImage absente (clone git) : telechargement depuis le projet d'origine
[ -f "$F" ] || curl -fL -o "$F" "https://github.com/Jvr2022/seb-linux/releases/download/v0.6.0/$F"
echo "$SHA  $F" | sha256sum -c -
mkdir -p "$D"
install -m 755 safe-exam-browser-qt-x86_64.AppImage seb-session.sh "$D/"
cat > "$D/seb-session.desktop" <<F
[Desktop Entry]
Name=Safe Exam Browser (session seule)
Comment=SEB sans bureau ni autres applications
Exec=$D/seb-session.sh
Type=Application
F
sudo install -m 644 "$D/seb-session.desktop" /usr/share/xsessions/seb-session.desktop
echo "Termine. Deconnecte-toi, puis choisis la session avec l'engrenage."
