# SafeBrowserExam : session SEB dédiée pour Linux

Lance [seb-linux](https://github.com/Jvr2022/seb-linux) v0.6.0 dans une session à part, sans bureau ni autres applications.

> [!WARNING]
> seb-linux est un client **non officiel**, qui se présente au serveur comme un SEB sous Windows.
> Obtenez l'accord de votre enseignant avant tout examen et prévoyez un PC Windows ou un Mac en secours.

## Prérequis

- Ubuntu 24.04 avec GDM et Xorg (seul système utilisé jusqu'ici), processeur x86_64
- FUSE 2 : `sudo apt install libfuse2t64`
- `curl` et les droits administrateur pour l'installation

## Installation

```bash
git clone https://github.com/EnzoMEKERKE/SafeBrowserExam.git
cd SafeBrowserExam
./installer.sh
```

Le script télécharge l'AppImage depuis le projet d'origine si elle est absente, vérifie son empreinte SHA-256, copie les fichiers dans `~/Applications/seb` et ajoute la session à l'écran de connexion.

## Utilisation

1. Téléchargez le fichier `.seb` de l'examen. La session ouvre le **plus récent** du dossier Téléchargements.
2. Enregistrez votre travail et déconnectez-vous.
3. Choisissez votre nom, puis l'engrenage et **« Safe Exam Browser (session seule) »**.
4. Cliquez dans la page avant de taper.
5. Pour revenir au bureau, quittez SEB, puis choisissez **« Ubuntu »** avec l'engrenage.

Le bouton d'arrêt, en bas à droite, ferme SEB **sans confirmation**.

## Ce qui est bloqué

- Le changement de fenêtre : SEB est la seule application de la session.
- Les consoles `Ctrl+Alt+F1` à `F12`, dans cette session uniquement. Si ce blocage échoue, la session ne démarre pas.

## Limites

- Le verrouillage n'est pas équivalent à celui du SEB officiel. Un clavier branché en cours de session peut encore ouvrir une console.
- Des utilisateurs signalent des [boucles de connexion et des refus de clé avec Moodle](https://github.com/Jvr2022/seb-linux/issues/17). Faites un essai complet avec un test d'entraînement.

## Dépannage

- **Retour immédiat à l'écran de connexion** : revenez sur « Ubuntu » et lisez `~/Applications/seb/session.log`.
- **Écran figé** : maintenez le bouton d'alimentation pour forcer l'arrêt, puis choisissez « Ubuntu » au redémarrage.

## Désinstallation

```bash
sudo rm /usr/share/xsessions/seb-session.desktop
rm -r ~/Applications/seb
```

## Licence

seb-linux est distribué sous licence MPL 2.0 par ses auteurs.
