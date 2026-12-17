import '../../../core/models/models.dart';

/// Niveau 0 — Découverte.
///
/// Ce fichier sert de référence de style pour les autres fichiers de niveaux.
const List<Level> levelsGroup0 = <Level>[
  Level(
    id: 'level0',
    number: 0,
    title: 'Découverte',
    subtitle: 'COBOL, c\u2019est quoi ?',
    description:
        'Découvrez ce qu\u2019est COBOL, pourquoi ce langage existe, comment '
        'fonctionne un programme et comment installer un compilateur sur votre '
        'machine.',
    lessons: <Lesson>[
      Lesson(
        id: 'level0.lesson1',
        title: 'COBOL, c\u2019est quoi ?',
        objectives: <String>[
          'Comprendre la signification du sigle COBOL',
          'Situer COBOL parmi les langages de programmation',
          'Savoir pourquoi COBOL est encore utilisé aujourd\u2019hui',
        ],
        explanation:
            'COBOL signifie **CO**mmon **B**usiness **O**riented **L**anguage : '
            'un langage orienté vers la gestion des entreprises. Il a été créé '
            'dans les années 1950 pour permettre de programmer des applications '
            'commerciales (factures, salaires, comptes bancaires) sans être un '
            'spécialiste de la machine.\n'
            'C\u2019est un langage de haut niveau, très proche de l\u2019anglais. Une '
            'ligne comme `DISPLAY "Bonjour"` se lit presque comme une phrase. '
            'Cette lisibilité était un objectif central du langage.',
        analogy:
            'Imaginez un langage fait pour que la personne qui écrit une lettre '
            'administrative et celle qui la relit dans dix ans puissent toutes les '
            'deux la comprendre sans dictionnaire. COBOL est le « français » des '
            'applications de gestion.',
        syntax:
            'Les programmes COBOL sont découpés en **divisions**.\n'
            '```\n'
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. NOM.\n'
            '```',
        example:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. BONJOUR.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    DISPLAY "Bonjour depuis COBOL".\n'
            '    STOP RUN.',
        lineByLine:
            '**IDENTIFICATION DIVISION.** marque le début du programme.\n'
            '**PROGRAM-ID. BONJOUR.** donne un nom interne au programme (ici '
            'BONJOUR).\n'
            '**PROCEDURE DIVISION.** contient les instructions à exécuter.\n'
            '**DISPLAY "..."** affiche un texte à l\u2019écran.\n'
            '**STOP RUN.** termine l\u2019exécution du programme.',
        expectedOutput:
            'Bonjour depuis COBOL\n'
            '(le programme se termine proprement).',
        commonErrors: <String>[
          'Oublier le point final après PROGRAM-ID.',
          'Oublier STOP RUN : le programme peut se terminer bizarrement.',
          'Confondre la division IDENTIFICATION (l\u2019identité) et PROCEDURE '
              '(les actions).',
        ],
        exercisePrompt:
            'Écrivez un programme COBOL qui affiche votre prénom, puis se '
            'termine.',
        hint:
            'Reprenez l\u2019exemple et remplacez "Bonjour depuis COBOL" par '
            'votre prénom.',
        solution:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. PRENOM.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    DISPLAY "Je m\u2019appelle Martin".\n'
            '    STOP RUN.',
        summary:
            'COBOL est un langage orienté gestion, lisible comme de '
            'l\u2019anglais, organisé en divisions. Un programme minimal se résume à '
            'IDENTIFICATION, PROGRAM-ID, PROCEDURE DIVISION, DISPLAY et '
            'STOP RUN.',
      ),
      Lesson(
        id: 'level0.lesson2',
        title: 'Histoire du COBOL',
        objectives: <String>[
          'Connaître les origines de COBOL et le rôle de Grace Hopper',
          'Comprendre le rôle de CODASYL',
          'Savoir situer COBOL dans son époque',
        ],
        explanation:
            'Dans les années 1950, chaque ordinateur se programnait dans son '
            'propre langage machine ou en assembleur. Les entreprises dépensaient '
            'des fortunes en programmeurs et rien n\u2019était réutilisable d\u2019une '
            'machine à l\u2019autre.\n'
            'Grace Hopper, mathématicienne et officier de la marine américaine, a '
            'défendu l\u2019idée de langages proches de l\u2019anglais. En 1959, un '
            'groupe appelé CODASYL (Conference on Data Systems Languages) est '
            'créé pour concevoir un langage de gestion commun. COBOL est né de '
            'ces travaux et les premières spécifications datent de 1960.',
        analogy:
            'Avant COBOL, chaque marque d\u2019ordinateur parlait sa propre langue. '
            'CODASYL a joué le rôle d\u2019un « traité de paix linguistique » : '
            'une langue commune pour les affaires.',
        syntax: null,
        example: null,
        lineByLine: null,
        expectedOutput: null,
        commonErrors: <String>[
          'Croire que COBOL a été créé par une seule personne : il est issu '
              'd\u2019un travail collectif (CODASYL).',
          'Confondre Grace Hopper avec l\u2019inventeur du premier ordinateur.',
        ],
        exercisePrompt:
            'Citez trois raisons qui ont motivé la création de COBOL.',
        hint: 'Pensez au coût, à la portabilité et à la lisibilité.',
        solution:
            '1. Le coût énorme de la programmation des machines.\n'
            '2. Le besoin de programmes portables d\u2019une machine à l\u2019autre.\n'
            '3. Le besoin d\u2019un langage lisible par les non-spécialistes '
            '(gestion, commerce).',
        summary:
            'COBOL est né en 1959-1960 des travaux de CODASYL, inspiré par '
            'Grace Hopper, pour créer un langage de gestion commun et lisible.',
      ),
      Lesson(
        id: 'level0.lesson3',
        title: 'Comment fonctionne un programme',
        objectives: <String>[
          'Comprendre la différence entre code source et fichier exécutable',
          'Comprendre le rôle du compilateur',
          'Découvrir le cycle édition → compilation → exécution',
        ],
        explanation:
            'Un programme COBOL commence sa vie comme un **fichier texte** '
            'qu\u2019on écrit dans un éditeur. Ce texte s\u2019appelle le **code '
            'source** (extension `.cob` ou `.cbl`). La machine ne comprend pas '
            'ce texte : elle comprend du langage machine.\n'
            'Le **compilateur** transforme le code source en code machine. '
            'GnuCOBOL fournit la commande `cobc`. Le résultat est un fichier '
            'exécutable que l\u2019on peut lancer.\n'
            'Nous utilisons toujours deux options : `-x` pour créer un '
            'exécutable, et `-free` pour le **format libre**, où le code '
            'peut commencer dès la première colonne de la ligne.',
        analogy:
            'Écrire un programme, c\u2019est écrire la recette d\u2019un gâteau. Le '
            'compilateur est le cuisinier : il lit la recette (le code) et '
            'produit le gâteau (l\u2019exécutable). Si la recette contient une '
            'erreur, le cuisinier s\u2019arrête et signale le problème.',
        syntax:
            'Compilation :\n'
            '```\n'
            'cobc -x -free mon_programme.cob\n'
            '```\n'
            'Exécution (Linux/macOS) :\n'
            '```\n'
            './mon_programme\n'
            '```',
        example:
            '*> hello.cob\n'
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. HELLO.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    DISPLAY "Hello".\n'
            '    STOP RUN.',
        lineByLine:
            'La ligne `*> hello.cob` est un commentaire : elle est ignorée '
            'par le compilateur.\n'
            'Les divisions et instructions restent les mêmes qu\u2019à la leçon '
            'précédente.',
        expectedOutput:
            'Après compilation puis exécution, le programme affiche `Hello`.',
        commonErrors: <String>[
          'Compiler un fichier qui n\u2019existe pas (mauvaise extension).',
          'Exécuter le fichier source au lieu du fichier compilé.',
          'Oublier l\u2019option `-x` : sans elle, GnuCOBOL ne crée pas '
              'd\u2019exécutable.',
          'Oublier l\u2019option `-free` : avant la version 3.2, GnuCOBOL '
              'répond « invalid indicator \'F\' at column 7 », car il croit '
              'lire l\u2019ancien format à colonnes fixes.',
        ],
        exercisePrompt:
            'Expliquez en une phrase la différence entre `hello.cob` et le '
            'fichier `hello` généré.',
        hint: 'Lequel est écrit par un humain, lequel est compris par la machine ?',
        solution:
            '`hello.cob` est le code source écrit par le programmeur. Le fichier '
            '`hello` est l\u2019exécutable produit par le compilateur : c\u2019est lui '
            'que la machine exécute.',
        summary:
            'Le code source est écrit par l\u2019humain, compilé par `cobc` en '
            'fichier exécutable, puis exécuté par le système.',
      ),
      Lesson(
        id: 'level0.lesson4',
        title: 'Qu\u2019est-ce qu\u2019un compilateur ?',
        objectives: <String>[
          'Comprendre le rôle d\u2019un compilateur',
          'Découvrir GnuCOBOL',
          'Apprendre à vérifier la présence d\u2019un compilateur',
        ],
        explanation:
            'Un **compilateur** est un programme qui traduit un code source '
            'écrit dans un langage de programmation (ici COBOL) vers du code '
            'que la machine peut exécuter. Il signale aussi les erreurs de '
            'syntaxe.\n'
            '**GnuCOBOL** (commande `cobc`) est la version libre de référence '
            'pour apprendre COBOL. Elle est disponible sur Windows, Linux et '
            'macOS, ce qui la rend idéale pour cet apprentissage.',
        analogy:
            'Un compilateur est un traducteur très tatillon : si vous écrivez '
            'une virgule au mauvais endroit, il refuse de traduire et vous '
            'montre la ligne fautive.',
        syntax:
            'Vérifier que GnuCOBOL est installé :\n'
            '```\n'
            'cobc -V\n'
            '```',
        example:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. TEST.\n'
            'PROCEDURE DIVISION.\n'
            '    DISPLAY "OK".\n'
            '    STOP RUN.',
        lineByLine:
            'Ce programme minimal sert uniquement à tester que la compilation '
            'fonctionne sur votre machine.',
        expectedOutput:
            '`cobc -V` affiche la version de GnuCOBOL, par exemple '
            '`cobc (GnuCOBOL) 3.2.0`.',
        commonErrors: <String>[
          'Le message « cobc : commande not found » signifie que GnuCOBOL '
              'n\u2019est pas installé ou pas accessible.',
          'Une version trop ancienne de GnuCOBOL peut refuser certaines '
              'syntaxes.',
        ],
        exercisePrompt:
            'Lancez `cobc -V` dans votre terminal et notez la version '
            'affichée.',
        hint: 'La commande s\u2019exécute dans le terminal, pas dans l\u2019éditeur.',
        solution:
            'La version affichée ressemble à `cobc (GnuCOBOL) 3.x` : votre '
            'environnement est prêt.',
        summary:
            'Le compilateur traduit le code source en programme exécutable. '
            'GnuCOBOL (`cobc`) est la référence libre pour apprendre COBOL.',
      ),
      Lesson(
        id: 'level0.lesson5',
        title: 'Installer son environnement COBOL',
        objectives: <String>[
          'Savoir où trouver le guide d\u2019installation',
          'Comprendre les étapes clés : installateur, PATH, vérification',
          'Installer GnuCOBOL sur sa machine',
        ],
        explanation:
            'Installer COBOL revient à installer le compilateur GnuCOBOL puis '
            'à vérifier qu\u2019il est accessible depuis le terminal.\n'
            'Cette application contient un guide complet par système '
            'd\u2019exploitation dans la section **Installer COBOL** : Windows, '
            'Linux (Ubuntu/Debian, Fedora, Arch) et macOS.\n'
            'Après installation, la commande `cobc -V` doit afficher la '
            'version du compilateur.',
        analogy:
            'Installer un compilateur, c\u2019est comme installer une cuisine '
            'avant de cuisiner : il faut l\u2019outillage, vérifier que les '
            'placards sont accessibles (le PATH), puis essayer une première '
            'recette.',
        syntax:
            'Étapes générales :\n'
            '```\n'
            '# 1. Installer GnuCOBOL (selon son système)\n'
            '# 2. Ouvrir un nouveau terminal\n'
            '# 3. Vérifier :\n'
            'cobc -V\n'
            '```',
        example: null,
        lineByLine: null,
        expectedOutput: null,
        commonErrors: <String>[
          'Oublier de rouvrir le terminal après installation : le PATH n\u2019est '
              'pas rechargé.',
          'Installer mais ne pas vérifier avec `cobc -V`.',
        ],
        exercisePrompt:
            'Ouvrez la section « Installer COBOL » de cette application, '
            'suivez le guide de votre système, puis vérifiez avec `cobc -V`.',
        hint:
            'Le guide Windows recommande Windows Terminal ou PowerShell ; '
            'Linux et macOS utilisent le terminal classique.',
        solution:
            '`cobc -V` affiche une ligne commençant par `cobc (GnuCOBOL)` : '
            'l\u2019installation est réussie.',
        summary:
            'Le guide d\u2019installation de l\u2019application vous accompagne '
            'système par système ; l\u2019objectif est d\u2019obtenir `cobc -V` qui '
            'répond correctement.',
      ),
      Lesson(
        id: 'level0.lesson6',
        title: 'Mon premier programme',
        objectives: <String>[
          'Créer un dossier de travail',
          'Écrire un premier fichier .cob',
          'Compiler puis exécuter son premier programme',
        ],
        explanation:
            'Le moment de vérité : écrire, compiler et exécuter un premier '
            'programme COBOL.\n'
            'Créez un dossier `cobol-projects`, puis un fichier `hello.cob` '
            'contenant le programme ci-contre. Compilez-le avec `cobc -x '
            '-free hello.cob` et exécutez le fichier généré.',
        analogy:
            'C\u2019est le « allumer sa première machine » de l\u2019apprenti '
            'programmeur : une fois que ça marche, tout devient possible.',
        syntax:
            'Sous Linux/macOS :\n'
            '```\n'
            'mkdir cobol-projects\n'
            'cd cobol-projects\n'
            'cobc -x -free hello.cob\n'
            './hello\n'
            '```',
        example:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. HELLO.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    DISPLAY "Bonjour COBOL !".\n'
            '    STOP RUN.',
        lineByLine:
            '**IDENTIFICATION DIVISION.** : début du programme.\n'
            '**PROGRAM-ID. HELLO.** : le programme s\u2019appelle HELLO.\n'
            '**PROCEDURE DIVISION.** : début des instructions.\n'
            '**DISPLAY "Bonjour COBOL !".** : affiche le message.\n'
            '**STOP RUN.** : termine le programme.',
        expectedOutput: '`Bonjour COBOL !` s\u2019affiche dans le terminal.',
        commonErrors: <String>[
          'Compiler depuis le mauvais dossier : le terminal doit être dans '
              '`cobol-projects`.',
          'Écrire le fichier avec une extension cachée `.cob.txt` (Windows).',
          'Oublier le point final après une instruction.',
        ],
        exercisePrompt:
            'Modifiez le programme pour afficher « Mon premier programme COBOL '
            'fonctionne ! », recompilez et exécutez.',
        hint: 'Seul le contenu entre guillemets du DISPLAY change.',
        solution:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. HELLO.\n'
            'PROCEDURE DIVISION.\n'
            '    DISPLAY "Mon premier programme COBOL fonctionne !".\n'
            '    STOP RUN.',
        summary:
            'Écrire, compiler avec `cobc -x -free` puis exécuter : vous avez créé '
            'votre premier programme COBOL. Bravo, programmeur !',
      ),
    ],
  ),
];
