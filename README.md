# SEB Linux : session dédiée

```text
Safe Exam Browser pour Linux v0.6.0 (client NON OFFICIEL, x86_64)
Source et licence (MPL 2.0) : https://github.com/Jvr2022/seb-linux

Installation (teste sur Ubuntu 24.04) : ./installer.sh
Lancement simple : ./safe-exam-browser-qt-x86_64.AppImage examen.seb
Session seule : se deconnecter, puis engrenage > "Safe Exam Browser (session seule)".
Elle ouvre le fichier .seb le plus recent du dossier Telechargements.

Limites :
- Verrouillage non equivalent au SEB officiel (Ctrl+Alt+F3 reste possible).
- Se presente au serveur comme un SEB sous Windows : obtenir l'accord du
  professeur avant tout examen.
- Boucles de connexion et refus de cle signales par des utilisateurs de Moodle.
- Le bouton d'arret ferme SEB sans confirmation.
```

L'AppImage (trop lourde pour git) est dans les releases du dépôt ; `installer.sh` la télécharge depuis le projet d'origine si elle est absente.
