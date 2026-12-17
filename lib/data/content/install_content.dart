/// Contenu de la section « Installer son environnement COBOL ».
library;

import 'package:flutter/material.dart';

import '../../core/models/models.dart';

/// Section « Avant de commencer » : les notions indispensables.
const List<InstallStep> kInstallConcepts = <InstallStep>[
  InstallStep(
    title: 'Ce qu\u2019est un compilateur',
    body:
        'Un **compilateur** est un programme qui lit votre code source (du '
        'texte) et le transforme en un programme que l\u2019ordinateur peut '
        'exécuter. Il vérifie aussi la syntaxe : s\u2019il y a une erreur, il '
        's\u2019arrête et affiche le numéro de la ligne fautive.',
  ),
  InstallStep(
    title: 'Ce qu\u2019est GnuCOBOL',
    body:
        '**GnuCOBOL** (anciennement OpenCOBOL) est l\u2019implémentation libre '
        'et gratuite de COBOL. Sa commande principale est `cobc`. C\u2019est la '
        'solution recommandée dans cette application pour apprendre : elle '
        'fonctionne sur Windows, Linux et macOS.',
  ),
  InstallStep(
    title: 'Ce qu\u2019est un terminal',
    body:
        'Le **terminal** est une fenêtre dans laquelle on tape des commandes '
        'textuelles. Sous Windows il s\u2019appelle PowerShell ou Windows '
        'Terminal ; sous Linux et macOS, c\u2019est le « terminal » standard. '
        'Toutes les commandes de compilation s\u2019y tapent.',
  ),
  InstallStep(
    title: 'Ce qu\u2019est une commande',
    body:
        'Une **commande** est une instruction que vous tapez dans le terminal, '
        'par exemple `cobc -V`. Le terminal l\u2019exécute et affiche le '
        'résultat. Une commande se valide avec la touche Entrée.',
  ),
  InstallStep(
    title: 'Ce qu\u2019est le PATH',
    body:
        'Le **PATH** est la liste des dossiers que le système parcourt pour '
        'trouver un programme quand vous tapez son nom. Si le dossier '
        'contenant `cobc` n\u2019est pas dans le PATH, le terminal affiche '
        '« cobc : commande introuvable » même si le programme est installé.',
  ),
  InstallStep(
    title: 'Ce qu\u2019est un fichier source',
    body:
        'Le **fichier source** est le fichier texte qui contient votre '
        'programme COBOL. Par convention il porte l\u2019extension `.cob` ou '
        '`.cbl`. Vous l\u2019écrivez avec un éditeur de texte (VS Code par '
        'exemple).',
  ),
  InstallStep(
    title: 'Fichier source, code source et exécutable',
    body:
        'Le **code source** est le contenu du fichier `.cob`. Le **fichier '
        'exécutable** est le fichier généré par le compilateur (sous Windows '
        '`.exe`, sous Linux/macOS sans extension). Ne confondez jamais les '
        'deux : on écrit le premier, on exécute le second.',
    commands: <String>['cobc -x -free hello.cob'],
  ),
  InstallStep(
    title: 'Compiler puis exécuter',
    body:
        '**Compiler** transforme le `.cob` en exécutable. **Exécuter** lance '
        'cet exécutable. L\u2019option `-x` demande à `cobc` de produire un '
        'programme exécutable autonome. L\u2019option `-free` active le '
        '**format libre** : sans elle, plusieurs versions de `cobc` (avant la '
        '3.2) attendent l\u2019ancien format à colonnes fixes et refusent le '
        'code écrit en début de ligne.',
    commands: <String>['cobc -x -free hello.cob', './hello'],
  ),
];

/// Guides d'installation par système d'exploitation.
const List<InstallGuide> kInstallGuides = <InstallGuide>[
  // ------------------------------------------------------------------------
  // WINDOWS
  // ------------------------------------------------------------------------
  InstallGuide(
    id: 'windows',
    title: 'Installer COBOL sur Windows',
    icon: Icons.desktop_windows,
    intro:
        'Sous Windows, la méthode actuellement pertinente consiste à '
        'installer GnuCOBOL via un paquet Windows officiel, puis à l\u2019ajouter '
        'au PATH, puis à vérifier avec `cobc -V`. Cette procédure fonctionne '
        'avec PowerShell ou Windows Terminal.',
    steps: <InstallStep>[
      InstallStep(
        title: '1. Récupérer GnuCOBOL',
        body:
            'Téléchargez la distribution Windows officielle de GnuCOBOL '
            'depuis le site officiel du projet (gnucobol.sourceforge.io), '
            'rubrique Download, fichier pour Windows. Utilisez toujours une '
            'source officielle pour éviter tout programme modifié.',
      ),
      InstallStep(
        title: '2. Installer GnuCOBOL',
        body:
            'Lancez le programme d\u2019installation téléchargé et suivez '
            'l\u2019assistant. Notez bien le dossier d\u2019installation, par '
            'exemple `C:\\GnuCOBOL`. Choisissez un dossier sans espaces pour '
            'simplifier les commandes.',
      ),
      InstallStep(
        title: '3. Ajouter au PATH',
        body:
            'Pendant l\u2019installation, cochez l\u2019option « Add to PATH » si '
            'elle existe. Sinon : Paramètres > Système > À propos de > '
            'Paramètres avancés du système > Variables d\u2019environnement, puis '
            'ajoutez le dossier `bin` de GnuCOBOL (par exemple '
            '`C:\\GnuCOBOL\\bin`) à la variable `Path`.',
      ),
      InstallStep(
        title: '4. Ouvrir un terminal',
        body:
            'Ouvrez **PowerShell** ou **Windows Terminal** (menu Démarrer). '
            'Important : ouvrez une nouvelle fenêtre après avoir modifié le '
            'PATH, sinon le changement n\u2019est pas pris en compte.',
      ),
      InstallStep(
        title: '5. Vérifier l\u2019installation',
        body: 'Tapez la commande suivante et validez avec Entrée :',
        commands: <String>['cobc -V'],
      ),
      InstallStep(
        title: '6. Installer VS Code',
        body:
            'Téléchargez **Visual Studio Code** (code.visualstudio.com) et '
            'installez-le. Dans VS Code, installez l\u2019extension COBOL de '
            'votre choix pour la coloration syntaxique. VS Code servira à '
            'écrire vos fichiers `.cob`.',
      ),
      InstallStep(
        title: '7. Créer le dossier et le premier programme',
        body:
            'Créez un dossier de travail `cobol-projects`, puis un fichier '
            '`hello.cob` contenant le programme ci-dessous. Compilez-le puis '
            'exécutez-le.',
        commands: <String>[
          'cd cobol-projects',
          'cobc -x -free hello.cob',
          '.\\hello.exe',
        ],
        code:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. HELLO.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    DISPLAY "Bonjour COBOL !".\n'
            '    STOP RUN.',
      ),
    ],
    notes: <InstallStep>[
      InstallStep(
        title: 'Utiliser COBOL avec WSL (solution complémentaire)',
        body:
            '**WSL** (Windows Subsystem for Linux) permet d\u2019avoir un vrai '
            'Linux dans Windows. C\u2019est une solution **complémentaire** : '
            'elle n\u2019est pas obligatoire si GnuCOBOL fonctionne directement '
            'sous Windows.\n'
            'Avantages : environnement identique à un serveur Linux, paquets '
            'simples via `sudo apt install gnucobol`, très proche des '
            'environnements de production.\n'
            'Limites : demande une configuration initiale, le système de '
            'fichiers est un peu plus lent, et il faut un sous-système '
            'supplémentaire sur la machine.\n'
            'Si vous l\u2019activez, suivez le guide Ubuntu/Linux ci-dessous.',
        commands: <String>[
          'wsl --install',
          'sudo apt update',
          'sudo apt install gnucobol',
        ],
      ),
    ],
  ),

  // ------------------------------------------------------------------------
  // LINUX
  // ------------------------------------------------------------------------
  InstallGuide(
    id: 'linux',
    title: 'Installer COBOL sur Linux',
    icon: Icons.terminal,
    intro:
        'Sous Linux, GnuCOBOL s\u2019installe via le gestionnaire de paquets de '
        'votre distribution. La commande exacte dépend de la distribution. '
        'Les exemples ci-dessous couvrent Ubuntu/Debian/Mint, Fedora et Arch '
        'Linux.',
    steps: <InstallStep>[
      InstallStep(
        title: 'Ubuntu / Debian / Linux Mint',
        body:
            'Ouvrez un terminal. **`sudo apt update`** actualise la liste des '
            'paquets disponibles : il faut le faire avant d\u2019installer pour '
            'obtenir les versions à jour.\n'
            '**`sudo apt install gnucobol`** installe GnuCOBOL. `sudo` demande '
            'les droits administrateur : vous devrez taper votre mot de passe. '
            'Confirmez avec `Y` si le terminal le demande.\n'
            'Vérifiez ensuite avec `cobc -V`.',
        commands: <String>[
          'sudo apt update',
          'sudo apt install gnucobol',
          'cobc -V',
        ],
      ),
      InstallStep(
        title: 'Premier programme sur Linux',
        body:
            'Créez un dossier de travail, placez-vous dedans, créez '
            '`hello.cob`, compilez puis exécutez. La commande **`mkdir '
            'cobol-lab`** crée le dossier ; **`cd cobol-lab`** vous y place ; '
            '**`cobc -x -free hello.cob`** compile ; **`./hello`** exécute le fichier '
            'généré (le `./` désigne le dossier courant).',
        commands: <String>[
          'mkdir cobol-lab',
          'cd cobol-lab',
          'cobc -x -free hello.cob',
          './hello',
        ],
        code:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. HELLO.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    DISPLAY "Bonjour COBOL !".\n'
            '    STOP RUN.',
      ),
      InstallStep(
        title: 'Fedora',
        body:
            'Fedora utilise le gestionnaire de paquets **DNF**. Le paquet '
            'GnuCOBOL y est disponible sous le nom `gnucobol`. Actualisez puis '
            'installez, puis vérifiez.',
        commands: <String>[
          'sudo dnf check-update',
          'sudo dnf install gnucobol',
          'cobc -V',
        ],
      ),
      InstallStep(
        title: 'Arch Linux',
        body:
            'Sur Arch Linux, GnuCOBOL se trouve dans l\u2019**AUR** (dépôt de la '
            'communauté) sous le nom `gnucobol`, et non dans les dépôts '
            'officiels : `pacman -S` ne le trouve pas. On installe d\u2019abord '
            'les outils de construction, puis on récupère et construit le '
            'paquet avec `makepkg`.',
        commands: <String>[
          'sudo pacman -Syu --needed base-devel git',
          'git clone https://aur.archlinux.org/gnucobol.git',
          'cd gnucobol',
          'makepkg -si',
          'cobc -V',
        ],
      ),
      InstallStep(
        title: 'Installer VS Code sur Linux',
        body:
            'VS Code s\u2019installe depuis le site officiel '
            '(code.visualstudio.com) ou via le gestionnaire de paquets de '
            'votre distribution. Installez ensuite une extension COBOL pour la '
            'coloration syntaxique.',
      ),
    ],
    notes: <InstallStep>[
      InstallStep(
        title: 'Paquet introuvable ?',
        body:
            'Si votre distribution ne propose pas le paquet `gnucobol` sous ce '
            'nom, cherchez `cobol` dans le gestionnaire de paquets : '
            '`apt search cobol`, `dnf search cobol` ou `pacman -Ss cobol`. '
            'Vous pouvez aussi compiler GnuCOBOL depuis les sources '
            'officielles.',
      ),
    ],
  ),

  // ------------------------------------------------------------------------
  // MACOS
  // ------------------------------------------------------------------------
  InstallGuide(
    id: 'macos',
    title: 'Installer COBOL sur macOS',
    icon: Icons.desktop_mac,
    intro:
        'Sur macOS, la méthode recommandée passe par **Homebrew**, le '
        'gestionnaire de paquets de référence, qui installe GnuCOBOL en une '
        'commande. La procédure est identique sur Apple Silicon (M1/M2/M3/M4) '
        'et Intel.',
    steps: <InstallStep>[
      InstallStep(
        title: '1. Ouvrir le Terminal',
        body:
            'Le Terminal se trouve dans le dossier Applications > Utilitaires '
            '(ou via Spotlight, ⌘ + Espace, tapez « Terminal »).',
      ),
      InstallStep(
        title: '2. Installer Homebrew',
        body:
            'Si Homebrew n\u2019est pas encore installé, lancez la commande '
            'officielle ci-contre. L\u2019installation demande votre mot de '
            'passe administrateur. Pour vérifier : `brew --version`.',
        commands: <String>[
          '/bin/bash -c "\$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"',
          'brew --version',
        ],
      ),
      InstallStep(
        title: '3. Installer GnuCOBOL',
        body:
            'La formule Homebrew de GnuCOBOL se nomme `gnucobol`. Lancer '
            '`brew install gnucobol` télécharge et installe le compilateur et '
            'ses dépendances.',
        commands: <String>['brew install gnucobol'],
      ),
      InstallStep(
        title: '4. Vérifier l\u2019installation',
        body: 'Vérifiez que la commande `cobc` est accessible :',
        commands: <String>['cobc -V'],
      ),
      InstallStep(
        title: '5. Premier programme',
        body:
            'Créez un dossier, le fichier `hello.cob`, compilez et exécutez. '
            'Homebrew installe ses outils dans un dossier qui est ajouté au '
            'PATH automatiquement ; si `cobc` n\u2019est pas trouvé, reportez-vous '
            'aux conseils d\u2019affichage de Homebrew en fin d\u2019installation.',
        commands: <String>[
          'mkdir cobol-lab',
          'cd cobol-lab',
          'cobc -x -free hello.cob',
          './hello',
        ],
        code:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. HELLO.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    DISPLAY "Bonjour COBOL !".\n'
            '    STOP RUN.',
      ),
      InstallStep(
        title: '6. Installer VS Code',
        body:
            'Téléchargez VS Code depuis code.visualstudio.com, déplacez-le '
            'dans Applications, puis installez une extension COBOL.',
      ),
    ],
    notes: <InstallStep>[
      InstallStep(
        title: 'Apple Silicon ou Intel ?',
        body:
            'La commande `uname -m` affiche `arm64` sur Apple Silicon et '
            '`x86_64` sur Intel. Homebrew gère les deux architectures '
            'automatiquement : vous n\u2019avez rien à configurer.',
      ),
      InstallStep(
        title: 'Droits et autorisations',
        body:
            'Si le système refuse de lancer Homebrew ou VS Code, vérifiez dans '
            'Réglages Système > Confidentialité et sécurité que l\u2019application '
            'est autorisée.',
      ),
    ],
  ),
];

/// Fiches de dépannage Windows.
const List<TroubleTicket> kWindowsTroubleshooting = <TroubleTicket>[
  TroubleTicket(
    title: '« invalid indicator » dès la ligne 1',
    symptoms: <String>[
      'cobc affiche « invalid indicator \'F\' at column 7 » sur presque toutes '
          'les lignes.',
    ],
    cause:
        'L\u2019option `-free` manque : avant la version 3.2, le compilateur '
        'lit le fichier en format fixe, où le code ne peut pas commencer avant la colonne 8.',
    solutions: <String>['Ajoutez l\u2019option `-free` à la commande.'],
    commands: <String>['cobc -x -free hello.cob'],
  ),
  TroubleTicket(
    title: '« cobc » n\u2019est pas reconnu',
    symptoms: <String>[
      'Le terminal affiche « cobc n\u2019est pas reconnu en tant que commande '
          'interne ou externe » (ou une erreur similaire).',
    ],
    cause:
        'Le dossier `bin` de GnuCOBOL n\u2019est pas dans le PATH, ou la '
        'fenêtre du terminal n\u2019a pas été rouverte après la modification.',
    solutions: <String>[
      'Vérifiez le PATH dans Paramètres > Système > Variables '
          'd\u2019environnement : le dossier contenant `cobc.exe` doit y figurer.',
      'Fermez puis rouvrez le terminal.',
      'Testez le chemin complet pour confirmer l\u2019emplacement : tapez le '
          'chemin absolu de `cobc.exe`.',
    ],
    commands: <String>['cobc -V'],
  ),
  TroubleTicket(
    title: 'PATH incorrect',
    symptoms: <String>[
      'La commande fonctionne avec le chemin complet mais pas avec `cobc`.',
    ],
    cause:
        'La variable PATH ne pointe pas vers le bon dossier, ou contient des '
        'espaces mal gérés.',
    solutions: <String>[
      'Vérifiez la valeur exacte du PATH, notamment le dossier `bin`.',
      'Évitez les espaces ou parenthèses dans le chemin, ou utilisez des '
          'guillemets.',
      'Redémarrez le terminal après chaque modification.',
    ],
  ),
  TroubleTicket(
    title: 'Fichier introuvable',
    symptoms: <String>[
      'cobc affiche une erreur du type « impossible d\u2019ouvrir hello.cob » ou '
          '« no such file ».',
    ],
    cause:
        'Le fichier n\u2019est pas dans le dossier où se trouve le terminal, ou '
        'le nom est mal orthographié.',
    solutions: <String>[
      'Utilisez `dir` pour lister les fichiers du dossier courant.',
      'Vérifiez le nom exact (casse et orthographe).',
      'Placez le terminal dans le bon dossier avec `cd`.',
    ],
    commands: <String>['dir'],
  ),
  TroubleTicket(
    title: 'Extension « .txt » cachée',
    symptoms: <String>[
      'Le fichier s\u2019appelle `hello.cob.txt` : la compilation échoue ou le '
          'nom affiché ne correspond pas.',
    ],
    cause:
        'Windows masque les extensions connues : le fichier réel est '
        '`hello.cob.txt` alors que le nom affiché semble correct.',
    solutions: <String>[
      'Activez l\u2019affichage des extensions : Explorateur > Afficher > '
          'Extensions de nom de fichier.',
      'Renommez le fichier pour retirer le `.txt` final.',
    ],
  ),
  TroubleTicket(
    title: 'Mauvaise commande',
    symptoms: <String>[
      'Le terminal affiche une erreur de syntaxe, ou une commande inconnue.',
    ],
    cause:
        'La commande tapée ne correspond pas à la syntaxe attendue '
        '(mauvais tirets, mauvaise option, espace manquant).',
    solutions: <String>[
      'Recopiez les commandes de cette application, sans les copier en '
          'retirant des caractères.',
      'Attention : les options `-x` et `-free` prennent un tiret simple, '
          'avec une espace avant chacune et avant le nom du fichier.',
    ],
  ),
  TroubleTicket(
    title: 'Permissions',
    symptoms: <String>[
      'L\u2019installation est bloquée, ou le programme ne peut pas écrire dans '
          'le dossier choisi.',
    ],
    cause:
        'Le compte utilisé n\u2019a pas les droits nécessaires, ou le dossier '
        'd\u2019installation est protégé.',
    solutions: <String>[
      'Relancez l\u2019installation en tant qu\u2019administrateur.',
      'Choisissez un dossier d\u2019installation dans `C:\\` sans droits '
          'restreints.',
    ],
  ),
  TroubleTicket(
    title: 'Terminal dans le mauvais dossier',
    symptoms: <String>[
      'La compilation échoue alors que le fichier existe « quelque part ».',
    ],
    cause:
        'Le terminal n\u2019est pas ouvert dans le dossier contenant votre '
        'fichier `.cob`.',
    solutions: <String>[
      'Dans l\u2019Explorateur, ouvrez le dossier, puis « Ouvrir dans le '
          'terminal » (ou tapez `cd` suivi du chemin).',
      'Vérifiez le dossier courant avec `cd` sans arguments.',
    ],
  ),
  TroubleTicket(
    title: 'Installation incomplète',
    symptoms: <String>[
      'cobc affiche des messages bizarres, ou certains outils manquent.',
    ],
    cause:
        'L\u2019installation de GnuCOBOL a été interrompue, ou une version '
        'incompatible est installée.',
    solutions: <String>[
      'Réinstallez GnuCOBOL depuis la source officielle.',
      'Désinstallez d\u2019abord l\u2019ancienne version.',
    ],
  ),
  TroubleTicket(
    title: 'Caractères spéciaux',
    symptoms: <String>[
      'Le compilateur signale une erreur sur une ligne contenant des accents '
          'ou des symboles.',
    ],
    cause:
        'Un caractère non reconnu (accent, apostrophe courbe, guillemet non '
        'standard) s\u2019est glissé dans le code.',
    solutions: <String>[
      'Préférez des guillemets droits `"` dans le code.',
      'Utilisez un éditeur de code (VS Code) plutôt qu\u2019un traitement de '
          'texte qui transforme les caractères.',
    ],
  ),
];

/// Fiches de dépannage Linux.
const List<TroubleTicket> kLinuxTroubleshooting = <TroubleTicket>[
  TroubleTicket(
    title: '« invalid indicator » dès la ligne 1',
    symptoms: <String>[
      'cobc affiche « invalid indicator \'F\' at column 7 » sur presque toutes '
          'les lignes.',
    ],
    cause:
        'L\u2019option `-free` manque : avant la version 3.2, le compilateur '
        'lit le fichier en format fixe, où le code ne peut pas commencer avant la colonne 8.',
    solutions: <String>['Ajoutez l\u2019option `-free` à la commande.'],
    commands: <String>['cobc -x -free hello.cob'],
  ),
  TroubleTicket(
    title: 'Paquet introuvable',
    symptoms: <String>[
      'apt/dnf/pacman affiche « unable to locate package gnucobol ».',
    ],
    cause:
        'La liste des paquets est obsolète, ou le paquet porte un nom '
        'différent sur cette distribution.',
    solutions: <String>[
      'Actualisez la liste des paquets avant d\u2019installer.',
      'Cherchez le nom réel du paquet.',
    ],
    commands: <String>[
      'sudo apt update',
      'apt search cobol',
      'dnf search cobol',
      'pacman -Ss cobol',
    ],
  ),
  TroubleTicket(
    title: 'Commande « cobc » absente',
    symptoms: <String>[
      '`cobc -V` affiche « commande introuvable » alors que le paquet semble '
          'installé.',
    ],
    cause:
        'Le paquet n\u2019est pas réellement installé, ou le dossier du binaire '
        'n\u2019est pas dans le PATH.',
    solutions: <String>[
      'Vérifiez l\u2019installation avec le gestionnaire de paquets.',
      'Localisez le binaire avec `which cobc` ou `find /usr -name cobc`.',
    ],
    commands: <String>['which cobc'],
  ),
  TroubleTicket(
    title: 'Permissions',
    symptoms: <String>['« Permission denied » pendant l\u2019installation.'],
    cause: 'La commande nécessite les droits administrateur.',
    solutions: <String>[
      'Préfixez la commande avec `sudo` et tapez votre mot de passe.',
    ],
  ),
  TroubleTicket(
    title: 'Dossier incorrect',
    symptoms: <String>[
      'La compilation échoue : le fichier n\u2019est pas dans le dossier '
          'courant.',
    ],
    cause: 'Le terminal n\u2019est pas dans le bon dossier.',
    solutions: <String>[
      'Utilisez `ls` pour lister les fichiers, `cd` pour changer de dossier, '
          '`pwd` pour afficher le dossier courant.',
    ],
    commands: <String>['pwd', 'ls'],
  ),
  TroubleTicket(
    title: 'Exécutable non autorisé',
    symptoms: <String>[
      '« Permission denied » en lançant `./hello`, alors que la compilation a '
          'réussi.',
    ],
    cause: 'Le fichier exécutable n\u2019a pas le droit d\u2019exécution.',
    solutions: <String>[
      'Ajoutez le droit d\u2019exécution avec chmod, ou recompilez : `cobc -x -free` '
          'produit normalement un exécutable directement lançable.',
    ],
    commands: <String>['chmod +x hello', './hello'],
  ),
  TroubleTicket(
    title: 'Erreurs de compilation',
    symptoms: <String>[
      'cobc affiche des messages d\u2019erreur avec des numéros de ligne.',
    ],
    cause:
        'Une erreur de syntaxe dans le code source (point final manquant, '
        'division mal écrite, etc.).',
    solutions: <String>[
      'Lisez le numéro de ligne indiqué par le message.',
      'Vérifiez les points finaux après chaque instruction et chaque division.',
    ],
  ),
  TroubleTicket(
    title: 'Dépendances manquantes',
    symptoms: <String>[
      'L\u2019installation de GnuCOBOL échoue à cause de bibliothèques '
          'manquantes.',
    ],
    cause: 'Des bibliothèques de développement ne sont pas installées.',
    solutions: <String>[
      'Installez les paquets de développement de base de votre distribution, '
          'puis réessayez.',
    ],
  ),
];

/// Fiches de dépannage macOS (résumé).
const List<TroubleTicket> kMacosTroubleshooting = <TroubleTicket>[
  TroubleTicket(
    title: '« invalid indicator » dès la ligne 1',
    symptoms: <String>[
      'cobc affiche « invalid indicator \'F\' at column 7 » sur presque toutes '
          'les lignes.',
    ],
    cause:
        'L\u2019option `-free` manque : avant la version 3.2, le compilateur '
        'lit le fichier en format fixe, où le code ne peut pas commencer avant la colonne 8.',
    solutions: <String>['Ajoutez l\u2019option `-free` à la commande.'],
    commands: <String>['cobc -x -free hello.cob'],
  ),
  TroubleTicket(
    title: '« cobc » introuvable après installation',
    symptoms: <String>[
      '`cobc -V` ne fonctionne pas alors que `brew list gnucobol` montre le '
          'paquet.',
    ],
    cause:
        'Le dossier des binaires Homebrew n\u2019est pas dans le PATH du shell '
        'courant, ou le terminal n\u2019a pas été rouvert.',
    solutions: <String>[
      'Ouvrez un nouveau Terminal.',
      'Si vous utilisez zsh, vérifiez que Homebrew est bien configuré dans '
          '`~/.zprofile` comme indiqué à la fin de son installation.',
      'Tapez le chemin complet pour tester : '
          '`/opt/homebrew/bin/cobc -V` (Apple Silicon) ou '
          '`/usr/local/bin/cobc -V` (Intel).',
    ],
    commands: <String>['/opt/homebrew/bin/cobc -V'],
  ),
  TroubleTicket(
    title: 'Homebrew refuse d\u2019installer',
    symptoms: <String>[
      '« Error: Not a valid owner » ou blocage lors de '
          '`brew install`.',
    ],
    cause:
        'Des fichiers de Homebrew appartiennent à un autre utilisateur (cas '
        'fréquent après une restauration), ou le dossier n\u2019a pas les bons '
        'droits.',
    solutions: <String>[
      'Réparez les permissions du dossier Homebrew puis relancez '
          'l\u2019installation.',
    ],
  ),
  TroubleTicket(
    title: 'Autorisation du système',
    symptoms: <String>[
      'macOS bloque le téléchargement ou l\u2019ouverture d\u2019un outil.',
    ],
    cause: 'Gatekeeper bloque un outil non signé pour les développeurs.',
    solutions: <String>[
      'Dans Réglages Système > Confidentialité et sécurité, autorisez '
          'l\u2019application.',
    ],
  ),
];

/// Liste de toutes les fiches de dépannage (par système).
const List<TroubleTicket> kAllTroubleshooting = <TroubleTicket>[
  ...kWindowsTroubleshooting,
  ...kLinuxTroubleshooting,
  ...kMacosTroubleshooting,
];
