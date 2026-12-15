#!/bin/bash
# Session dediee : SEB seul, sans bureau. Se termine quand SEB se ferme.
# Ouvre le .seb donne en argument, sinon le plus recent des telechargements.
export LC_ALL=${LC_ALL:-$LANG} QT_QPA_PLATFORM=xcb XDG_SESSION_TYPE=x11
unset WAYLAND_DISPLAY
D=$(xdg-user-dir DOWNLOAD 2>/dev/null || echo "$HOME/Téléchargements")
CFG=${1:-$(find "$D" -maxdepth 1 -type f -iname '*.seb' -printf '%T@ %p\n' | sort -rn | head -1 | cut -d' ' -f2-)}
exec >"$HOME/Applications/seb/session.log" 2>&1
echo "$(date) config: $CFG"
[ -f "$CFG" ] || { echo "Aucun fichier .seb trouve dans $D"; exit 1; }
# Desactive Ctrl+Alt+F1..F12 (consoles) dans cette session uniquement
setxkbmap -option srvrkeys:none || { echo "Blocage de Ctrl+Alt+Fn impossible, arret"; exit 1; }
xset s off -dpms 2>/dev/null
xsetroot -cursor_name left_ptr 2>/dev/null
"$HOME/Applications/seb/safe-exam-browser-qt-x86_64.AppImage" "$CFG"
echo "$(date) fin, code $?"
