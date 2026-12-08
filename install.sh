#!/bin/sh
# Installe les lanceurs (menu + « corriger la sélection ») et l'icône pour l'utilisateur courant.
# Le raccourci clavier global (KDE) se règle ensuite depuis l'app, bouton en haut à droite.
set -eu
ICI="$(cd "$(dirname "$0")" && pwd)"
APPS="${XDG_DATA_HOME:-$HOME/.local/share}/applications"
ICONES="${XDG_DATA_HOME:-$HOME/.local/share}/icons/hicolor/scalable/apps"
mkdir -p "$APPS" "$ICONES"
cp "$ICI/my-orthographe.svg" "$ICONES/"
cat > "$APPS/fr.my.orthographe.desktop" <<FIN
[Desktop Entry]
Type=Application
Name=MY ORTHOGRAPHE
Comment=Corrige l'orthographe, les tournures et le ton (français / anglais) avec Claude
Exec=python3 "$ICI/my_orthographe.py"
Icon=my-orthographe
Categories=Utility;Office;
Actions=selection;

[Desktop Action selection]
Name=Corriger le texte sélectionné
Exec=python3 "$ICI/my_orthographe.py" --selection
FIN
cat > "$APPS/my-orthographe-selection.desktop" <<FIN
[Desktop Entry]
Type=Application
Name=MY ORTHOGRAPHE (sélection)
Comment=Corrige le texte sélectionné ou copié
Exec=python3 "$ICI/my_orthographe.py" --selection
Icon=my-orthographe
NoDisplay=true
FIN
command -v update-desktop-database >/dev/null && update-desktop-database "$APPS" || true
echo "Installé. Lance « MY ORTHOGRAPHE » depuis le menu."
