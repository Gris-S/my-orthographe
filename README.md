# MY ORTHOGRAPHE

Petite app de bureau Linux (GTK 4 / libadwaita) qui corrige un texte en **français ou en anglais** :
orthographe, grammaire, ponctuation, et sur demande les tournures et le ton. Chaque changement est
surligné et expliqué en une phrase.

La correction est faite par **Claude**, via [Claude Code](https://docs.anthropic.com/en/docs/claude-code)
en ligne de commande (`claude -p`) : il faut donc Claude Code installé et connecté à ton compte. Le texte
est envoyé à Claude ; rien d'autre ne sort de la machine.

## Ce qu'elle fait

- Texte d'origine à gauche, texte corrigé à droite, changements surlignés et listés avec leur explication.
- Ton : « Ne pas toucher » (par défaut), professionnel, amical, formel, plus court, ou un ton écrit à la main.
- **Raccourci global** (KDE Plasma, Ctrl+Alt+O par défaut, modifiable dans l'app) : corrige le texte
  sélectionné (ou, à défaut, celui du presse-papiers) dans n'importe quelle application.
- Historique local des corrections (`~/.local/share/my-orthographe/`), que l'on peut vider.

## Installer

Dépendances : Python 3, PyGObject avec GTK 4 et libadwaita (présents sur la plupart des bureaux récents),
`wl-paste` (paquet `wl-clipboard`) pour le raccourci sous Wayland, et Claude Code (`claude` dans le `PATH`).

```sh
git clone https://github.com/Gris-S/my-orthographe.git
cd my-orthographe
./install.sh
```

Lancement à la main : `python3 my_orthographe.py` (ou `--selection` pour corriger la sélection,
`--test` pour l'auto-vérification).

Le raccourci global passe par `kglobalaccel` : il ne fonctionne que sous KDE Plasma. Ailleurs,
associe toi-même une touche à `python3 /chemin/vers/my_orthographe.py --selection`.

## Licence

MIT, voir `LICENSE`.
