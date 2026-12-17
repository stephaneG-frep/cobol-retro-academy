import '../../../core/models/models.dart';

/// Niveaux 1 à 4 — Premiers pas, données, interaction, calculs.
///
/// Ce fichier contient les leçons des niveaux 1 à 4 : la structure d'un
/// programme COBOL, la déclaration des données, la saisie et l'affichage,
/// puis les premiers calculs arithmétiques.
const List<Level> levelsGroup1_4 = <Level>[
  Level(
    id: 'level1',
    number: 1,
    title: 'Premiers pas',
    subtitle: 'La structure d\u2019un programme COBOL',
    description:
        'Apprenez la structure d\u2019un programme COBOL : la division '
        'd\u2019identification, le nom du programme, la division des procédures, '
        'l\u2019affichage, la terminaison et les commentaires.',
    lessons: <Lesson>[
      Lesson(
        id: 'level1.lesson1',
        title: 'IDENTIFICATION DIVISION',
        objectives: <String>[
          'Comprendre le rôle de la division IDENTIFICATION',
          'Connaître les éléments obligatoires et facultatifs',
          'Savoir que cette division n\u2019exécute rien',
        ],
        explanation:
            'La division **IDENTIFICATION** est la carte d\u2019identité du '
            'programme : elle ouvre toujours le fichier source. Elle ne '
            'contient aucune instruction à exécuter : elle ne fait que '
            'renseigner le compilateur et le lecteur humain.\n'
            'Le seul élément réellement obligatoire est **PROGRAM-ID**, qui '
            'donne un nom au programme. D\u2019autres mentions comme **AUTHOR** '
            '(l\u2019auteur) et **DATE-WRITTEN** (la date d\u2019écriture) sont '
            'facultatives et servent de documentation interne.\n'
            'On termine la division par un point final, comme toutes les '
            'divisions.',
        analogy:
            'La division IDENTIFICATION, c\u2019est la page de garde d\u2019un cahier : '
            'le nom du programme écrit en gros, l\u2019auteur, la date. On peut '
            'rouvrir le cahier des années plus tard et savoir immédiatement de '
            'quoi il s\u2019agit, sans lire une seule ligne de code.',
        syntax:
            '```\n'
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. NOM-DU-PROGRAMME.\n'
            '```\n'
            'Mentions facultatives :\n'
            '```\n'
            'AUTHOR. VOTRE-NOM.\n'
            'DATE-WRITTEN. 2026-08-16.\n'
            '```',
        example:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. EXEMPLE1.\n'
            'AUTHOR. VOTRE-NOM.\n'
            'DATE-WRITTEN. 2026-08-16.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    DISPLAY "Premier programme".\n'
            '    STOP RUN.',
        lineByLine:
            '**IDENTIFICATION DIVISION.** : ouverture de la division '
            'd\u2019identification.\n'
            '**PROGRAM-ID. EXEMPLE1.** : nom interne du programme (obligatoire).\n'
            '**AUTHOR. VOTRE-NOM.** : mention facultative, l\u2019auteur.\n'
            '**DATE-WRITTEN. 2026-08-16.** : mention facultative, la date '
            'd\u2019écriture.\n'
            '**PROCEDURE DIVISION.** : les actions à exécuter.\n'
            '**DISPLAY "Premier programme".** : affiche le texte.\n'
            '**STOP RUN.** : termine le programme.',
        expectedOutput:
            'Premier programme\n'
            '(le programme se termine proprement).',
        commonErrors: <String>[
          'Oublier le point final après IDENTIFICATION DIVISION.',
          'Mettre une instruction exécutable dans IDENTIFICATION DIVISION : '
              'cette division décrit, elle n\u2019agit pas.',
          'Confondre point final et point-virgule : en COBOL, c\u2019est le point '
              'final qui termine les instructions.',
        ],
        exercisePrompt:
            'Écrivez la division d\u2019identification d\u2019un programme nommé '
            'FACTURE, avec l\u2019auteur et la date d\u2019écriture, puis une division '
            'PROCEDURE minimale.',
        hint: 'Complétez l\u2019exemple : remplacez le PROGRAM-ID par FACTURE.',
        solution:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. FACTURE.\n'
            'AUTHOR. VOTRE-NOM.\n'
            'DATE-WRITTEN. 2026-08-16.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    DISPLAY "Facturation".\n'
            '    STOP RUN.',
        summary:
            'IDENTIFICATION DIVISION ouvre le programme et donne son '
            'identité. PROGRAM-ID est obligatoire ; AUTHOR et DATE-WRITTEN '
            'sont de la documentation facultative.',
      ),
      Lesson(
        id: 'level1.lesson2',
        title: 'PROGRAM-ID',
        objectives: <String>[
          'Donner un nom correct à un programme',
          'Connaître les règles de nommage',
          'Différencier nom interne et nom de fichier',
        ],
        explanation:
            '**PROGRAM-ID** donne son nom interne au programme, le nom sous '
            'lequel le système l\u2019identifie (par exemple dans un enchaînement '
            'de programmes).\n'
            'Règles de nommage : le nom commence par une lettre et ne '
            'contient que des lettres, des chiffres et le tiret (`-`). Pas '
            'd\u2019espace, pas d\u2019accent, pas de caractère spécial. On utilise '
            'souvent le tiret pour séparer les mots, comme dans '
            '`CALCUL-SALAIRE`. En pratique, on écrit le nom en majuscules.\n'
            'Le nom du fichier source peut être différent du PROGRAM-ID : le '
            'fichier `facture.cob` peut contenir un programme nommé '
            'FACTURE-2026.',
        analogy:
            'Le PROGRAM-ID, c\u2019est l\u2019état civil du programme : le nom officiel '
            'qui sert au compilateur. Le nom du fichier, c\u2019est l\u2019étiquette du '
            'dossier dans l\u2019armoire : pratique, mais pas officiel.',
        syntax:
            '```\n'
            'PROGRAM-ID. NOM-DU-PROGRAMME.\n'
            '```\n'
            'Exemples de noms valides :\n'
            '```\n'
            '    PROGRAM-ID. BONJOUR.\n'
            '    PROGRAM-ID. CALCUL-SALAIRE.\n'
            '    PROGRAM-ID. FACTURE1.\n'
            '```',
        example:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. CALCUL-PRIX.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    DISPLAY "Calcul du prix".\n'
            '    STOP RUN.',
        lineByLine:
            '**PROGRAM-ID. CALCUL-PRIX.** : le programme s\u2019appelle '
            'CALCUL-PRIX, deux mots reliés par un tiret, en majuscules.\n'
            'Le reste du programme est identique aux exemples précédents.',
        expectedOutput: '`Calcul du prix` s\u2019affiche à l\u2019écran.',
        commonErrors: <String>[
          'Mettre un espace dans le nom : `CALCUL PRIX` est refusé, il faut '
              '`CALCUL-PRIX`.',
          'Commencer par un chiffre : `1FACTURE` est invalide.',
          'Utiliser un accent ou un caractère spécial : `CALCUL-PRIX%` est '
              'refusé.',
        ],
        exercisePrompt:
            'Choisissez un nom valide pour un programme qui calcule le total '
            'd\u2019un panier, puis écrivez le programme minimal complet.',
        hint:
            'Le nom est en majuscules, sans espace ; le tiret `-` est autorisé '
            'pour séparer les mots.',
        solution:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. TOTAL-PANIER.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    DISPLAY "Total panier".\n'
            '    STOP RUN.',
        summary:
            'PROGRAM-ID est l\u2019identité interne du programme. Le nom commence '
            'par une lettre et ne contient que lettres, chiffres et tirets.',
      ),
      Lesson(
        id: 'level1.lesson3',
        title: 'PROCEDURE DIVISION',
        objectives: <String>[
          'Comprendre que PROCEDURE DIVISION contient les actions',
          'Savoir que les instructions s\u2019exécutent dans l\u2019ordre',
          'Terminer chaque instruction par un point final',
        ],
        explanation:
            'La division **PROCEDURE** est le cœur vivant du programme : '
            'c\u2019est elle qui contient les instructions exécutées par la '
            'machine. Tout ce qui précède (IDENTIFICATION, puis DATA pour les '
            'données) ne fait que décrire ; ici, on agit.\n'
            'Chaque instruction se termine par un **point final**. Les '
            'instructions s\u2019exécutent de haut en bas, dans l\u2019ordre exact où '
            'elles sont écrites. Un programme minimal se réduit souvent à une '
            'série de DISPLAY et à un STOP RUN.',
        analogy:
            'Le programme est un livre de cuisine. IDENTIFICATION, c\u2019est la '
            'couverture ; DATA DIVISION, la liste des ingrédients ; PROCEDURE '
            'DIVISION, la recette : les étapes à suivre une par une, dans '
            'l\u2019ordre, du premier geste au dernier.',
        syntax:
            'PROCEDURE DIVISION.\n'
            '    instruction-1.\n'
            '    instruction-2.\n'
            '    ...',
        example:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. RECETTE.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    DISPLAY "Étape 1 : préparer".\n'
            '    DISPLAY "Étape 2 : cuire".\n'
            '    DISPLAY "Étape 3 : servir".\n'
            '    STOP RUN.',
        lineByLine:
            '**PROCEDURE DIVISION.** : ouverture de la division des actions.\n'
            'Chaque **DISPLAY** est une instruction exécutée dans l\u2019ordre.\n'
            '**STOP RUN.** : dernière instruction, elle met fin au programme.',
        expectedOutput:
            'Étape 1 : préparer\n'
            'Étape 2 : cuire\n'
            'Étape 3 : servir',
        commonErrors: <String>[
          'Oublier le point final : le compilateur ne sait pas où s\u2019arrête '
              'l\u2019instruction.',
          'Écrire une instruction avant PROCEDURE DIVISION : les actions ont '
              'leur propre division.',
          'Croire que l\u2019ordre n\u2019a pas d\u2019importance : l\u2019ordre détermine le '
              'déroulement du programme.',
        ],
        exercisePrompt:
            'Écrivez un programme qui affiche trois étapes d\u2019un montage, dans '
            'l\u2019ordre, puis se termine.',
        hint: 'Empilez trois DISPLAY l\u2019un après l\u2019autre, puis STOP RUN.',
        solution:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. MONTAGE.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    DISPLAY "Étape 1 : déballer".\n'
            '    DISPLAY "Étape 2 : fixer".\n'
            '    DISPLAY "Étape 3 : vérifier".\n'
            '    STOP RUN.',
        summary:
            'PROCEDURE DIVISION contient les actions, exécutées de haut en '
            'bas. Chaque instruction se termine par un point final ; STOP RUN '
            'clôt le programme.',
      ),
      Lesson(
        id: 'level1.lesson4',
        title: 'DISPLAY',
        objectives: <String>[
          'Afficher un texte avec DISPLAY',
          'Afficher plusieurs éléments dans une même instruction',
          'Savoir que le texte littéral s\u2019écrit entre guillemets',
        ],
        explanation:
            '**DISPLAY** envoie du texte ou des valeurs dans la sortie du '
            'programme (en général le terminal). On le reconnaît au mot-clé '
            'DISPLAY suivi de ce qu\u2019on veut afficher : un texte entre '
            'guillemets, une variable, ou les deux.\n'
            'Une instruction peut afficher plusieurs éléments : `DISPLAY '
            '"Cours " "niveau 1"` affiche les deux textes l\u2019un après '
            'l\u2019autre. GnuCOBOL n\u2019ajoute pas d\u2019espace automatiquement : '
            'chaque espace doit être écrit dans les guillemets.\n'
            'Les guillemets doubles (`"`) marquent le texte littéral. Sans '
            'eux, un mot est interprété comme une variable.',
        analogy:
            'DISPLAY est le haut-parleur du programme : tout ce qu\u2019on lui '
            'confie, il le proclame à l\u2019écran, exactement dans l\u2019ordre et avec '
            'les espaces qu\u2019on lui a donnés.',
        syntax:
            'DISPLAY "texte".\n'
            'DISPLAY "texte " AUTRE-TEXTE.\n'
            'DISPLAY "premier" " deuxième".\n',
        example:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. AFFICHE.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    DISPLAY "Bienvenue au COBOL".\n'
            '    DISPLAY "Cours " "niveau 1".\n'
            '    STOP RUN.',
        lineByLine:
            '**DISPLAY "Bienvenue au COBOL".** : affiche un texte littéral.\n'
            '**DISPLAY "Cours " "niveau 1".** : deux littéraux affichés '
            'l\u2019un après l\u2019autre ; l\u2019espace entre les mots est contenu dans le '
            'premier littéral.\n'
            '**STOP RUN.** : termine le programme.',
        expectedOutput:
            'Bienvenue au COBOL\n'
            'Cours niveau 1',
        commonErrors: <String>[
          'Oublier les guillemets : `DISPLAY Bonjour` est invalide, Bonjour '
              'serait pris pour une variable.',
          'Utiliser des guillemets simples pour le texte : COBOL attend des '
              'guillemets doubles.',
          'Oublier l\u2019espace dans le littéral : `DISPLAY "Cours" "niveau"` '
              'affiche « Coursniveau ».',
        ],
        exercisePrompt:
            'Écrivez un programme qui affiche « Le COBOL » puis « c\u2019est '
            'génial » en deux instructions DISPLAY.',
        hint:
            'Chaque DISPLAY affiche un littéral entre guillemets doubles, '
            'suivi d\u2019un point final.',
        solution:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. JOIE.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    DISPLAY "Le COBOL".\n'
            '    DISPLAY "c\u2019est génial".\n'
            '    STOP RUN.',
        summary:
            'DISPLAY affiche textes et variables dans la sortie. Plusieurs '
            'éléments peuvent se suivre dans une même instruction ; les '
            'espaces s\u2019écrivent dans les littéraux.',
      ),
      Lesson(
        id: 'level1.lesson5',
        title: 'STOP RUN',
        objectives: <String>[
          'Terminer proprement un programme',
          'Différencier STOP RUN et GOBACK',
          'Placer STOP RUN en fin de programme',
        ],
        explanation:
            '**STOP RUN** met fin à l\u2019exécution du programme et rend la main '
            'au système d\u2019exploitation. On le place en dernière instruction de '
            'la division PROCEDURE.\n'
            '**GOBACK** est son cousin : il retourne au programme appelant. '
            'C\u2019est utile quand un programme en appelle un autre (comme une '
            'fonction), mais pour un programme isolé, STOP RUN est le plus '
            'simple et le plus sûr.\n'
            'Un programme qui se termine sans STOP RUN peut s\u2019arrêter de façon '
            'inattendue selon le compilateur : soyez toujours explicite sur la '
            'fin.',
        analogy:
            'STOP RUN, c\u2019est le mot « Fin » en bas d\u2019un document : le '
            'programme annonce clairement que la dernière page est tournée. '
            'GOBACK, c\u2019est « je reviens à ce que je faisais avant », quand le '
            'programme était appelé par un autre.',
        syntax:
            'PROCEDURE DIVISION.\n'
            '    ... instructions ...\n'
            '    STOP RUN.',
        example:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. FIN.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    DISPLAY "Début du programme".\n'
            '    DISPLAY "Travail en cours".\n'
            '    STOP RUN.',
        lineByLine:
            '**DISPLAY "Début du programme".** : première action exécutée.\n'
            '**DISPLAY "Travail en cours".** : seconde action.\n'
            '**STOP RUN.** : dernière instruction, elle termine l\u2019exécution '
            'proprement.',
        expectedOutput:
            'Début du programme\n'
            'Travail en cours\n'
            '(le programme se termine proprement).',
        commonErrors: <String>[
          'Oublier STOP RUN à la fin du programme.',
          'Placer STOP RUN trop tôt : tout ce qui suit ne s\u2019exécutera jamais.',
          'Confondre STOP RUN (fin totale) et GOBACK (retour au programme '
              'appelant).',
        ],
        exercisePrompt:
            'Écrivez un programme qui affiche « Bonjour » puis « Au revoir » '
            'et se termine proprement avec STOP RUN.',
        hint: 'Deux DISPLAY, puis STOP RUN en dernière ligne.',
        solution:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. SALUT.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    DISPLAY "Bonjour".\n'
            '    DISPLAY "Au revoir".\n'
            '    STOP RUN.',
        summary:
            'STOP RUN termine l\u2019exécution du programme de façon nette. '
            'GOBACK, lui, retourne au programme appelant : à réserver à la '
            'modularité.',
      ),
      Lesson(
        id: 'level1.lesson6',
        title: 'Les commentaires',
        objectives: <String>[
          'Écrire un commentaire avec *>',
          'Connaître le rôle du * en format fixe (colonne 7)',
          'Rendre son code lisible et documenté',
        ],
        explanation:
            'Un **commentaire** est du texte ignoré par le compilateur : il '
            'sert à expliquer le code à ceux qui le liront (vous-même dans six '
            'mois compris).\n'
            'En format libre, la forme la plus courante, un commentaire '
            'commence par **`*>`**. Il peut occuper une ligne entière ou être '
            'placé en fin de ligne, après une instruction.\n'
            'C\u2019est le format utilisé dans cette application, activé par '
            'l\u2019option `-free` de `cobc`.\n'
            'En format fixe (l\u2019ancien format des cartes perforées), une ligne '
            'dont la colonne 7 contient une étoile `*` est un commentaire. De '
            'nos jours, on préfère `*>` : il est plus simple et fonctionne '
            'partout.',
        analogy:
            'Un commentaire, c\u2019est une note de la main du cuisinier dans la '
            'marge de la recette : « attention, le four est capricieux ». La '
            'machine l\u2019ignore, mais le cuisinier de demain vous en '
            'remerciera.',
        syntax:
            '*> un commentaire qui occupe une ligne entière\n'
            '    DISPLAY "Hello".  *> un commentaire en fin de ligne\n',
        example:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. DOC.\n'
            '\n'
            '*> Ce programme illustre l\u2019usage des commentaires.\n'
            'PROCEDURE DIVISION.\n'
            '    DISPLAY "Code commenté".  *> l\u2019affichage principal\n'
            '    STOP RUN.',
        lineByLine:
            '**`*> Ce programme illustre...`** : commentaire de ligne entière, '
            'ignoré par le compilateur.\n'
            '**DISPLAY "Code commenté". `*> ...`** : l\u2019instruction est suivie '
            'd\u2019un commentaire de fin de ligne.\n'
            '**STOP RUN.** : fin du programme.',
        expectedOutput: 'Code commenté',
        commonErrors: <String>[
          'Utiliser `*` seul en format libre : il faut `*>`.',
          'Croire qu\u2019un commentaire corrige une erreur : une ligne mal '
              'écrite reste une erreur, commentée ou non.',
          'Couper une instruction en deux avec un commentaire : le '
              'commentaire doit rester en fin de ligne.',
        ],
        exercisePrompt:
            'Reprenez votre programme « Mon premier programme » et ajoutez '
            'trois commentaires pour expliquer le code.',
        hint:
            'Placez un commentaire `*>` au-dessus de la division et un autre '
            'en fin de ligne d\u2019un DISPLAY.',
        solution:
            '*> Ce programme affiche un message :\n'
            '*> il est écrit pour illustrer les commentaires.\n'
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. DOC.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    DISPLAY "Mon premier programme".  *> affichage\n'
            '    STOP RUN.',
        summary:
            '`*>` ouvre un commentaire en format libre ; en format fixe, '
            'l\u2019étoile se place en colonne 7. Les commentaires rendent le code '
            'lisible et la machine les ignore.',
      ),
    ],
  ),
  Level(
    id: 'level2',
    number: 2,
    title: 'Les données',
    subtitle: 'Variables, PIC et valeurs',
    description:
        'Découvrez la division des données : variables, clauses PIC et '
        'VALUE, champs numériques et alphanumériques, et copie de valeurs '
        'avec MOVE.',
    lessons: <Lesson>[
      Lesson(
        id: 'level2.lesson1',
        title: 'DATA DIVISION et WORKING-STORAGE SECTION',
        objectives: <String>[
          'Placer la division DATA au bon endroit',
          'Comprendre le rôle de WORKING-STORAGE SECTION',
          'Savoir que les variables se déclarent avant de s\u2019utiliser',
        ],
        explanation:
            'Un programme ne vit pas que d\u2019instructions : il manipule des '
            '**données** — des textes, des nombres, des montants. En COBOL, '
            'on les déclare dans la division **DATA**, qui se place après '
            'IDENTIFICATION DIVISION et avant PROCEDURE DIVISION.\n'
            'Dans cette division, la section la plus utilisée est '
            '**WORKING-STORAGE SECTION** : c\u2019est la mémoire de travail du '
            'programme, où vivent ses variables internes. Chaque variable y '
            'est décrite avec un **niveau** (01), un **nom**, une **picture** '
            '(PIC) et parfois une **valeur initiale** (VALUE).\n'
            'On déclare d\u2019abord, on utilise ensuite : rien ne se crée dans '
            'PROCEDURE DIVISION.',
        analogy:
            'Si PROCEDURE DIVISION est la cuisine, DATA DIVISION est le '
            'garde-manger : on y range les ingrédients (les variables) avant '
            'de commencer à cuisiner. Le chef ne court pas au marché en '
            'pleine recette : tout est prévu à l\u2019avance.',
        syntax:
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 NOM-DE-LA-VARIABLE PIC ... VALUE ....\n',
        example:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. DONNEES.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 NOM PIC X(10) VALUE "ALICE".\n'
            '01 AGE PIC 99 VALUE 30.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    DISPLAY "Nom : " NOM.\n'
            '    DISPLAY "Age : " AGE.\n'
            '    STOP RUN.',
        lineByLine:
            '**DATA DIVISION.** : ouverture de la division des données.\n'
            '**WORKING-STORAGE SECTION.** : section des variables internes du '
            'programme.\n'
            '**01 NOM PIC X(10) VALUE "ALICE".** : variable texte de 10 '
            'caractères, initialisée à ALICE.\n'
            '**01 AGE PIC 99 VALUE 30.** : variable numérique à 2 chiffres, '
            'initialisée à 30.\n'
            '**DISPLAY "Nom : " NOM.** : affiche le contenu de la variable '
            'NOM.\n'
            '**DISPLAY "Age : " AGE.** : affiche le contenu de la variable '
            'AGE.',
        expectedOutput:
            'Nom : ALICE\n'
            'Age : 30',
        commonErrors: <String>[
          'Oublier DATA DIVISION et déclarer une variable « à la volée » '
              'dans PROCEDURE DIVISION : en COBOL, on déclare avant '
              'd\u2019utiliser.',
          'Mettre WORKING-STORAGE SECTION à la place de DATA DIVISION : une '
              'section appartient à une division.',
          'Oublier le point final après la ligne de déclaration.',
        ],
        exercisePrompt:
            'Écrivez un programme qui déclare une variable VILLE (texte) et '
            'une variable CP (5 chiffres), les initialise, puis les affiche.',
        hint:
            'Deux lignes `01` dans WORKING-STORAGE SECTION, puis deux DISPLAY '
            'dans PROCEDURE DIVISION.',
        solution:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. ADRESSE.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 VILLE PIC X(10) VALUE "PARIS".\n'
            '01 CP PIC 99999 VALUE 75000.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    DISPLAY "Ville : " VILLE.\n'
            '    DISPLAY "Code postal : " CP.\n'
            '    STOP RUN.',
        summary:
            'DATA DIVISION déclare les données du programme ; WORKING-STORAGE '
            'SECTION contient les variables internes. On déclare avant '
            'd\u2019agir.',
      ),
      Lesson(
        id: 'level2.lesson2',
        title: 'Les variables',
        objectives: <String>[
          'Déclarer une variable avec son niveau et son nom',
          'Connaître les règles de nommage des variables',
          'Lire une déclaration complète : 01, nom, PIC, VALUE',
        ],
        explanation:
            'En COBOL, une **variable** est une zone de mémoire nommée. On '
            'la déclare dans WORKING-STORAGE SECTION avec un **niveau**, un '
            '**nom** et une **description**. Le niveau **01** est le niveau le '
            'plus courant pour une variable simple ; il indique la première '
            'couche d\u2019une organisation.\n'
            'Le nom suit les mêmes règles que PROGRAM-ID : lettres, chiffres, '
            'tiret, pas d\u2019espace, pas de début par un chiffre. On l\u2019écrit en '
            'majuscules et on le choisit explicite : `TOTAL`, `NB-ARTICLES`, '
            '`PRIX-UNITAIRE`.\n'
            'Une déclaration typique : `01 TOTAL PIC 999.` ou `01 PRENOM PIC '
            'X(15).`.',
        analogy:
            'Une variable, c\u2019est une boîte étiquetée dans le garde-manger : '
            'elle porte un nom lisible (TOTAL), a une forme précise (PIC), et '
            'on peut y déposer et reprendre du contenu tout au long de la '
            'recette.',
        syntax:
            '01 NOM-DE-LA-VARIABLE PIC type.\n'
            '01 NOM-DE-LA-VARIABLE PIC type VALUE valeur-initiale.\n',
        example:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. VARIABLES.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 PRENOM PIC X(10) VALUE "HUGO".\n'
            '01 NB-ARTICLES PIC 99 VALUE 12.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    DISPLAY "Client : " PRENOM.\n'
            '    DISPLAY "Articles : " NB-ARTICLES.\n'
            '    STOP RUN.',
        lineByLine:
            '**01 PRENOM PIC X(10) VALUE "HUGO".** : la variable PRENOM, '
            'texte de 10 caractères, initialisée à HUGO.\n'
            '**01 NB-ARTICLES PIC 99 VALUE 12.** : la variable NB-ARTICLES, 2 '
            'chiffres, initialisée à 12.\n'
            '**DISPLAY "Client : " PRENOM.** : lit et affiche la valeur de '
            'PRENOM.\n'
            '**DISPLAY "Articles : " NB-ARTICLES.** : affiche la valeur de '
            'NB-ARTICLES.',
        expectedOutput:
            'Client : HUGO\n'
            'Articles : 12',
        commonErrors: <String>[
          'Déclarer la variable dans PROCEDURE DIVISION au lieu de DATA '
              'DIVISION.',
          'Un nom avec espace ou accent est refusé.',
          'Oublier le point final après la déclaration.',
        ],
        exercisePrompt:
            'Déclarez deux variables : TOTAL-HEURES (2 chiffres) et MATIERE '
            '(texte de 20 caractères), initialisez-les, puis affichez-les.',
        hint:
            'Le niveau est 01 ; TOTAL-HEURES utilise PIC 99 et MATIERE '
            'PIC X(20).',
        solution:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. HEURES.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 TOTAL-HEURES PIC 99 VALUE 35.\n'
            '01 MATIERE PIC X(20) VALUE "COBOL".\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    DISPLAY "Matière : " MATIERE.\n'
            '    DISPLAY "Heures : " TOTAL-HEURES.\n'
            '    STOP RUN.',
        summary:
            'Une variable se déclare dans WORKING-STORAGE avec un niveau '
            '(01), un nom clair (lettres, chiffres, tirets) et une picture '
            'PIC.',
      ),
      Lesson(
        id: 'level2.lesson3',
        title: 'PIC',
        objectives: <String>[
          'Comprendre le rôle de la clause PIC',
          'Reconnaître les symboles X, 9, V et S',
          'Lire une picture comme 999 ou X(10)',
        ],
        explanation:
            'La clause **PIC** (picture, « image ») décrit la forme exacte '
            'd\u2019une donnée : quels caractères elle peut contenir et combien. '
            'C\u2019est le type de la variable, à la façon COBOL.\n'
            'Les symboles essentiels : **X** pour un caractère alphanumérique '
            '(lettre, chiffre ou symbole), **9** pour un chiffre, **V** pour '
            'la virgule décimale virtuelle (on y reviendra en détail), **S** '
            'pour le signe du nombre.\n'
            'La taille se note en répétant le symbole ou entre parenthèses : '
            '`PIC X(10)` vaut dix caractères, comme XXXXXXXXXX. `PIC 99` vaut '
            'deux chiffres.',
        analogy:
            'PIC, c\u2019est le moule du flan : on décide à l\u2019avance de sa forme '
            'et de sa taille. La variable ne peut contenir que ce que le '
            'moule autorise : un PIC 99 ne peut pas accueillir un nombre à '
            'trois chiffres.',
        syntax:
            'PIC X     : un caractère quelconque\n'
            'PIC 9     : un chiffre\n'
            'PIC 99    : deux chiffres\n'
            'PIC X(15) : quinze caractères\n'
            'PIC S99   : nombre signé à deux chiffres\n',
        example:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. PICDEMO.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 LETTRE PIC X.\n'
            '01 MOIS PIC 99.\n'
            '01 MONTANT PIC S99.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    MOVE "A" TO LETTRE.\n'
            '    MOVE 12 TO MOIS.\n'
            '    MOVE -5 TO MONTANT.\n'
            '    DISPLAY "Lettre : " LETTRE.\n'
            '    DISPLAY "Mois : " MOIS.\n'
            '    DISPLAY "Montant : " MONTANT.\n'
            '    STOP RUN.',
        lineByLine:
            '**01 LETTRE PIC X.** : un seul caractère, quel qu\u2019il soit.\n'
            '**01 MOIS PIC 99.** : deux chiffres.\n'
            '**01 MONTANT PIC S99.** : nombre signé, deux chiffres.\n'
            '**MOVE "A" TO LETTRE.** : place la lettre A dans LETTRE.\n'
            '**MOVE 12 TO MOIS.** : place le nombre 12 dans MOIS.\n'
            '**MOVE -5 TO MONTANT.** : place -5 dans MONTANT ; GnuCOBOL '
            'l\u2019affiche sur toute sa largeur : -05.',
        expectedOutput:
            'Lettre : A\n'
            'Mois : 12\n'
            'Montant : -05',
        commonErrors: <String>[
          'Choisir le mauvais symbole : PIC 99 pour un texte, PIC X pour un '
              'nombre à calculer.',
          'Oublier les parenthèses : `PIC X10` est illisible, il faut '
              '`PIC X(10)`.',
          'Dépasser la taille prévue : un PIC 99 ne contient pas 123.',
        ],
        exercisePrompt:
            'Déclarez deux variables : une DESIGNATION de 15 caractères et un '
            'PRIX-UNITAIRE avec deux décimales. Donnez-leur une valeur et '
            'affichez-les.',
        hint:
            'Utilisez PIC X(15) pour le texte et PIC 99V99 pour le prix avec '
            'deux décimales.',
        solution:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. CATALOGUE.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 DESIGNATION PIC X(15) VALUE "LIVRE COBOL".\n'
            '01 PRIX-UNITAIRE PIC 99V99 VALUE 12.50.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    DISPLAY "Désignation : " DESIGNATION.\n'
            '    DISPLAY "Prix : " PRIX-UNITAIRE " euros".\n'
            '    STOP RUN.',
        summary:
            'PIC décrit la forme de la donnée : X pour les caractères, 9 pour '
            'les chiffres, V pour la décimale, S pour le signe. La taille se '
            'note 99 ou X(10).',
      ),
      Lesson(
        id: 'level2.lesson4',
        title: 'VALUE',
        objectives: <String>[
          'Donner une valeur initiale avec VALUE',
          'Respecter la taille du PIC',
          'Différencier VALUE (initialisation) et MOVE (modification)',
        ],
        explanation:
            'La clause **VALUE** donne une valeur initiale à la variable, au '
            'moment où le programme démarre : c\u2019est le contenu de la variable '
            'avant la première instruction.\n'
            'La valeur doit respecter la picture : `PIC 99` avec VALUE 123 '
            'est une erreur (trois chiffres pour deux positions). Une valeur '
            'texte trop courte est complétée par des espaces ; une valeur '
            'numérique trop courte est complétée par des zéros.\n'
            'VALUE ne s\u2019utilise que dans la déclaration. Pour changer la '
            'valeur pendant l\u2019exécution, on utilise MOVE (prochaine leçon).',
        analogy:
            'VALUE, c\u2019est la préparation du plateau avant le service : on '
            'dépose déjà l\u2019ingrédient dans chaque boîte étiquetée. Quand le '
            'service commence (PROCEDURE DIVISION), tout est en place et prêt '
            'à être utilisé.',
        syntax:
            '01 NOM PIC X(10) VALUE "texte".\n'
            '01 NB PIC 99 VALUE 5.\n'
            '01 PRIX PIC 99V99 VALUE 12.50.\n',
        example:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. VALEUR.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 CLIENT PIC X(10) VALUE "DUPONT".\n'
            '01 ANNEE PIC 9999 VALUE 2026.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    DISPLAY "Client : " CLIENT.\n'
            '    DISPLAY "Année : " ANNEE.\n'
            '    STOP RUN.',
        lineByLine:
            '**01 CLIENT PIC X(10) VALUE "DUPONT".** : au démarrage, CLIENT '
            'contient DUPONT, complété de quatre espaces pour atteindre 10 '
            'caractères.\n'
            '**01 ANNEE PIC 9999 VALUE 2026.** : ANNEE démarre à 2026.\n'
            '**DISPLAY "Client : " CLIENT.** : affiche la valeur initiale de '
            'CLIENT.\n'
            '**DISPLAY "Année : " ANNEE.** : affiche la valeur initiale de '
            'ANNEE.',
        expectedOutput:
            'Client : DUPONT\n'
            'Année : 2026',
        commonErrors: <String>[
          'Une valeur trop longue pour le PIC : VALUE "BONJOUR" dans un '
              'PIC X(5) est refusée.',
          'Oublier les guillemets autour d\u2019une valeur texte.',
          'Utiliser VALUE en cours de programme pour changer une valeur : '
              'c\u2019est le rôle de MOVE.',
        ],
        exercisePrompt:
            'Déclarez une variable MOIS (2 chiffres) initialisée à 12 et une '
            'variable SAISON (10 caractères) initialisée à « HIVER », puis '
            'affichez-les.',
        hint:
            'VALUE se place dans la déclaration, après le PIC, avant le point '
            'final.',
        solution:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. CALENDRIER.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 MOIS PIC 99 VALUE 12.\n'
            '01 SAISON PIC X(10) VALUE "HIVER".\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    DISPLAY "Mois : " MOIS.\n'
            '    DISPLAY "Saison : " SAISON.\n'
            '    STOP RUN.',
        summary:
            'VALUE fixe la valeur initiale d\u2019une variable dans sa '
            'déclaration. Elle doit tenir dans le PIC ; en cours '
            'd\u2019exécution, on change la valeur avec MOVE.',
      ),
      Lesson(
        id: 'level2.lesson5',
        title: 'Les nombres et les chaînes',
        objectives: <String>[
          'Distinguer champ numérique et champ alphanumérique',
          'Choisir le bon PIC selon l\u2019usage',
          'Savoir qu\u2019un numéro n\u2019est pas un nombre',
        ],
        explanation:
            'En COBOL, un champ est **numérique** (des chiffres, utilisables '
            'en calcul) ou **alphanumérique** (du texte, qui peut contenir '
            'des chiffres mais ne se calcule pas).\n'
            'Un champ numérique se déclare avec PIC 9 : `01 PRIX PIC 99.` Un '
            'champ alphanumérique se déclare avec PIC X : `01 NOM PIC X(20).`\n'
            'Point crucial : la chaîne « 42 » n\u2019est pas le nombre 42. On ne '
            'peut pas calculer avec une chaîne. Inversement, un numéro de '
            'téléphone, de compte ou de SIRET est une **chaîne** : il se lit, '
            'il ne se calcule pas — et il peut contenir des tirets ou des '
            'lettres.',
        analogy:
            'La différence entre « 42 » et 42, c\u2019est celle qui existe entre '
            'le mot « quarante-deux » écrit sur un papier et quarante-deux '
            'pièces dans une caisse. Le papier se lit, la caisse se compte.',
        syntax:
            '01 NOM PIC X(20).      *> alphanumérique\n'
            '01 CODE PIC X(2).      *> alphanumérique aussi\n'
            '01 PRIX PIC 99.        *> numérique\n',
        example:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. TYPES.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 ARTICLE PIC X(10) VALUE "CLAVIER".\n'
            '01 QUANTITE PIC 99 VALUE 12.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    DISPLAY "Article : " ARTICLE.\n'
            '    DISPLAY "Quantité : " QUANTITE.\n'
            '    STOP RUN.',
        lineByLine:
            '**01 ARTICLE PIC X(10) VALUE "CLAVIER".** : chaîne de '
            'caractères, inutilisable en calcul.\n'
            '**01 QUANTITE PIC 99 VALUE 12.** : nombre, utilisable en '
            'calcul.\n'
            '**DISPLAY "Article : " ARTICLE.** : affiche le texte.\n'
            '**DISPLAY "Quantité : " QUANTITE.** : affiche le nombre.',
        expectedOutput:
            'Article : CLAVIER\n'
            'Quantité : 12',
        commonErrors: <String>[
          'Utiliser PIC X pour un nombre à calculer : le calcul échouera.',
          'Utiliser PIC 9 pour une chaîne qui contient des tirets ou des '
              'lettres.',
          'Oublier qu\u2019un numéro (téléphone, SIRET) est une chaîne, pas un '
              'nombre.',
        ],
        exercisePrompt:
            'Un magasin veut stocker un NUMERO-CLIENT (qui peut contenir '
            'lettres et chiffres) et un CHIFFRE-AFFAIRES (entier à 4 '
            'chiffres). Déclarez-les avec le PIC adapté, initialisez-les et '
            'affichez-les.',
        hint: 'PIC X(10) pour le numéro, PIC 9999 pour le chiffre d\u2019affaires.',
        solution:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. CLIENT.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 NUMERO-CLIENT PIC X(10) VALUE "C-4582".\n'
            '01 CHIFFRE-AFFAIRES PIC 9999 VALUE 4582.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    DISPLAY "Client : " NUMERO-CLIENT.\n'
            '    DISPLAY "CA : " CHIFFRE-AFFAIRES.\n'
            '    STOP RUN.',
        summary:
            'PIC X pour le texte, PIC 9 pour les nombres calculables. Un '
            'numéro est souvent une chaîne : il se lit, il ne se calcule pas.',
      ),
      Lesson(
        id: 'level2.lesson6',
        title: 'MOVE',
        objectives: <String>[
          'Copier une valeur avec MOVE',
          'Connaître l\u2019ordre : source TO destination',
          'Comprendre que la source reste inchangée',
        ],
        explanation:
            '**MOVE** copie une valeur dans une variable : `MOVE valeur TO '
            'variable`. La valeur peut être un littéral (`MOVE 10 TO NB`) ou '
            'une autre variable (`MOVE NB TO TOTAL`).\n'
            'La valeur va de la **source** vers la **destination**. Après '
            'l\u2019instruction, la source est inchangée : c\u2019est une copie, pas '
            'un déplacement.\n'
            'Les remplissages suivent des règles simples : un nombre dans un '
            'champ numérique plus grand est complété de zéros à gauche ; un '
            'texte dans un champ alphanumérique plus grand est complété '
            'd\u2019espaces à droite.',
        analogy:
            'MOVE, c\u2019est copier-coller : la valeur est dupliquée d\u2019une boîte '
            'à l\u2019autre. La boîte d\u2019origine garde son contenu intact, comme '
            'la source après un copier-coller.',
        syntax:
            'MOVE littéral TO variable.\n'
            'MOVE variable-source TO variable-destination.\n',
        example:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. MOVE1.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 A PIC 99 VALUE 17.\n'
            '01 B PIC 99.\n'
            '01 ETAT PIC X(10).\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    MOVE A TO B.\n'
            '    MOVE "OK" TO ETAT.\n'
            '    DISPLAY "A = " A.\n'
            '    DISPLAY "B = " B.\n'
            '    DISPLAY ETAT.\n'
            '    STOP RUN.',
        lineByLine:
            '**01 B PIC 99.** : B démarre sans valeur initiale.\n'
            '**MOVE A TO B.** : copie la valeur de A (17) dans B.\n'
            '**MOVE "OK" TO ETAT.** : copie le texte OK dans ETAT, complété '
            'd\u2019espaces.\n'
            '**DISPLAY "A = " A.** : vérifie que A vaut toujours 17.\n'
            '**DISPLAY "B = " B.** : vérifie que B vaut maintenant 17.\n'
            '**DISPLAY ETAT.** : affiche le contenu de ETAT.',
        expectedOutput:
            'A = 17\n'
            'B = 17\n'
            'OK',
        commonErrors: <String>[
          'Inverser le sens : MOVE B TO A placerait la valeur de B dans A.',
          'Croire que la source est vidée : MOVE copie, elle ne déplace pas.',
          'Copier un texte trop long pour la destination : il serait tronqué.',
        ],
        exercisePrompt:
            'Deux variables : ORIGINE (4 chiffres, valeur 2026) et COPIE (4 '
            'chiffres). Copiez ORIGINE dans COPIE avec MOVE, puis affichez '
            'les deux.',
        hint: 'MOVE source TO destination : l\u2019ordre compte.',
        solution:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. COPIE.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 ORIGINE PIC 9999 VALUE 2026.\n'
            '01 COPIE PIC 9999.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    MOVE ORIGINE TO COPIE.\n'
            '    DISPLAY "Source : " ORIGINE.\n'
            '    DISPLAY "Copie : " COPIE.\n'
            '    STOP RUN.',
        summary:
            'MOVE copie une valeur de la source vers la destination. La '
            'source reste intacte ; les remplissages (zéros, espaces) suivent '
            'la taille du PIC.',
      ),
    ],
  ),
  Level(
    id: 'level3',
    number: 3,
    title: 'Interaction',
    subtitle: 'Saisir et afficher des données',
    description:
        'Rendez vos programmes interactifs : saisissez des données avec '
        'ACCEPT et maîtrisez l\u2019affichage pour produire des sorties claires '
        'et alignées.',
    lessons: <Lesson>[
      Lesson(
        id: 'level3.lesson1',
        title: 'ACCEPT',
        objectives: <String>[
          'Lire une saisie utilisateur avec ACCEPT',
          'Comprendre la forme ACCEPT variable',
          'Placer l\u2019invite avant la lecture',
        ],
        explanation:
            '**ACCEPT** lit une valeur tapée par l\u2019utilisateur et la range '
            'dans une variable : `ACCEPT NOM`. Le programme s\u2019arrête et '
            'attend que l\u2019utilisateur tape quelque chose, puis appuie sur '
            'Entrée.\n'
            'La variable de réception doit avoir une taille suffisante. Si '
            'la saisie est plus longue que le champ, le surplus est ignoré ; '
            'si elle est plus courte, elle est complétée par des espaces '
            '(texte) ou des zéros à gauche (nombre).\n'
            'ACCEPT est l\u2019inverse de DISPLAY : DISPLAY envoie vers '
            'l\u2019écran, ACCEPT reçoit depuis le clavier.',
        analogy:
            'DISPLAY est le porte-voix, ACCEPT est l\u2019oreille. Le programme '
            'parle, puis il écoute : la réponse est rangée dans la boîte (la '
            'variable) prévue à cet effet.',
        syntax: 'ACCEPT variable-de-reception.\n',
        example:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. SAISIE.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 NOM PIC X(20).\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    DISPLAY "Quel est votre nom ?".\n'
            '    ACCEPT NOM.\n'
            '    DISPLAY "Bonjour " NOM.\n'
            '    STOP RUN.',
        lineByLine:
            '**01 NOM PIC X(20).** : la variable qui recevra la saisie, 20 '
            'caractères.\n'
            '**DISPLAY "Quel est votre nom ?".** : l\u2019invite, affichée avant '
            'la lecture.\n'
            '**ACCEPT NOM.** : attend la saisie et la range dans NOM.\n'
            '**DISPLAY "Bonjour " NOM.** : affiche un message personnalisé.',
        expectedOutput:
            'Quel est votre nom ?\n'
            '(l\u2019utilisateur tape « MARIA » puis appuie sur Entrée)\n'
            'Bonjour MARIA',
        commonErrors: <String>[
          'Oublier l\u2019invite : le programme attend une saisie sans rien '
              'demander.',
          'Une variable trop petite : la saisie est tronquée.',
          'Croire que le programme est bloqué : ACCEPT attend simplement la '
              'saisie.',
        ],
        exercisePrompt:
            'Écrivez un programme qui demande le prénom de l\u2019utilisateur, '
            'puis affiche « Ravi de vous rencontrer, [prénom] ».',
        hint:
            'Une invite avec DISPLAY, une lecture avec ACCEPT, puis un '
            'DISPLAY qui affiche la variable.',
        solution:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. RENCONTRE.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 PRENOM PIC X(20).\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    DISPLAY "Votre prénom ?".\n'
            '    ACCEPT PRENOM.\n'
            '    DISPLAY "Ravi de vous rencontrer, " PRENOM.\n'
            '    STOP RUN.',
        summary:
            'ACCEPT lit la saisie clavier et la range dans une variable. Un '
            'bon programme affiche d\u2019abord une invite, puis écoute avec '
            'ACCEPT.',
      ),
      Lesson(
        id: 'level3.lesson2',
        title: 'Saisie utilisateur',
        objectives: <String>[
          'Gérer une saisie numérique',
          'Connaître les pièges d\u2019une saisie incorrecte',
          'Adapter le PIC à la saisie attendue',
        ],
        explanation:
            'La saisie numérique pose un piège : si l\u2019utilisateur tape des '
            'lettres alors qu\u2019on attend un nombre (PIC 9), le résultat peut '
            'être une valeur absurde ou une erreur à l\u2019exécution. La '
            'validation des saisies est un sujet avancé ; pour l\u2019instant, on '
            'se contente de bien préparer le champ.\n'
            'Bonnes pratiques : afficher une invite claire, prévoir un champ '
            'assez large, et taper la valeur en sachant ce que le champ '
            'attend (deux chiffres pour PIC 99). Une saisie numérique trop '
            'courte est complétée de zéros à gauche : taper 5 dans un PIC 99 '
            'donne 05.',
        analogy:
            'ACCEPT, c\u2019est un formulaire papier : si la case « âge » attend '
            '2 chiffres, une réponse à 3 chiffres déborde et une réponse en '
            'lettres n\u2019a pas de sens. Un bon formulaire explique ce qu\u2019il '
            'attend.',
        syntax:
            'DISPLAY "Votre âge ?".\n'
            'ACCEPT AGE.\n',
        example:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. AGE1.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 AGE PIC 99.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    DISPLAY "Quel âge avez-vous ?".\n'
            '    ACCEPT AGE.\n'
            '    DISPLAY "Vous avez " AGE " ans.".\n'
            '    STOP RUN.',
        lineByLine:
            '**01 AGE PIC 99.** : le champ peut contenir deux chiffres.\n'
            '**DISPLAY "Quel âge avez-vous ?".** : invite claire avant la '
            'lecture.\n'
            '**ACCEPT AGE.** : lit le nombre saisi.\n'
            '**DISPLAY "Vous avez " AGE " ans.".** : intègre la valeur dans '
            'une phrase.',
        expectedOutput:
            'Quel âge avez-vous ?\n'
            '(l\u2019utilisateur tape « 30 »)\n'
            'Vous avez 30 ans.',
        commonErrors: <String>[
          'Lire dans un champ trop petit : 125 dans un PIC 99 donne une '
              'valeur erronée.',
          'Ne pas afficher d\u2019invite avant le ACCEPT.',
          'Saisir un code comme « A12 » dans un champ numérique : il faut '
              'PIC X pour le texte.',
        ],
        exercisePrompt:
            'Écrivez un programme qui demande un prix (2 chiffres), puis '
            'affiche « Le prix est de X euros. ».',
        hint:
            'Un PIC 99 pour le prix, une invite, un ACCEPT, puis un DISPLAY '
            'qui enchaîne texte et variable.',
        solution:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. PRIX.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 PRIX PIC 99.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    DISPLAY "Quel est le prix ?".\n'
            '    ACCEPT PRIX.\n'
            '    DISPLAY "Le prix est de " PRIX " euros.".\n'
            '    STOP RUN.',
        summary:
            'Une saisie se prépare : invite claire, PIC adapté (99 pour un '
            'nombre court, X pour du texte). La validation approfondie '
            'viendra plus tard.',
      ),
      Lesson(
        id: 'level3.lesson3',
        title: 'Affichage avancé',
        objectives: <String>[
          'Empêcher le saut de ligne avec WITH NO ADVANCING',
          'Enchaîner plusieurs DISPLAY sur une même ligne',
          'Composer des messages propres',
        ],
        explanation:
            'Par défaut, chaque DISPLAY passe à la ligne après '
            'l\u2019affichage. Pour enchaîner des éléments sur la même ligne, on '
            'ajoute **WITH NO ADVANCING** : le curseur reste là où il est et '
            'la suite s\u2019affiche juste après.\n'
            'C\u2019est pratique pour les compteurs, les pourcentages, les '
            'points de suspension ou les invites suivies d\u2019une saisie.\n'
            'Attention au détail : GnuCOBOL n\u2019ajoute aucun espace '
            'automatiquement entre les affichages. Chaque espace doit être '
            'écrit dans les littéraux : `DISPLAY "1, " ...` pour garder '
            '« 1, 2, 3 ».',
        analogy:
            'WITH NO ADVANCING, c\u2019est écrire sans lever le stylo : les mots '
            's\u2019enchaînent sur la même ligne. Sans lui, chaque DISPLAY est un '
            'point de fin de phrase qui oblige à passer à la ligne.',
        syntax:
            'DISPLAY "texte" WITH NO ADVANCING.\n'
            'DISPLAY "texte".  *> saut de ligne à la fin\n',
        example:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. AVANCE.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    DISPLAY "Calcul en cours" WITH NO ADVANCING.\n'
            '    DISPLAY "..." WITH NO ADVANCING.\n'
            '    DISPLAY " terminé.".\n'
            '    STOP RUN.',
        lineByLine:
            '**DISPLAY "Calcul en cours" WITH NO ADVANCING.** : affiche sans '
            'saut de ligne.\n'
            '**DISPLAY "..." WITH NO ADVANCING.** : la suite s\u2019ajoute sur la '
            'même ligne.\n'
            '**DISPLAY " terminé.".** : dernier morceau, suivi du saut de '
            'ligne final.\n'
            '**STOP RUN.** : termine le programme.',
        expectedOutput:
            'Calcul en cours... terminé.\n'
            '(tout sur une seule ligne)',
        commonErrors: <String>[
          'Oublier WITH NO ADVANCING et obtenir trois lignes au lieu d\u2019une.',
          'Oublier les espaces dans les littéraux : « terminé. » se colle au '
              'texte précédent.',
          'Utiliser WITH NO ADVANCING sur le dernier DISPLAY : la ligne '
              'finale peut rester sans retour.',
        ],
        exercisePrompt:
            'Écrivez un programme qui affiche « Comptage : 1, 2, 3 » '
            'entièrement sur une seule ligne, en enchaînant plusieurs '
            'DISPLAY WITH NO ADVANCING.',
        hint: 'Chaque DISPLAY porte WITH NO ADVANCING, sauf le dernier.',
        solution:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. COMPTE.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    DISPLAY "Comptage : " WITH NO ADVANCING.\n'
            '    DISPLAY "1, " WITH NO ADVANCING.\n'
            '    DISPLAY "2, " WITH NO ADVANCING.\n'
            '    DISPLAY "3".\n'
            '    STOP RUN.',
        summary:
            'WITH NO ADVANCING empêche le saut de ligne après un DISPLAY. '
            'Les littéraux définissent exactement le texte (espaces compris).',
      ),
      Lesson(
        id: 'level3.lesson4',
        title: 'Formatage des sorties',
        objectives: <String>[
          'Aligner des colonnes grâce à la taille fixe des champs',
          'Construire un tableau simple à l\u2019écran',
          'Lire un affichage numérique avec ses zéros de tête',
        ],
        explanation:
            'En COBOL, les champs ont une **taille fixe** : un PIC X(10) '
            'occupe toujours dix caractères, un PIC 99 toujours deux '
            'chiffres. Cette rigidité est un avantage pour l\u2019affichage : '
            'elle aligne les colonnes presque toute seule.\n'
            'Le tableau se construit en affichant, pour chaque ligne, le '
            'champ texte puis le champ numérique. Les champs numériques sont '
            'affichés sur toute leur largeur : 5 en PIC 99 s\u2019affiche 05. '
            'C\u2019est le prix à payer pour des colonnes droites.\n'
            'On peut également composer un en-tête en comptant les positions '
            'dans un littéral : « ARTICLE » suivi de quatre espaces place '
            'PRIX à la même colonne que les nombres.',
        analogy:
            'Un terminal est une feuille quadrillée : chaque case reçoit un '
            'caractère. Les PIC fixes sont des colonnes déjà tracées : on '
            'dépose le contenu dans sa case et tout s\u2019aligne, comme dans un '
            'tableau à imprimer.',
        syntax:
            '01 ARTICLE PIC X(10).\n'
            '01 PRIX PIC 99.\n'
            '...\n'
            'DISPLAY "ARTICLE    PRIX".\n'
            'DISPLAY ARTICLE PRIX.\n',
        example:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. TABLEAU.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 ARTICLE-1 PIC X(10) VALUE "CAHIER".\n'
            '01 PRIX-1 PIC 99 VALUE 5.\n'
            '01 ARTICLE-2 PIC X(10) VALUE "STYLO".\n'
            '01 PRIX-2 PIC 99 VALUE 12.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    DISPLAY "ARTICLE    PRIX".\n'
            '    DISPLAY ARTICLE-1 PRIX-1.\n'
            '    DISPLAY ARTICLE-2 PRIX-2.\n'
            '    STOP RUN.',
        lineByLine:
            '**DISPLAY "ARTICLE    PRIX".** : l\u2019en-tête ; les quatre '
            'espaces placent PRIX sous les nombres.\n'
            '**DISPLAY ARTICLE-1 PRIX-1.** : CAHIER complété d\u2019espaces, '
            'puis le prix 05 sur deux positions.\n'
            '**DISPLAY ARTICLE-2 PRIX-2.** : STYLO complété, puis 12 : les '
            'colonnes restent droites.\n'
            '**STOP RUN.** : termine le programme.',
        expectedOutput:
            'ARTICLE    PRIX\n'
            'CAHIER    05\n'
            'STYLO     12',
        commonErrors: <String>[
          'Oublier que les champs numériques s\u2019affichent avec leurs zéros '
              'de tête : 5 devient 05.',
          'Croire que DISPLAY ajoute des espaces : sans espaces dans les '
              'littéraux, tout se colle.',
          'Choisir des tailles de PIC différentes pour une même colonne : '
              'l\u2019alignement se casse.',
        ],
        exercisePrompt:
            'Ajoutez une troisième ligne au tableau, par exemple une '
            '« GOMME » à 2 euros, et vérifiez que les colonnes restent '
            'alignées.',
        hint:
            'Déclarez ARTICLE-3 PIC X(10) VALUE "GOMME" et PRIX-3 PIC 99 '
            'VALUE 2, puis affichez-les à la suite des autres lignes.',
        solution:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. TABLEAU.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 ARTICLE-1 PIC X(10) VALUE "CAHIER".\n'
            '01 PRIX-1 PIC 99 VALUE 5.\n'
            '01 ARTICLE-2 PIC X(10) VALUE "STYLO".\n'
            '01 PRIX-2 PIC 99 VALUE 12.\n'
            '01 ARTICLE-3 PIC X(10) VALUE "GOMME".\n'
            '01 PRIX-3 PIC 99 VALUE 2.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    DISPLAY "ARTICLE    PRIX".\n'
            '    DISPLAY ARTICLE-1 PRIX-1.\n'
            '    DISPLAY ARTICLE-2 PRIX-2.\n'
            '    DISPLAY ARTICLE-3 PRIX-3.\n'
            '    STOP RUN.',
        summary:
            'La taille fixe des PIC aligne les colonnes. Les nombres '
            's\u2019affichent sur toute leur largeur (05, 12) ; composez les '
            'en-têtes en comptant les positions.',
      ),
    ],
  ),
  Level(
    id: 'level4',
    number: 4,
    title: 'Calculs',
    subtitle: 'Arithmétique en COBOL',
    description:
        'Faites calculer vos programmes : COMPUTE, ADD, SUBTRACT, '
        'MULTIPLY, DIVIDE, arrondis et nombres décimaux.',
    lessons: <Lesson>[
      Lesson(
        id: 'level4.lesson1',
        title: 'COMPUTE',
        objectives: <String>[
          'Effectuer un calcul avec COMPUTE',
          'Utiliser les opérateurs +, -, *, /',
          'Respecter l\u2019ordre des opérations',
        ],
        explanation:
            '**COMPUTE** effectue un calcul et range le résultat dans une '
            'variable : `COMPUTE TOTAL = A + B`. L\u2019expression utilise les '
            'opérateurs classiques : `+` (addition), `-` (soustraction), `*` '
            '(multiplication), `/` (division).\n'
            'Le résultat est rangé dans la variable de gauche, selon son '
            'PIC. Les règles de mathématiques s\u2019appliquent : les '
            'parenthèses d\u2019abord, puis les multiplications et divisions, '
            'puis les additions et soustractions.\n'
            '`COMPUTE A = A + 1` est parfaitement valide : la variable est '
            'lue, modifiée, puis réécrite.',
        analogy:
            'COMPUTE est la calculette intégrée du programme : vous lui '
            'donnez l\u2019expression et elle écrit le résultat dans la case que '
            'vous indiquez, à gauche du signe `=`.',
        syntax:
            '```\n'
            'COMPUTE variable = expression.\n'
            '```\n'
            'Exemples :\n'
            '```\n'
            '    COMPUTE TOTAL = PRIX + TAXE.\n'
            '    COMPUTE MOYENNE = (A + B) / 2.\n'
            '```',
        example:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. CALCUL.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 A PIC 99 VALUE 10.\n'
            '01 B PIC 99 VALUE 3.\n'
            '01 SOMME PIC 99.\n'
            '01 MOYENNE PIC 9V9.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    COMPUTE SOMME = A + B.\n'
            '    COMPUTE MOYENNE = (A + B) / 2.\n'
            '    DISPLAY "Somme : " SOMME.\n'
            '    DISPLAY "Moyenne : " MOYENNE.\n'
            '    STOP RUN.',
        lineByLine:
            '**01 SOMME PIC 99.** : la variable qui recevra la somme.\n'
            '**01 MOYENNE PIC 9V9.** : la variable qui recevra la moyenne, '
            'avec une décimale (V).\n'
            '**COMPUTE SOMME = A + B.** : 10 + 3 = 13, rangé dans SOMME.\n'
            '**COMPUTE MOYENNE = (A + B) / 2.** : (10 + 3) / 2 = 6,5, rangé '
            'dans MOYENNE.\n'
            '**DISPLAY "Somme : " SOMME.** : affiche la somme.\n'
            '**DISPLAY "Moyenne : " MOYENNE.** : affiche la moyenne.',
        expectedOutput:
            'Somme : 13\n'
            'Moyenne : 6.5',
        commonErrors: <String>[
          'Oublier les parenthèses : A + B / 2 calcule A + (B / 2), pas '
              '(A + B) / 2.',
          'Mettre la variable de résultat à droite du signe `=` : le '
              'résultat va toujours à gauche.',
          'Oublier le point final après COMPUTE.',
        ],
        exercisePrompt:
            'Écrivez un programme qui calcule et affiche l\u2019aire d\u2019un '
            'rectangle de 12 sur 5, à l\u2019aide de COMPUTE.',
        hint: 'Aire = longueur × largeur : COMPUTE AIRE = LONGUEUR * LARGEUR.',
        solution:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. AIRE.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 LONGUEUR PIC 99 VALUE 12.\n'
            '01 LARGEUR PIC 99 VALUE 5.\n'
            '01 AIRE PIC 99.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    COMPUTE AIRE = LONGUEUR * LARGEUR.\n'
            '    DISPLAY "Aire : " AIRE.\n'
            '    STOP RUN.',
        summary:
            'COMPUTE range le résultat d\u2019une expression dans une variable. '
            'Opérateurs +, -, *, /, avec la priorité mathématique et les '
            'parenthèses.',
      ),
      Lesson(
        id: 'level4.lesson2',
        title: 'ADD',
        objectives: <String>[
          'Additionner avec ADD',
          'Utiliser ADD ... TO pour modifier une variable',
          'Utiliser GIVING pour préserver les sources',
        ],
        explanation:
            '**ADD** additionne des valeurs. Deux formes principales :\n'
            '`ADD 5 TO TOTAL` ajoute 5 au contenu de TOTAL : TOTAL est '
            'modifié.\n'
            '`ADD A B GIVING RESULTAT` additionne A et B et range le '
            'résultat dans RESULTAT, sans toucher à A ni à B.\n'
            'La forme GIVING est souvent préférée : elle ne détruit pas les '
            'valeurs de départ. On peut aussi cumuler plusieurs valeurs : '
            '`ADD A B C GIVING TOTAL` additionne A, B et C.',
        analogy:
            'ADD TO, c\u2019est poser une pièce sur un tas existant : le tas '
            'grossit. ADD GIVING, c\u2019est calculer sur un brouillon : les '
            'valeurs de départ restent intactes.',
        syntax:
            'ADD valeur TO variable.\n'
            'ADD valeur-1 valeur-2 GIVING variable.\n',
        example:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. ADD1.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 PANIER PIC 99 VALUE 0.\n'
            '01 ARTICLE-1 PIC 99 VALUE 15.\n'
            '01 ARTICLE-2 PIC 99 VALUE 10.\n'
            '01 TOTAL PIC 99.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    ADD ARTICLE-1 TO PANIER.\n'
            '    ADD ARTICLE-2 TO PANIER.\n'
            '    ADD ARTICLE-1 ARTICLE-2 GIVING TOTAL.\n'
            '    DISPLAY "Panier : " PANIER.\n'
            '    DISPLAY "Total : " TOTAL.\n'
            '    STOP RUN.',
        lineByLine:
            '**01 PANIER PIC 99 VALUE 0.** : le compteur démarre à zéro.\n'
            '**ADD ARTICLE-1 TO PANIER.** : PANIER passe de 0 à 15.\n'
            '**ADD ARTICLE-2 TO PANIER.** : PANIER passe de 15 à 25.\n'
            '**ADD ARTICLE-1 ARTICLE-2 GIVING TOTAL.** : TOTAL = 25 ; '
            'ARTICLE-1 et ARTICLE-2 restent inchangés.\n'
            '**DISPLAY "Panier : " PANIER.** : affiche le cumul.\n'
            '**DISPLAY "Total : " TOTAL.** : affiche le total calculé.',
        expectedOutput:
            'Panier : 25\n'
            'Total : 25',
        commonErrors: <String>[
          'Confondre ADD TO (la cible est modifiée) et ADD GIVING (la cible '
              'est neuve).',
          'Oublier le point final après l\u2019instruction.',
          'Faire plusieurs ADD GIVING vers la même variable en espérant un '
              'cumul : chaque GIVING écrase le résultat précédent.',
        ],
        exercisePrompt:
            'Un compteur démarre à 0. Ajoutez 7, puis 3, avec ADD TO, et '
            'affichez le résultat. Vérifiez qu\u2019il vaut 10.',
        hint: 'ADD 7 TO COMPTEUR, puis ADD 3 TO COMPTEUR, puis DISPLAY.',
        solution:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. COMPTEUR.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 COMPTEUR PIC 99 VALUE 0.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    ADD 7 TO COMPTEUR.\n'
            '    ADD 3 TO COMPTEUR.\n'
            '    DISPLAY "Compteur : " COMPTEUR.\n'
            '    STOP RUN.',
        summary:
            'ADD TO ajoute et modifie la cible ; ADD GIVING crée un résultat '
            'sans toucher aux sources. Pour cumuler, on empile les ADD TO.',
      ),
      Lesson(
        id: 'level4.lesson3',
        title: 'SUBTRACT',
        objectives: <String>[
          'Soustraire avec SUBTRACT',
          'Utiliser SUBTRACT ... FROM',
          'Préserver les sources avec GIVING',
        ],
        explanation:
            '**SUBTRACT** soustrait des valeurs. La forme de base : '
            '`SUBTRACT valeur FROM variable` retire la valeur du contenu de '
            'la variable. On lit FROM « à partir de » : `SUBTRACT 5 FROM '
            'STOCK` enlève 5 du stock.\n'
            'Comme ADD, la forme **GIVING** ne modifie pas les sources : '
            '`SUBTRACT A FROM B GIVING RESULTAT` calcule B - A et range le '
            'résultat dans RESULTAT.\n'
            'Le sens est capital : `SUBTRACT A FROM B` et `SUBTRACT B FROM '
            'A` donnent des résultats différents.',
        analogy:
            'SUBTRACT FROM, c\u2019est retirer des articles du stock : la '
            'quantité en rayon diminue. SUBTRACT GIVING, c\u2019est faire le '
            'calcul sur un papier sans vider les boîtes.',
        syntax:
            'SUBTRACT valeur FROM variable.\n'
            'SUBTRACT valeur-1 FROM valeur-2 GIVING variable.\n',
        example:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. SOUSTRAIT.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 STOCK PIC 99 VALUE 50.\n'
            '01 VENDUS PIC 99 VALUE 12.\n'
            '01 RESTE PIC 99.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    SUBTRACT VENDUS FROM STOCK GIVING RESTE.\n'
            '    DISPLAY "Reste : " RESTE.\n'
            '    DISPLAY "Stock intact : " STOCK.\n'
            '    STOP RUN.',
        lineByLine:
            '**SUBTRACT VENDUS FROM STOCK GIVING RESTE.** : calcule '
            '50 - 12 = 38 dans RESTE, sans modifier STOCK.\n'
            '**DISPLAY "Reste : " RESTE.** : affiche le résultat du calcul.\n'
            '**DISPLAY "Stock intact : " STOCK.** : STOCK vaut toujours 50 : '
            'GIVING n\u2019y a pas touché.',
        expectedOutput:
            'Reste : 38\n'
            'Stock intact : 50',
        commonErrors: <String>[
          'Inverser le sens : SUBTRACT STOCK FROM VENDUS calcule 12 - 50, '
              'pas l\u2019inverse.',
          'Utiliser SUBTRACT sans FROM : la syntaxe exige FROM.',
          'Modifier la source alors qu\u2019on voulait la préserver : utilisez '
              'GIVING.',
        ],
        exercisePrompt:
            'Un compte a 130 euros. Retirez 30 euros avec SUBTRACT ... '
            'FROM, puis affichez le solde.',
        hint:
            'SUBTRACT 30 FROM SOLDE, puis DISPLAY « Solde : » et la '
            'variable.',
        solution:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. COMPTE.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 SOLDE PIC 999 VALUE 130.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    SUBTRACT 30 FROM SOLDE.\n'
            '    DISPLAY "Solde : " SOLDE.\n'
            '    STOP RUN.',
        summary:
            'SUBTRACT ... FROM retire une valeur et modifie la cible ; '
            'SUBTRACT ... GIVING calcule une différence sans toucher aux '
            'sources. Le sens FROM compte.',
      ),
      Lesson(
        id: 'level4.lesson4',
        title: 'MULTIPLY',
        objectives: <String>[
          'Multiplier avec MULTIPLY',
          'Utiliser MULTIPLY ... BY ... GIVING',
          'Prévoir la taille du résultat',
        ],
        explanation:
            '**MULTIPLY** multiplie deux valeurs. Forme simple : `MULTIPLY 3 '
            'BY NB` multiplie NB par 3 et range le résultat dans NB. Forme '
            'GIVING : `MULTIPLY A BY B GIVING RESULTAT` calcule A × B sans '
            'modifier A ni B.\n'
            'Piège classique : la taille du résultat. Un produit grandit '
            'vite : 20 × 20 = 400 ne tient pas dans un PIC 99. Choisissez la '
            'destination en fonction du plus grand résultat possible, sinon '
            'le compilateur signalera une erreur ou le résultat sera faux.',
        analogy:
            'MULTIPLY, c\u2019est la multiplication des étiquettes de prix : 5 '
            'cartouches à 8 euros, et la facture grossit. Comme en '
            'comptabilité, il faut une colonne assez large avant '
            'd\u2019imprimer le total.',
        syntax:
            'MULTIPLY valeur BY variable.\n'
            'MULTIPLY valeur-1 BY valeur-2 GIVING variable.\n',
        example:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. MULTI.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 PRIX PIC 9 VALUE 8.\n'
            '01 QUANTITE PIC 9 VALUE 5.\n'
            '01 TOTAL PIC 99.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    MULTIPLY PRIX BY QUANTITE GIVING TOTAL.\n'
            '    DISPLAY "Prix unitaire : " PRIX.\n'
            '    DISPLAY "Quantité : " QUANTITE.\n'
            '    DISPLAY "Total : " TOTAL.\n'
            '    STOP RUN.',
        lineByLine:
            '**MULTIPLY PRIX BY QUANTITE GIVING TOTAL.** : 8 × 5 = 40, rangé '
            'dans TOTAL. PRIX et QUANTITE restent intacts.\n'
            '**DISPLAY "Prix unitaire : " PRIX.** : affiche 8.\n'
            '**DISPLAY "Quantité : " QUANTITE.** : affiche 5.\n'
            '**DISPLAY "Total : " TOTAL.** : affiche le produit 40.',
        expectedOutput:
            'Prix unitaire : 8\n'
            'Quantité : 5\n'
            'Total : 40',
        commonErrors: <String>[
          'Destination trop petite : un produit à trois chiffres dans un '
              'PIC 99.',
          'Confondre MULTIPLY A BY B (B devient le résultat) et la forme '
              'GIVING (A et B intacts).',
          'Multiplier plus de deux valeurs dans un seul MULTIPLY : utilisez '
              'COMPUTE pour les calculs plus complexes.',
        ],
        exercisePrompt:
            'Un magasin vend des cartouches d\u2019encre à 8 euros l\u2019unité. '
            'Écrivez un programme qui calcule le prix de 5 cartouches avec '
            'MULTIPLY GIVING.',
        hint: 'MULTIPLY PRIX BY NB GIVING TOTAL ; prévoyez TOTAL PIC 99.',
        solution:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. CARTES.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 PRIX PIC 9 VALUE 8.\n'
            '01 NB PIC 9 VALUE 5.\n'
            '01 TOTAL PIC 99.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    MULTIPLY PRIX BY NB GIVING TOTAL.\n'
            '    DISPLAY "Total : " TOTAL.\n'
            '    STOP RUN.',
        summary:
            'MULTIPLY A BY B GIVING R calcule A × B dans R sans modifier les '
            'sources. Le champ du résultat doit être assez large pour le '
            'produit.',
      ),
      Lesson(
        id: 'level4.lesson5',
        title: 'DIVIDE',
        objectives: <String>[
          'Diviser avec DIVIDE',
          'Récupérer le reste avec REMAINDER',
          'Comprendre quotient et reste',
        ],
        explanation:
            '**DIVIDE** divise deux valeurs. Forme simple : `DIVIDE 20 BY 3 '
            'GIVING QUOTIENT` range le quotient de la division entière dans '
            'QUOTIENT : 20 ÷ 3 = 6, et il reste 2.\n'
            'La division entière donne deux résultats : le **quotient** et '
            'le **reste**. L\u2019option **REMAINDER** range le reste : '
            '`DIVIDE 20 BY 3 GIVING Q REMAINDER R` place 6 dans Q et 2 dans '
            'R.\n'
            'C\u2019est très utilisé en gestion : partager des lots, grouper '
            'des articles, vérifier une divisibilité.',
        analogy:
            'DIVIDE, c\u2019est partager 20 billes entre 3 enfants : chacun en '
            'reçoit 6 (le quotient), et il en reste 2 dans la boîte (le '
            'reste). Les deux chiffres comptent.',
        syntax:
            'DIVIDE valeur-1 BY valeur-2 GIVING variable.\n'
            'DIVIDE valeur-1 BY valeur-2 GIVING variable\n'
            '    REMAINDER variable-reste.\n',
        example:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. DIV1.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 BILLES PIC 99 VALUE 20.\n'
            '01 ENFANTS PIC 99 VALUE 3.\n'
            '01 PAR-ENFANT PIC 99.\n'
            '01 RESTE PIC 99.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    DIVIDE BILLES BY ENFANTS GIVING PAR-ENFANT\n'
            '        REMAINDER RESTE.\n'
            '    DISPLAY "Chacun reçoit : " PAR-ENFANT.\n'
            '    DISPLAY "Reste : " RESTE.\n'
            '    STOP RUN.',
        lineByLine:
            '**DIVIDE BILLES BY ENFANTS GIVING PAR-ENFANT REMAINDER '
            'RESTE.** : 20 ÷ 3 = 6 dans PAR-ENFANT, reste 2 dans RESTE.\n'
            '**DISPLAY "Chacun reçoit : " PAR-ENFANT.** : affiche le '
            'quotient ; GnuCOBOL affiche le champ sur deux positions : 06.\n'
            '**DISPLAY "Reste : " RESTE.** : affiche le reste : 02.',
        expectedOutput:
            'Chacun reçoit : 06\n'
            'Reste : 02\n'
            '(le quotient vaut 6 et le reste 2 ; le champ affiche sa largeur '
            'complète)',
        commonErrors: <String>[
          'Oublier REMAINDER : le reste est perdu.',
          'Diviser par zéro : c\u2019est une erreur à l\u2019exécution.',
          'Confondre le sens : DIVIDE A BY B divise A par B.',
        ],
        exercisePrompt:
            'Partagez 100 bonbons entre 8 enfants : affichez combien de '
            'bonbons chacun reçoit et combien il en reste.',
        hint:
            'DIVIDE BONBONS BY ENFANTS GIVING PAR-ENFANT REMAINDER RESTE, '
            'puis deux DISPLAY.',
        solution:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. BONBONS.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 BONBONS PIC 999 VALUE 100.\n'
            '01 ENFANTS PIC 99 VALUE 8.\n'
            '01 PAR-ENFANT PIC 99.\n'
            '01 RESTE PIC 99.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    DIVIDE BONBONS BY ENFANTS GIVING PAR-ENFANT\n'
            '        REMAINDER RESTE.\n'
            '    DISPLAY "Chacun reçoit : " PAR-ENFANT.\n'
            '    DISPLAY "Il reste : " RESTE " bonbons".\n'
            '    STOP RUN.',
        summary:
            'DIVIDE calcule un quotient ; REMAINDER récupère le reste de la '
            'division entière. Les deux réponses sont utiles.',
      ),
      Lesson(
        id: 'level4.lesson6',
        title: 'Arrondis et nombres décimaux',
        objectives: <String>[
          'Comprendre le rôle de V dans PIC',
          'Arrondir avec ROUNDED',
          'Choisir entre arrondi et troncature',
        ],
        explanation:
            'Le symbole **V** dans une picture indique la position de la '
            '**virgule virtuelle** : `PIC 99V99` contient deux chiffres '
            'avant et deux après la virgule. La virgule n\u2019occupe aucune '
            'position : elle n\u2019existe que dans l\u2019esprit du programme, mais '
            'l\u2019affichage la restitue (12.50).\n'
            'Sans précaution, COBOL **tronque** les décimales qui ne tiennent '
            'pas dans le champ : `COMPUTE M = 10 / 6` avec un PIC 9V9 donne '
            '1.6. Pour **arrondir**, on ajoute **ROUNDED** après la '
            'variable : `COMPUTE M ROUNDED = 10 / 6` donne 1.7.\n'
            'Règle d\u2019or : prévoir assez de décimales dans le PIC et '
            'décider consciemment entre tronquer et arrondir, selon le '
            'besoin du métier.',
        analogy:
            'V est le repère invisible de la règle : la virgule existe dans '
            'votre tête, pas sur le papier. ROUNDED, c\u2019est la décision du '
            'caissier : rendre 1.7 ou 1.6 selon que l\u2019on arrondit ou que '
            'l\u2019on tronque.',
        syntax:
            '01 MONTANT PIC 99V99.\n'
            '01 PRIX PIC 99V99 VALUE 12.50.\n'
            'COMPUTE variable ROUNDED = expression.\n',
        example:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. ARRONDI.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 TRONQUE PIC 9V9.\n'
            '01 ARRONDIT PIC 9V9.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    COMPUTE TRONQUE = 10 / 6.\n'
            '    COMPUTE ARRONDIT ROUNDED = 10 / 6.\n'
            '    DISPLAY "10 / 6 tronqué : " TRONQUE.\n'
            '    DISPLAY "10 / 6 arrondi : " ARRONDIT.\n'
            '    STOP RUN.',
        lineByLine:
            '**01 TRONQUE PIC 9V9.** : un chiffre avant la virgule, un après '
            '(V).\n'
            '**COMPUTE TRONQUE = 10 / 6.** : 10 ÷ 6 = 1,666... ; la partie '
            'qui ne tient pas est tronquée : 1.6.\n'
            '**COMPUTE ARRONDIT ROUNDED = 10 / 6.** : avec ROUNDED, 1,666... '
            'devient 1.7.\n'
            '**DISPLAY "10 / 6 tronqué : " TRONQUE.** : affiche 1.6.\n'
            '**DISPLAY "10 / 6 arrondi : " ARRONDIT.** : affiche 1.7.',
        expectedOutput:
            '10 / 6 tronqué : 1.6\n'
            '10 / 6 arrondi : 1.7',
        commonErrors: <String>[
          'Oublier V dans le PIC : un prix sans décimale perd ses centimes.',
          'Oublier ROUNDED : 1,666... devient 1.6 au lieu de 1.7.',
          'Confondre le point décimal et V : dans la picture, on écrit V, '
              'jamais « . ».',
          'Croire que V occupe une position en mémoire : PIC 99V99 ne prend '
              'que quatre chiffres.',
        ],
        exercisePrompt:
            'Calculez 5 divisé par 3, d\u2019abord tronqué puis arrondi, et '
            'affichez les deux résultats avec un PIC 9V9.',
        hint: 'COMPUTE TRONQUE = 5 / 3, puis COMPUTE ARRONDIT ROUNDED = 5 / 3.',
        solution:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. MOITIE.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 TRONQUE PIC 9V9.\n'
            '01 ARRONDIT PIC 9V9.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    COMPUTE TRONQUE = 5 / 3.\n'
            '    COMPUTE ARRONDIT ROUNDED = 5 / 3.\n'
            '    DISPLAY "Tronqué : " TRONQUE.\n'
            '    DISPLAY "Arrondi : " ARRONDIT.\n'
            '    STOP RUN.',
        summary:
            'V place la virgule décimale sans occuper de position. ROUNDED '
            'arrondit au lieu de tronquer. Prévoyez les décimales dans le '
            'PIC et choisissez votre politique.',
      ),
    ],
  ),
];
