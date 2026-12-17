import '../../../core/models/models.dart';

/// Niveaux 5 à 8 — Conditions, boucles, structures de données et chaînes.
///
/// Ce fichier contient les leçons des niveaux 5 à 8 : les conditions
/// (IF, ELSE, EVALUATE), les boucles (PERFORM), les structures de données
/// (groupes, OCCURS, REDEFINES) et la manipulation des chaînes de caractères.
const List<Level> levelsGroup5_8 = <Level>[
  Level(
    id: 'level5',
    number: 5,
    title: 'Les conditions',
    subtitle: 'Faire des choix dans le programme',
    description:
        'Faites réagir vos programmes : testez des valeurs, comparez des '
        'textes et choisissez le chemin à suivre grâce à IF, ELSE, AND, OR, '
        'NOT et EVALUATE. Fini les programmes qui font toujours la même '
        'chose.',
    lessons: <Lesson>[
      Lesson(
        id: 'level5.lesson1',
        title: 'IF et ELSE',
        objectives: <String>[
          'Comprendre le rôle de l\'instruction IF',
          'Comparer deux valeurs dans une condition',
          'Distinguer la branche THEN de la branche ELSE',
        ],
        explanation:
            'Un programme COBOL exécute ses instructions dans l\'ordre. Mais '
            'dans la vraie vie, on décide : « si le client a plus de 18 ans, '
            'alors on le sert, sinon on refuse ». C\'est exactement le rôle '
            'de **IF**.\n'
            'La syntaxe se lit comme une phrase anglaise : IF (si), ELSE '
            '(sinon), END-IF (fin du si). Les opérateurs de comparaison '
            'usuels sont `=`, `>`, `<`, `>=`, `<=` et `NOT =`. On peut '
            'aussi écrire `EQUAL TO`, `GREATER THAN` ou `LESS THAN`.\n'
            'Dans la version moderne de COBOL, on ferme toujours un IF par '
            '**END-IF**. Un point peut fermer la phrase, mais END-IF est '
            'bien plus sûr quand la branche contient plusieurs instructions.',
        analogy:
            'IF, c\'est un gardien à la porte d\'une salle : si votre billet '
            'est valable (la condition est vraie), il vous fait entrer dans '
            'une pièce ; sinon, il vous dirige vers la sortie. Le gardien ne '
            'fait qu\'un seul choix, et une seule des deux pièces sera '
            'visitée.',
        syntax:
            '```\n'
            'IF condition\n'
            '    instructions si VRAI\n'
            'ELSE\n'
            '    instructions si FAUX\n'
            'END-IF\n'
            '```\n'
            'Comparaisons : `IF AGE >= 18` ou `IF AGE EQUAL TO 18`.',
        example:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. MAJORITE.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 AGE PIC 99 VALUE 21.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    IF AGE >= 18\n'
            '        DISPLAY "Vous êtes majeur"\n'
            '    ELSE\n'
            '        DISPLAY "Vous êtes mineur"\n'
            '    END-IF.\n'
            '    STOP RUN.',
        lineByLine:
            '**DATA DIVISION.** déclare les données du programme.\n'
            '**01 AGE PIC 99 VALUE 21.** crée une variable numérique AGE '
            'égale à 21.\n'
            '**IF AGE >= 18** teste la condition : 21 est-il supérieur ou '
            'égal à 18 ?\n'
            '**DISPLAY "Vous êtes majeur"** s\'exécute si la condition est '
            'vraie.\n'
            '**ELSE** introduit le cas contraire.\n'
            '**DISPLAY "Vous êtes mineur"** ne s\'exécute jamais ici, car '
            'AGE vaut 21.\n'
            '**END-IF.** ferme la structure IF.\n'
            '**STOP RUN.** termine le programme.',
        expectedOutput:
            'Vous êtes majeur\n'
            '(la branche ELSE n\'est pas exécutée car la condition est vraie).',
        commonErrors: <String>[
          'Oublier le point final après END-IF.',
          'Inverser les branches : on écrit d\'abord la branche VRAIE '
              '(THEN), puis la branche FAUSSE (ELSE).',
          'Écrire `==` pour comparer : en COBOL, l\'égalité se teste avec '
              'un seul `=`.',
        ],
        exercisePrompt:
            'Écrivez un programme qui déclare une variable AGE égale à 12 et '
            'affiche « Accès refusé » si l\'âge est inférieur à 18, '
            '« Bienvenue » sinon.',
        hint:
            'Utilisez IF, ELSE et END-IF. La condition à tester est '
            '`AGE >= 18` ou `AGE < 18`.',
        solution:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. ACCES.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 AGE PIC 99 VALUE 12.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    IF AGE >= 18\n'
            '        DISPLAY "Bienvenue"\n'
            '    ELSE\n'
            '        DISPLAY "Accès refusé"\n'
            '    END-IF.\n'
            '    STOP RUN.',
        summary:
            'IF et ELSE permettent de choisir entre deux chemins : la '
            'condition est testée, puis une seule des deux branches '
            's\'exécute. On referme toujours avec END-IF.',
      ),
      Lesson(
        id: 'level5.lesson2',
        title: 'Les conditions imbriquées',
        objectives: <String>[
          'Emboîter des IF les uns dans les autres',
          'Comprendre à quoi correspond chaque END-IF',
          'Gérer plus de deux cas dans un programme',
        ],
        explanation:
            'On peut placer un IF à l\'intérieur d\'une branche d\'un autre '
            'IF : on parle de **conditions imbriquées**. C\'est utile quand '
            'il faut distinguer plus de deux cas (mineur, adulte, senior).\n'
            'Chaque IF ouvre une structure que son propre **END-IF** '
            'referme. On lit l\'emboîtement de l\'intérieur vers '
            'l\'extérieur : le END-IF le plus proche referme le IF le plus '
            'récent.\n'
            'COBOL accepte aussi l\'écriture raccourcie `ELSE IF`, mais le '
            'style avec END-IF explicites reste le plus lisible.',
        analogy:
            'Une enveloppe dans une autre enveloppe : pour lire la lettre, '
            'il faut ouvrir la grande enveloppe, puis la petite. Chaque '
            'END-IF referme l\'enveloppe qu\'il a ouverte. Si on oublie de '
            'fermer la petite, le contenu déborde dans le programme.',
        syntax:
            '```\n'
            'IF condition-1\n'
            '    instructions\n'
            'ELSE\n'
            '    IF condition-2\n'
            '        instructions\n'
            '    ELSE\n'
            '        instructions\n'
            '    END-IF\n'
            'END-IF\n'
            '```',
        example:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. TRANCHE.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 AGE PIC 99 VALUE 70.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    IF AGE < 18\n'
            '        DISPLAY "Mineur"\n'
            '    ELSE\n'
            '        IF AGE < 65\n'
            '            DISPLAY "Adulte"\n'
            '        ELSE\n'
            '            DISPLAY "Senior"\n'
            '        END-IF\n'
            '    END-IF.\n'
            '    STOP RUN.',
        lineByLine:
            '**IF AGE < 18** teste le premier cas : AGE (70) n\'est pas '
            'inférieur à 18.\n'
            '**ELSE** ouvre le cas contraire.\n'
            '**IF AGE < 65** est le IF imbriqué : 70 est-il inférieur à 65 ? '
            'Non.\n'
            '**DISPLAY "Senior"** s\'exécute dans la branche interne ELSE.\n'
            '**END-IF** referme le IF interne, puis **END-IF.** referme le '
            'IF externe.\n'
            '**STOP RUN.** termine le programme.',
        expectedOutput:
            'Senior\n'
            '(70 n\'est ni inférieur à 18, ni inférieur à 65 : la branche '
            'interne ELSE s\'exécute).',
        commonErrors: <String>[
          'Fermer les IF dans le mauvais ordre : le END-IF le plus proche '
              'referme toujours le IF le plus récent.',
          'Oublier un END-IF : le compilateur signale une erreur de '
              'syntaxe.',
          'Mettre un point au milieu des IF imbriqués : le point ferme '
              'toutes les structures ouvertes d\'un coup.',
        ],
        exercisePrompt:
            'Écrivez un programme avec une note scolaire (variable NOTE = '
            '12) qui affiche « Très bien » si la note est supérieure ou '
            'égale à 16, « Bien » si elle est supérieure ou égale à 10, '
            '« Insuffisant » sinon.',
        hint:
            'Commencez par le cas le plus restrictif (>= 16), puis placez '
            'le reste dans une branche ELSE.',
        solution:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. NOTE.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 NOTE PIC 99 VALUE 12.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    IF NOTE >= 16\n'
            '        DISPLAY "Très bien"\n'
            '    ELSE\n'
            '        IF NOTE >= 10\n'
            '            DISPLAY "Bien"\n'
            '        ELSE\n'
            '            DISPLAY "Insuffisant"\n'
            '        END-IF\n'
            '    END-IF.\n'
            '    STOP RUN.',
        summary:
            'Les conditions imbriquées gèrent plusieurs cas. Chaque IF est '
            'refermé par son propre END-IF, du plus intérieur au plus '
            'extérieur.',
      ),
      Lesson(
        id: 'level5.lesson3',
        title: 'AND / OR / NOT',
        objectives: <String>[
          'Combiner plusieurs conditions avec AND et OR',
          'Inverser une condition avec NOT',
          'Utiliser les parenthèses pour contrôler l\'ordre',
        ],
        explanation:
            'Une condition peut en combiner plusieurs grâce aux opérateurs '
            'logiques.\n'
            '- **AND** : les deux conditions doivent être vraies.\n'
            '- **OR** : au moins l\'une des deux doit être vraie.\n'
            '- **NOT** : inverse le résultat (vrai devient faux).\n'
            'Comme en mathématiques, NOT est appliqué en premier, puis AND, '
            'puis OR. Les parenthèses permettent de forcer l\'ordre : '
            '`IF (A OR B) AND C` teste d\'abord A ou B, puis combine avec '
            'C.\n'
            'Attention : chaque comparaison doit être écrite en entier. On '
            'n\'écrit jamais `IF JOUR = "SAMEDI" OR "DIMANCHE"` : il faut '
            'répéter la variable.',
        analogy:
            'Imaginez une boîte de nuit à deux contrôles : un videur et un '
            'maître-chien. AND signifie que les deux contrôles doivent '
            'passer obligatoirement ; OR qu\'un seul suffit ; NOT que le '
            'videur interdit l\'entrée aux personnes qu\'il reconnaît.',
        syntax:
            '```\n'
            'IF condition-1 AND condition-2\n'
            '    instructions\n'
            'END-IF\n'
            '\n'
            'IF condition-1 OR condition-2\n'
            '    instructions\n'
            'END-IF\n'
            '\n'
            'IF NOT condition\n'
            '    instructions\n'
            'END-IF\n'
            '```',
        example:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. LOGIQUE.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 AGE PIC 99 VALUE 25.\n'
            '01 JOUR PIC X(8) VALUE "SAMEDI".\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    IF JOUR = "SAMEDI" OR JOUR = "DIMANCHE"\n'
            '        DISPLAY "C\'est le week-end"\n'
            '    END-IF.\n'
            '\n'
            '    IF AGE >= 18 AND AGE < 65\n'
            '        DISPLAY "Adulte actif"\n'
            '    END-IF.\n'
            '\n'
            '    IF NOT (AGE < 18)\n'
            '        DISPLAY "Majeur"\n'
            '    END-IF.\n'
            '    STOP RUN.',
        lineByLine:
            '**01 AGE PIC 99 VALUE 25.** et **01 JOUR PIC X(8) VALUE '
            '"SAMEDI".** déclarent les valeurs à tester.\n'
            '**IF JOUR = "SAMEDI" OR JOUR = "DIMANCHE"** : la condition est '
            'vraie dès qu\'une des deux comparaisons est vraie. Le texte '
            'plus court est complété par des espaces lors de la comparaison.\n'
            '**IF AGE >= 18 AND AGE < 65** : les deux conditions doivent '
            'être vraies ensemble (25 convient).\n'
            '**IF NOT (AGE < 18)** : NOT inverse la condition, 25 n\'est '
            'pas inférieur à 18, donc le résultat est vrai.\n'
            'Chaque IF se referme par son **END-IF.**',
        expectedOutput:
            'C\'est le week-end\n'
            'Adulte actif\n'
            'Majeur\n',
        commonErrors: <String>[
          'Écrire `IF JOUR = "SAMEDI" OR "DIMANCHE"` : il faut répéter '
              '`JOUR =` pour chaque comparaison.',
          'Confondre AND et OR : AND exige les deux conditions, OR n\'en '
              'exige qu\'une seule.',
          'Oublier les parenthèses quand on mélange AND et OR : l\'ordre '
              'NOT, AND, OR peut changer le sens de la condition.',
        ],
        exercisePrompt:
            'Écrivez un programme avec AGE = 25 et STATUT = "ACTIF" qui '
            'affiche « Cotisant » si AGE est supérieur ou égal à 18 ET si '
            'STATUT est égal à "ACTIF", « Non cotisant » sinon.',
        hint:
            'Utilisez `IF AGE >= 18 AND STATUT = "ACTIF"` puis une branche '
            'ELSE.',
        solution:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. COTISANT.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 AGE PIC 99 VALUE 25.\n'
            '01 STATUT PIC X(10) VALUE "ACTIF".\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    IF AGE >= 18 AND STATUT = "ACTIF"\n'
            '        DISPLAY "Cotisant"\n'
            '    ELSE\n'
            '        DISPLAY "Non cotisant"\n'
            '    END-IF.\n'
            '    STOP RUN.',
        summary:
            'AND, OR et NOT composent des conditions complexes : AND exige '
            'tout, OR exige au moins un, NOT inverse, et les parenthèses '
            'contrôlent l\'ordre.',
      ),
      Lesson(
        id: 'level5.lesson4',
        title: 'EVALUATE',
        objectives: <String>[
          'Découvrir EVALUATE, le « switch » de COBOL',
          'Écrire des branches WHEN et un cas par défaut WHEN OTHER',
          'Choisir entre EVALUATE et une chaîne de IF',
        ],
        explanation:
            'Quand il faut tester une variable contre plusieurs valeurs, '
            'une chaîne de IF devient vite illisible. COBOL propose '
            '**EVALUATE**, l\'équivalent du `switch` d\'autres langages.\n'
            'On écrit la variable à tester après EVALUATE, puis une branche '
            '**WHEN** par valeur possible, et **WHEN OTHER** pour tout le '
            'reste. On termine par **END-EVALUATE**.\n'
            'EVALUATE accepte aussi des plages : `WHEN 3 THRU 5` couvre les '
            'valeurs 3, 4 et 5. Seule la première branche dont la condition '
            'est vraie s\'exécute.',
        analogy:
            'EVALUATE, c\'est le tableau d\'orientation d\'un immeuble : '
            'selon le numéro demandé, on vous envoie directement à la bonne '
            'porte, sans vérifier les étages un par un.',
        syntax:
            '```\n'
            'EVALUATE variable\n'
            '    WHEN valeur-1\n'
            '        instructions\n'
            '    WHEN valeur-2\n'
            '        instructions\n'
            '    WHEN OTHER\n'
            '        instructions\n'
            'END-EVALUATE\n'
            '```\n'
            'Avec plages : `WHEN 3 THRU 5`.',
        example:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. MENU.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 CHOIX PIC 9 VALUE 2.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    EVALUATE CHOIX\n'
            '        WHEN 1\n'
            '            DISPLAY "Option 1 choisie"\n'
            '        WHEN 2\n'
            '            DISPLAY "Option 2 choisie"\n'
            '        WHEN 3 THRU 5\n'
            '            DISPLAY "Option groupée choisie"\n'
            '        WHEN OTHER\n'
            '            DISPLAY "Option inconnue"\n'
            '    END-EVALUATE.\n'
            '    STOP RUN.',
        lineByLine:
            '**01 CHOIX PIC 9 VALUE 2.** la variable à tester vaut 2.\n'
            '**EVALUATE CHOIX** ouvre le test.\n'
            '**WHEN 1** : premier cas possible, ici ignoré.\n'
            '**WHEN 2** : la valeur de CHOIX correspond, sa branche '
            's\'exécute.\n'
            '**WHEN 3 THRU 5** : une plage de valeurs, non atteinte ici.\n'
            '**WHEN OTHER** : le cas par défaut, ignoré car une branche a '
            'déjà été choisie.\n'
            '**END-EVALUATE.** ferme la structure.\n'
            '**STOP RUN.** termine le programme.',
        expectedOutput:
            'Option 2 choisie\n'
            '(seule la branche WHEN 2 s\'exécute ; WHEN OTHER est ignoré).',
        commonErrors: <String>[
          'Oublier WHEN OTHER : sans lui, aucune branche ne s\'exécute '
              'pour les autres valeurs.',
          'Confondre WHEN et IF : dans EVALUATE, on indique des valeurs, '
              'pas des conditions complètes.',
          'Oublier END-EVALUATE.',
        ],
        exercisePrompt:
            'Écrivez un programme avec un mois (variable MOIS = 4) qui '
            'affiche le nom du mois en toutes lettres (1 : Janvier, 2 : '
            'Février, ..., 12 : Décembre) et « Mois inconnu » pour toute '
            'autre valeur.',
        hint:
            'Écrivez `EVALUATE MOIS`, puis douze branches WHEN et une '
            'branche WHEN OTHER à la fin.',
        solution:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. MOIS.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 MOIS PIC 99 VALUE 4.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    EVALUATE MOIS\n'
            '        WHEN 1\n'
            '            DISPLAY "Janvier"\n'
            '        WHEN 2\n'
            '            DISPLAY "Février"\n'
            '        WHEN 3\n'
            '            DISPLAY "Mars"\n'
            '        WHEN 4\n'
            '            DISPLAY "Avril"\n'
            '        WHEN 5\n'
            '            DISPLAY "Mai"\n'
            '        WHEN 6\n'
            '            DISPLAY "Juin"\n'
            '        WHEN 7\n'
            '            DISPLAY "Juillet"\n'
            '        WHEN 8\n'
            '            DISPLAY "Août"\n'
            '        WHEN 9\n'
            '            DISPLAY "Septembre"\n'
            '        WHEN 10\n'
            '            DISPLAY "Octobre"\n'
            '        WHEN 11\n'
            '            DISPLAY "Novembre"\n'
            '        WHEN 12\n'
            '            DISPLAY "Décembre"\n'
            '        WHEN OTHER\n'
            '            DISPLAY "Mois inconnu"\n'
            '    END-EVALUATE.\n'
            '    STOP RUN.',
        summary:
            'EVALUATE teste une variable contre plusieurs valeurs avec '
            'WHEN, gère les cas par défaut avec WHEN OTHER et remplace '
            'avantageusement une longue chaîne de IF.',
      ),
      Lesson(
        id: 'level5.lesson5',
        title: 'Erreurs fréquentes des conditions',
        objectives: <String>[
          'Identifier les erreurs de ponctuation classiques',
          'Comprendre les pièges des comparaisons de chaînes',
          'Relire et corriger un programme fautif',
        ],
        explanation:
            'La plupart des erreurs en COBOL viennent de la ponctuation et '
            'des comparaisons.\n'
            'Un **point** placé au milieu d\'un IF ferme la structure et '
            'rend le ELSE suivant incompréhensible pour le compilateur. La '
            'règle moderne : on ferme chaque IF par son **END-IF** et on ne '
            'met un point qu\'à la toute fin.\n'
            'Côté comparaisons, deux pièges classiques :\n'
            '- La **casse** : en COBOL, "MARTIN" n\'est pas égal à '
            '"martin".\n'
            '- Les **espaces de fin** : un champ `PIC X(10)` contient '
            'toujours 10 caractères, avec des espaces s\'il est plus court. '
            'La comparaison avec un texte plus court fonctionne (le texte '
            'est complété par des espaces), mais les espaces réapparaissent '
            'dès qu\'on affiche ou assemble le champ.',
        analogy:
            'Un point au milieu d\'un IF, c\'est comme appuyer sur le '
            'bouton d\'arrêt du métro au milieu du trajet : la rame '
            's\'arrête et le reste du parcours se déroule n\'importe '
            'comment.',
        syntax:
            'À éviter :\n'
            '```\n'
            'IF NOTE >= 10.\n'
            '    DISPLAY "Réussi"\n'
            'ELSE\n'
            '    DISPLAY "Échec".\n'
            '```\n'
            'Correct :\n'
            '```\n'
            'IF NOTE >= 10\n'
            '    DISPLAY "Réussi"\n'
            'ELSE\n'
            '    DISPLAY "Échec"\n'
            'END-IF.\n'
            '```',
        example:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. NOTE.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 NOTE PIC 99 VALUE 14.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    IF NOTE >= 10\n'
            '        DISPLAY "Réussi"\n'
            '    ELSE\n'
            '        DISPLAY "Échec"\n'
            '    END-IF.\n'
            '    STOP RUN.',
        lineByLine:
            '**01 NOTE PIC 99 VALUE 14.** la note vaut 14.\n'
            '**IF NOTE >= 10** : la condition est vraie (14 >= 10).\n'
            '**DISPLAY "Réussi"** s\'exécute dans la branche vraie.\n'
            '**ELSE ... END-IF.** referme proprement la structure.\n'
            '**STOP RUN.** termine le programme.',
        expectedOutput:
            'Réussi\n'
            '(le point ne doit surtout pas apparaître après la condition, '
            'mais après END-IF).',
        commonErrors: <String>[
          'Placer un point après la condition : `IF NOTE >= 10.` ferme le '
              'IF, puis ELSE devient une erreur de syntaxe.',
          'Comparer des textes de casse différente : "MARTIN" est '
              'différent de "martin".',
          'Oublier un END-IF quand on imbrique : le compilateur ne sait '
              'plus où la structure se termine.',
          'Tester `IF NOTE = 10` pour un seuil : il faut `IF NOTE >= 10`.',
        ],
        exercisePrompt:
            'Le programme suivant est faux : trouvez l\'erreur et '
            'réécrivez-le correctement pour qu\'il affiche « Réussi » pour '
            'NOTE = 14.\n'
            '```\n'
            'PROCEDURE DIVISION.\n'
            '    IF NOTE >= 10.\n'
            '        DISPLAY "Réussi"\n'
            '    ELSE\n'
            '        DISPLAY "Échec".\n'
            '```',
        hint:
            'Observez le point après `IF NOTE >= 10` : il ferme la '
            'condition trop tôt.',
        solution:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. NOTE.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 NOTE PIC 99 VALUE 14.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    IF NOTE >= 10\n'
            '        DISPLAY "Réussi"\n'
            '    ELSE\n'
            '        DISPLAY "Échec"\n'
            '    END-IF.\n'
            '    STOP RUN.',
        summary:
            'Les erreurs de conditions viennent surtout de la ponctuation '
            '(point au mauvais endroit, END-IF oublié) et des comparaisons '
            'de chaînes (casse et espaces de fin).',
      ),
    ],
  ),
  Level(
    id: 'level6',
    number: 6,
    title: 'Les boucles',
    subtitle: 'Répéter des actions',
    description:
        'Apprenez à répéter des instructions sans les recopier. PERFORM, '
        'PERFORM UNTIL et PERFORM VARYING permettent de parcourir des '
        'séries de calculs, d\'afficher des listes et d\'organiser le code '
        'en paragraphes.',
    lessons: <Lesson>[
      Lesson(
        id: 'level6.lesson1',
        title: 'PERFORM',
        objectives: <String>[
          'Comprendre le rôle de PERFORM',
          'Répéter des instructions un nombre fixe de fois',
          'Utiliser PERFORM avec un paragraphe',
        ],
        explanation:
            'Quand il faut répéter une action, on ne recopie pas les '
            'instructions : on utilise **PERFORM**. Le verbe PERFORM '
            'exécute un bloc d\'instructions un certain nombre de fois.\n'
            'Deux formes existent :\n'
            '- le **PERFORM en ligne**, avec `PERFORM ... END-PERFORM`.\n'
            '- le **PERFORM sur paragraphe**, qui renvoie vers un morceau '
            'de code nommé ailleurs : `PERFORM NOM-DE-PARAGRAPHE 5 '
            'TIMES.`\n'
            'La forme la plus simple fixe le nombre de répétitions avec le '
            'mot-clé **TIMES** : `PERFORM 5 TIMES`.',
        analogy:
            'PERFORM, c\'est le répétiteur de gymnastique : « fais 5 fois '
            'cet exercice ». Vous n\'écrivez l\'exercice qu\'une fois, mais '
            'il est exécuté cinq fois.',
        syntax:
            '```\n'
            'PERFORM nombre TIMES\n'
            '    instructions\n'
            'END-PERFORM\n'
            '```\n'
            'Version paragraphe :\n'
            '```\n'
            'PERFORM NOM-PARAGRAPHE 5 TIMES.\n'
            '```',
        example:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. TOURS.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    PERFORM 5 TIMES\n'
            '        DISPLAY "Tour effectué"\n'
            '    END-PERFORM.\n'
            '    STOP RUN.',
        lineByLine:
            '**PERFORM 5 TIMES** lance la boucle : le bloc sera exécuté '
            'cinq fois.\n'
            '**DISPLAY "Tour effectué"** est l\'instruction répétée.\n'
            '**END-PERFORM.** marque la fin du bloc répété.\n'
            '**STOP RUN.** termine le programme après les cinq tours.',
        expectedOutput:
            'Tour effectué\n'
            'Tour effectué\n'
            'Tour effectué\n'
            'Tour effectué\n'
            'Tour effectué\n'
            '(la ligne s\'affiche cinq fois).',
        commonErrors: <String>[
          'Oublier END-PERFORM : le compilateur ne sait pas où s\'arrête '
              'la répétition.',
          'Écrire `PERFORM TIMES 5` : l\'ordre correct est `PERFORM 5 '
              'TIMES`.',
          'Oublier le point final après END-PERFORM.',
        ],
        exercisePrompt:
            'Écrivez un programme qui affiche « COBOL, c\'est génial ! » '
            'trois fois en utilisant PERFORM ... TIMES.',
        hint:
            'Il suffit de modifier le nombre dans `PERFORM 3 TIMES` et le '
            'texte du DISPLAY.',
        solution:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. GENIAL.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    PERFORM 3 TIMES\n'
            '        DISPLAY "COBOL, c\'est génial !"\n'
            '    END-PERFORM.\n'
            '    STOP RUN.',
        summary:
            'PERFORM répète un bloc d\'instructions. Avec TIMES on fixe le '
            'nombre de répétitions, et END-PERFORM délimite le bloc à '
            'répéter.',
      ),
      Lesson(
        id: 'level6.lesson2',
        title: 'PERFORM UNTIL',
        objectives: <String>[
          'Répéter tant qu\'une condition est fausse',
          'Comprendre que la condition est testée avant chaque tour',
          'Faire évoluer une variable de comptage',
        ],
        explanation:
            'PERFORM UNTIL répète le bloc **tant que la condition est '
            'fausse**, et s\'arrête dès qu\'elle devient vraie. La condition '
            'est testée **avant** chaque tour : si elle est déjà vraie au '
            'départ, le bloc ne s\'exécute jamais.\n'
            'Pour éviter une boucle infinie, une variable doit changer à '
            'l\'intérieur du bloc : c\'est le rôle de `ADD 1 TO '
            'COMPTEUR`.\n'
            'Le plus sûr est de tester `UNTIL COMPTEUR > 5` : on exécute '
            'les tours 1 à 5. Avec `UNTIL COMPTEUR = 5`, la condition est '
            'vraie quand le compteur vaut 5, donc le tour 5 n\'est pas '
            'exécuté.',
        analogy:
            'PERFORM UNTIL, c\'est le réveil du matin : on répète « appuyer '
            'sur le bouton snooze » jusqu\'à ce que la condition « il est '
            'l\'heure de se lever » soit vraie. La condition est vérifiée '
            'avant chaque nouvelle sieste.',
        syntax:
            '```\n'
            'PERFORM UNTIL condition\n'
            '    instructions\n'
            'END-PERFORM\n'
            '```',
        example:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. COMPTAGE.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 COMPTEUR PIC 9 VALUE 1.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    PERFORM UNTIL COMPTEUR > 5\n'
            '        DISPLAY "Valeur : " COMPTEUR\n'
            '        ADD 1 TO COMPTEUR\n'
            '    END-PERFORM.\n'
            '    STOP RUN.',
        lineByLine:
            '**01 COMPTEUR PIC 9 VALUE 1.** la variable qui pilote la '
            'boucle, initialisée à 1.\n'
            '**PERFORM UNTIL COMPTEUR > 5** : tant que le compteur n\'a pas '
            'dépassé 5, on répète.\n'
            '**DISPLAY "Valeur : " COMPTEUR** affiche la valeur courante '
            'du compteur.\n'
            '**ADD 1 TO COMPTEUR** augmente le compteur : sans lui, boucle '
            'infinie.\n'
            '**END-PERFORM.** ferme la boucle.\n'
            '**STOP RUN.** termine le programme.',
        expectedOutput:
            'Valeur : 1\n'
            'Valeur : 2\n'
            'Valeur : 3\n'
            'Valeur : 4\n'
            'Valeur : 5\n',
        commonErrors: <String>[
          'Oublier d\'incrémenter le compteur : la condition reste fausse '
              'et le programme tourne sans fin.',
          'Utiliser `UNTIL COMPTEUR = 5` quand on veut afficher aussi la '
              'valeur 5 : il faut `UNTIL COMPTEUR > 5`.',
          'Supposer que le bloc s\'exécute au moins une fois : la '
              'condition est testée avant chaque tour.',
        ],
        exercisePrompt:
            'Écrivez un programme qui affiche les nombres pairs de 2 à 10 '
            '(2, 4, 6, 8, 10) avec PERFORM UNTIL et un compteur qui '
            'progresse de 2 en 2.',
        hint:
            'Initialisez COMPTEUR à 2, testez `UNTIL COMPTEUR > 10` et '
            'incrémentez avec `ADD 2 TO COMPTEUR`.',
        solution:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. PAIRS.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 COMPTEUR PIC 99 VALUE 2.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    PERFORM UNTIL COMPTEUR > 10\n'
            '        DISPLAY COMPTEUR\n'
            '        ADD 2 TO COMPTEUR\n'
            '    END-PERFORM.\n'
            '    STOP RUN.',
        summary:
            'PERFORM UNTIL répète un bloc tant que la condition est fausse, '
            'en testant avant chaque tour. Un compteur incrémenté à '
            'l\'intérieur garantit que la boucle se termine.',
      ),
      Lesson(
        id: 'level6.lesson3',
        title: 'PERFORM VARYING',
        objectives: <String>[
          'Parcourir une série de valeurs avec une variable de contrôle',
          'Écrire PERFORM VARYING ... FROM ... BY ... UNTIL',
          'Compter à l\'envers avec un pas négatif',
        ],
        explanation:
            'PERFORM VARYING est l\'équivalent du `for` d\'autres '
            'langages : une variable de contrôle prend successivement '
            'plusieurs valeurs.\n'
            '- **FROM 1** : valeur de départ.\n'
            '- **BY 1** : le pas, c\'est-à-dire l\'incrément entre deux '
            'tours.\n'
            '- **UNTIL I > 5** : condition d\'arrêt, testée avant chaque '
            'tour.\n'
            'La variable I doit être déclarée dans WORKING-STORAGE. Avec un '
            'pas négatif (`BY -1`), on peut compter à l\'envers.',
        analogy:
            'PERFORM VARYING, c\'est la machine à tickets numérotés : le '
            'tourniquet délivre le ticket 1, puis 2, puis 3... jusqu\'au '
            'dernier numéro. Vous fixez le premier ticket (FROM), le pas de '
            'délivrance (BY) et le dernier numéro (UNTIL).',
        syntax:
            '```\n'
            'PERFORM VARYING I FROM 1 BY 1 UNTIL I > 5\n'
            '    instructions\n'
            'END-PERFORM\n'
            '```',
        example:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. COMPTEUR.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 I PIC 9.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    PERFORM VARYING I FROM 1 BY 1 UNTIL I > 5\n'
            '        DISPLAY "Tour numéro " I\n'
            '    END-PERFORM.\n'
            '    STOP RUN.',
        lineByLine:
            '**01 I PIC 9.** la variable de contrôle de la boucle.\n'
            '**PERFORM VARYING I FROM 1 BY 1 UNTIL I > 5** : I démarre à 1 '
            'et augmente de 1 à chaque tour, tant que I reste inférieur ou '
            'égal à 5.\n'
            '**DISPLAY "Tour numéro " I** affiche la valeur courante de I.\n'
            '**END-PERFORM.** ferme la boucle.\n'
            '**STOP RUN.** termine le programme.',
        expectedOutput:
            'Tour numéro 1\n'
            'Tour numéro 2\n'
            'Tour numéro 3\n'
            'Tour numéro 4\n'
            'Tour numéro 5\n',
        commonErrors: <String>[
          'Oublier de déclarer la variable de contrôle dans '
              'WORKING-STORAGE.',
          'Écrire `UNTIL I = 5` au lieu de `UNTIL I > 5` : la valeur 5 ne '
              'sera jamais affichée.',
          'Oublier le mot BY : `PERFORM VARYING I FROM 1 UNTIL ...` est '
              'incomplet.',
        ],
        exercisePrompt:
            'Écrivez un compte à rebours avec PERFORM VARYING I FROM 5 BY '
            '-1 UNTIL I < 1 qui affiche 5, 4, 3, 2, 1.',
        hint:
            'Le pas négatif `BY -1` diminue I à chaque tour ; la condition '
            'd\'arrêt est `UNTIL I < 1`.',
        solution:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. REBOURS.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 I PIC 9.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    PERFORM VARYING I FROM 5 BY -1 UNTIL I < 1\n'
            '        DISPLAY I\n'
            '    END-PERFORM.\n'
            '    STOP RUN.',
        summary:
            'PERFORM VARYING pilote une variable de contrôle avec une '
            'valeur de départ (FROM), un pas (BY) et une condition d\'arrêt '
            '(UNTIL). Un pas négatif permet de compter à l\'envers.',
      ),
      Lesson(
        id: 'level6.lesson4',
        title: 'PERFORM ... THRU et les paragraphes',
        objectives: <String>[
          'Organiser le code en paragraphes nommés',
          'Comprendre le chaînage entre paragraphes',
          'Utiliser PERFORM ... THRU pour exécuter une série de paragraphes',
        ],
        explanation:
            'Un **paragraphe** est un bloc de code identifié par un nom '
            'suivi d\'un point, par exemple `AFFICHAGE-A.`. Les paragraphes '
            'organisent le programme en étapes nommées.\n'
            'Sans contrôle, les instructions s\'enchaînent naturellement : '
            'après la dernière instruction d\'un paragraphe, le programme '
            'continue dans le paragraphe suivant. C\'est le **chaînage** '
            '(fall-through).\n'
            '`PERFORM PARAGRAPHE-A THRU PARAGRAPHE-B.` exécute tous les '
            'paragraphes de A jusqu\'à B inclus, puis revient à '
            'l\'instruction suivante. Sans THRU, PERFORM n\'exécute qu\'un '
            'seul paragraphe.\n'
            'On peut aussi écrire un **PERFORM en ligne** (comme vu avec '
            'VARYING et UNTIL) qui ne contient pas de paragraphe : idéal '
            'pour les blocs courts.',
        analogy:
            'Un paragraphe, c\'est une étape numérotée d\'une notice de '
            'montage : « 1. Sortez les pièces », « 2. Assemblez le pied ». '
            'PERFORM A THRU B vous fait faire les étapes 1 à 2 dans '
            'l\'ordre, puis revenir à la lecture de la notice.',
        syntax:
            '```\n'
            'PERFORM PARAGRAPHE-A THRU PARAGRAPHE-B.\n'
            '```\n'
            '\n'
            '```\n'
            'PARAGRAPHE-A.\n'
            '    instruction-1.\n'
            '\n'
            'PARAGRAPHE-B.\n'
            '    instruction-2.\n'
            '```',
        example:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. PARAGRAPHES.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    PERFORM AFFICHAGE-A THRU AFFICHAGE-B.\n'
            '    DISPLAY "Retour dans le programme principal".\n'
            '    STOP RUN.\n'
            '\n'
            'AFFICHAGE-A.\n'
            '    DISPLAY "Début de la zone".\n'
            '\n'
            'AFFICHAGE-B.\n'
            '    DISPLAY "Fin de la zone".',
        lineByLine:
            '**PERFORM AFFICHAGE-A THRU AFFICHAGE-B.** exécute les deux '
            'paragraphes, dans l\'ordre, puis rend la main.\n'
            '**DISPLAY "Retour dans le programme principal".** s\'exécute '
            'après le PERFORM.\n'
            '**AFFICHAGE-A.** et **AFFICHAGE-B.** définissent deux '
            'paragraphes exécutables, chacun terminé par un point.\n'
            '**STOP RUN.** termine le programme avant d\'atteindre les '
            'paragraphes.',
        expectedOutput:
            'Début de la zone\n'
            'Fin de la zone\n'
            'Retour dans le programme principal\n',
        commonErrors: <String>[
          'Oublier le point qui termine chaque paragraphe.',
          'Croire que PERFORM A THRU B ne renvoie pas : THRU inclut tous '
              'les paragraphes jusqu\'à B.',
          'Placer STOP RUN après les paragraphes : le programme les '
              'exécuterait en cascade (chaînage).',
        ],
        exercisePrompt:
            'Écrivez un programme avec deux paragraphes INTRO et '
            'CONCLUSION. Exécutez-les avec PERFORM INTRO THRU CONCLUSION, '
            'puis affichez « Fin du programme ».',
        hint:
            'Déclarez les deux paragraphes avec un point après leur nom et '
            'terminez chaque DISPLAY par un point.',
        solution:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. ETAPES.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    PERFORM INTRO THRU CONCLUSION.\n'
            '    DISPLAY "Fin du programme".\n'
            '    STOP RUN.\n'
            '\n'
            'INTRO.\n'
            '    DISPLAY "Bienvenue".\n'
            '\n'
            'CONCLUSION.\n'
            '    DISPLAY "Au revoir".',
        summary:
            'Les paragraphes nommés découpent le programme en étapes. '
            'PERFORM A THRU B exécute la série de paragraphes puis revient ; '
            'sans contrôle, le code chaîne les paragraphes les uns après '
            'les autres.',
      ),
    ],
  ),
  Level(
    id: 'level7',
    number: 7,
    title: 'Structures de données',
    subtitle: 'Groupes, tableaux et redéfinition',
    description:
        'Organisez vos données comme un vrai programme COBOL : groupes '
        'hiérarchiques, tableaux OCCURS, accès par INDEXED BY et REDEFINES '
        'pour relire la même mémoire sous un autre angle.',
    lessons: <Lesson>[
      Lesson(
        id: 'level7.lesson1',
        title: 'Les groupes et les niveaux',
        objectives: <String>[
          'Comprendre la structure hiérarchique des données COBOL',
          'Distinguer un groupe d\'un élément',
          'Déclarer des données avec les niveaux 01, 05, 10',
        ],
        explanation:
            'En COBOL, les données sont organisées en **niveaux**. Le '
            'niveau **01** décrit une structure complète, les niveaux '
            'inférieurs (05, 10, 15...) détaillent son contenu.\n'
            'Une entrée avec des enfants s\'appelle un **groupe** ; elle '
            'n\'a pas de PIC. Une entrée sans enfant s\'appelle un '
            '**élément** ; elle porte un PIC qui définit sa taille.\n'
            'On peut utiliser le groupe entier (pour l\'afficher ou le '
            'copier) ou un élément précis. Les niveaux n\'ont pas besoin '
            'd\'être consécutifs : 01, 05, 10, 15 fonctionnent très bien.',
        analogy:
            'Les données COBOL sont comme un dossier administratif : le '
            'groupe 01 est le dossier complet, les éléments sont les '
            'feuilles (nom, prénom, âge). Ouvrir le dossier donne toutes '
            'les feuilles d\'un coup ; ouvrir une feuille donne une seule '
            'information.',
        syntax:
            '```\n'
            '01 CLIENT.\n'
            '    05 NOM PIC X(20).\n'
            '    05 PRENOM PIC X(20).\n'
            '    05 AGE PIC 99.\n'
            '```',
        example:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. GROUPE.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 CLIENT.\n'
            '    05 NOM PIC X(20).\n'
            '    05 PRENOM PIC X(20).\n'
            '    05 AGE PIC 99.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    MOVE "DURAND" TO NOM.\n'
            '    MOVE "LEA" TO PRENOM.\n'
            '    MOVE 34 TO AGE.\n'
            '    DISPLAY "NOM : " NOM.\n'
            '    DISPLAY "PRENOM : " PRENOM.\n'
            '    DISPLAY "AGE : " AGE.\n'
            '    STOP RUN.',
        lineByLine:
            '**01 CLIENT.** ouvre le groupe CLIENT.\n'
            '**05 NOM PIC X(20).** définit un élément texte de 20 '
            'caractères.\n'
            '**05 AGE PIC 99.** définit un élément numérique sur deux '
            'chiffres.\n'
            '**MOVE "DURAND" TO NOM.** range la valeur DURAND dans '
            'l\'élément NOM.\n'
            '**DISPLAY "NOM : " NOM.** affiche l\'élément (avec ses '
            'espaces de fin éventuels).\n'
            '**STOP RUN.** termine le programme.',
        expectedOutput:
            'NOM : DURAND\n'
            'PRENOM : LEA\n'
            'AGE : 34\n'
            '(un champ PIC X affiche aussi ses espaces de fin, invisibles '
            'à l\'écran mais présents en mémoire).',
        commonErrors: <String>[
          'Mettre un PIC sur un groupe : seul un élément porte un PIC.',
          'Confondre les niveaux : sous un 01, on place des niveaux plus '
              'profonds (05), pas des frères au même niveau.',
          'Oublier le point à la fin d\'une entrée de donnée.',
        ],
        exercisePrompt:
            'Définissez un groupe EMPLOYE contenant MATRICULE (PIC 9(4)), '
            'NOM (PIC X(15)) et SALAIRE (PIC 9(5)). Rangez 1234, "DUPONT" '
            'et 2500, puis affichez MATRICULE et SALAIRE.',
        hint:
            'Utilisez le niveau 05 sous le 01, puis MOVE et DISPLAY pour '
            'chaque élément demandé.',
        solution:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. EMPLOYE.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 EMPLOYE.\n'
            '    05 MATRICULE PIC 9(4).\n'
            '    05 NOM PIC X(15).\n'
            '    05 SALAIRE PIC 9(5).\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    MOVE 1234 TO MATRICULE.\n'
            '    MOVE "DUPONT" TO NOM.\n'
            '    MOVE 2500 TO SALAIRE.\n'
            '    DISPLAY "Matricule : " MATRICULE.\n'
            '    DISPLAY "Salaire : " SALAIRE.\n'
            '    STOP RUN.',
        summary:
            'Les données COBOL sont hiérarchiques : un groupe (01) contient '
            'des éléments (05, 10...). Le groupe n\'a pas de PIC, chaque '
            'élément en porte un.',
      ),
      Lesson(
        id: 'level7.lesson2',
        title: 'Les tableaux avec OCCURS',
        objectives: <String>[
          'Créer un tableau avec OCCURS',
          'Accéder à un élément grâce à l\'indice',
          'Comprendre la différence entre indice et valeur',
        ],
        explanation:
            'Un **tableau** regroupe plusieurs valeurs du même type. En '
            'COBOL, on le déclare avec la clause **OCCURS n TIMES** sur un '
            'élément.\n'
            'On accède à un élément avec son **indice** (sa position) '
            'entre parenthèses : `VALEUR(1)` est la première case, '
            '`VALEUR(5)` la cinquième. L\'indice commence à 1, jamais à 0.\n'
            'On ne peut pas placer OCCURS sur un niveau 01, et on '
            'l\'utilise avec précaution dans les structures imbriquées.',
        analogy:
            'Un tableau COBOL est un casier de consigne : chaque casier '
            'porte un numéro de 1 à N, et chaque numéro mène à un objet. '
            'OCCURS construit les N casiers d\'un coup.',
        syntax:
            '```\n'
            '01 VALEURS.\n'
            '    05 VALEUR PIC 99 OCCURS 5 TIMES.\n'
            '```\n'
            'Accès : `VALEUR(1)`, `VALEUR(2)`, ..., `VALEUR(5)`.',
        example:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. TABLEAU.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 VALEURS.\n'
            '    05 VALEUR PIC 99 OCCURS 5 TIMES.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    MOVE 15 TO VALEUR(1).\n'
            '    MOVE 20 TO VALEUR(2).\n'
            '    MOVE 12 TO VALEUR(3).\n'
            '    MOVE 18 TO VALEUR(4).\n'
            '    MOVE 17 TO VALEUR(5).\n'
            '    DISPLAY "Première valeur : " VALEUR(1).\n'
            '    DISPLAY "Dernière valeur : " VALEUR(5).\n'
            '    STOP RUN.',
        lineByLine:
            '**01 VALEURS.** le groupe qui contient le tableau.\n'
            '**05 VALEUR PIC 99 OCCURS 5 TIMES.** crée 5 cases numériques '
            'de deux chiffres : VALEUR(1) à VALEUR(5).\n'
            '**MOVE 15 TO VALEUR(1).** range la valeur 15 dans la première '
            'case.\n'
            '**DISPLAY "Première valeur : " VALEUR(1).** lit la première '
            'case.\n'
            '**STOP RUN.** termine le programme.',
        expectedOutput:
            'Première valeur : 15\n'
            'Dernière valeur : 17\n',
        commonErrors: <String>[
          'Utiliser un indice 0 : en COBOL, le premier élément porte '
              'l\'indice 1.',
          'Dépasser la taille déclarée : VALEUR(6) est invalide pour '
              'OCCURS 5 TIMES.',
          'Confondre l\'indice (la position) et la valeur (le contenu de '
              'la case).',
        ],
        exercisePrompt:
            'Déclarez un tableau de 3 températures (PIC 99 OCCURS 3 '
            'TIMES), rangez 20, 24 et 19, puis affichez la deuxième '
            'température.',
        hint:
            'Rangez avec MOVE 20 TO TEMP(1), MOVE 24 TO TEMP(2), MOVE 19 '
            'TO TEMP(3), puis affichez TEMP(2).',
        solution:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. TEMPERATURES.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 TEMPERATURES.\n'
            '    05 TEMP PIC 99 OCCURS 3 TIMES.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    MOVE 20 TO TEMP(1).\n'
            '    MOVE 24 TO TEMP(2).\n'
            '    MOVE 19 TO TEMP(3).\n'
            '    DISPLAY "Deuxième température : " TEMP(2).\n'
            '    STOP RUN.',
        summary:
            'OCCURS n TIMES crée un tableau de n cases. On lit et écrit '
            'une case avec son indice entre parenthèses, en commençant à 1.',
      ),
      Lesson(
        id: 'level7.lesson3',
        title: 'Travailler avec les tableaux',
        objectives: <String>[
          'Parcourir un tableau avec PERFORM VARYING',
          'Additionner les valeurs d\'un tableau',
          'Découvrir INDEXED BY pour référencer un tableau',
        ],
        explanation:
            'Un tableau est surtout utile si on peut le **parcourir**. '
            'PERFORM VARYING fait défiler l\'indice de 1 à N et permet de '
            'traiter chaque case : `VALEUR(I)`, où I est la variable de '
            'contrôle.\n'
            'Le cas classique est l\'**accumulation** : on initialise un '
            'total à zéro, puis on ajoute chaque case avec ADD.\n'
            'COBOL offre aussi la clause **INDEXED BY**, qui déclare un '
            'index de position : `OCCURS 5 TIMES INDEXED BY IDX`. L\'index '
            'se manipule avec **SET** (`SET IDX TO 1`, `SET IDX UP BY 1`), '
            'pas avec MOVE.',
        analogy:
            'Parcourir un tableau, c\'est faire la tournée des casiers de '
            'la consigne : on va du casier 1 au casier N, on ouvre chacun '
            'et on note ce qu\'on trouve. À la fin, on sait combien il y a '
            'd\'objets au total.',
        syntax:
            '```\n'
            'PERFORM VARYING I FROM 1 BY 1 UNTIL I > 5\n'
            '    ADD VALEUR(I) TO TOTAL\n'
            'END-PERFORM\n'
            '```\n'
            'Version index :\n'
            '```\n'
            '05 VALEUR PIC 99 OCCURS 5 TIMES INDEXED BY IDX.\n'
            '...\n'
            'SET IDX TO 1.\n'
            'PERFORM UNTIL IDX > 5\n'
            '    ADD VALEUR(IDX) TO TOTAL\n'
            '    SET IDX UP BY 1\n'
            'END-PERFORM\n'
            '```',
        example:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. SOMME.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 VALEURS.\n'
            '    05 VALEUR PIC 99 OCCURS 5 TIMES.\n'
            '01 I PIC 9.\n'
            '01 TOTAL PIC 99 VALUE 0.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    MOVE 15 TO VALEUR(1).\n'
            '    MOVE 20 TO VALEUR(2).\n'
            '    MOVE 12 TO VALEUR(3).\n'
            '    MOVE 18 TO VALEUR(4).\n'
            '    MOVE 17 TO VALEUR(5).\n'
            '\n'
            '    PERFORM VARYING I FROM 1 BY 1 UNTIL I > 5\n'
            '        ADD VALEUR(I) TO TOTAL\n'
            '    END-PERFORM.\n'
            '    DISPLAY "Total : " TOTAL.\n'
            '    STOP RUN.',
        lineByLine:
            '**01 VALEUR PIC 99 OCCURS 5 TIMES.** le tableau de cinq '
            'cases.\n'
            '**01 I PIC 9.** la variable qui servira d\'indice.\n'
            '**01 TOTAL PIC 99 VALUE 0.** le compteur qui accumule.\n'
            '**MOVE 15 TO VALEUR(1).** ... les cinq cases sont remplies '
            'avec les valeurs 15, 20, 12, 18, 17.\n'
            '**PERFORM VARYING I FROM 1 BY 1 UNTIL I > 5** parcourt les '
            'cinq cases.\n'
            '**ADD VALEUR(I) TO TOTAL** ajoute chaque case au total.\n'
            '**END-PERFORM.** fin du parcours.\n'
            '**DISPLAY "Total : " TOTAL.** affiche la somme : 82.',
        expectedOutput:
            'Total : 82\n'
            '(15 + 20 + 12 + 18 + 17).',
        commonErrors: <String>[
          'Oublier d\'initialiser TOTAL : ADD ajouterait à une valeur '
              'inconnue.',
          'Utiliser MOVE sur un index : un index se déplace avec SET, pas '
              'avec MOVE.',
          'Référencer VALEUR sans indice : dans un tableau, il faut '
              'toujours écrire VALEUR(I).',
        ],
        exercisePrompt:
            'Écrivez un programme avec un tableau de 4 notes (12, 15, 9, '
            '18) qui calcule et affiche le total des notes.',
        hint:
            'Déclarez TOTAL PIC 99 VALUE 0 puis ADD NOTE(I) TO TOTAL dans '
            'une boucle VARYING de 1 à 4.',
        solution:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. TOTAL.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 NOTES.\n'
            '    05 NOTE PIC 99 OCCURS 4 TIMES.\n'
            '01 I PIC 9.\n'
            '01 TOTAL PIC 99 VALUE 0.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    MOVE 12 TO NOTE(1).\n'
            '    MOVE 15 TO NOTE(2).\n'
            '    MOVE 9 TO NOTE(3).\n'
            '    MOVE 18 TO NOTE(4).\n'
            '\n'
            '    PERFORM VARYING I FROM 1 BY 1 UNTIL I > 4\n'
            '        ADD NOTE(I) TO TOTAL\n'
            '    END-PERFORM.\n'
            '    DISPLAY "Total : " TOTAL.\n'
            '    STOP RUN.',
        summary:
            'On parcourt un tableau avec PERFORM VARYING et un indice, ce '
            'qui permet de traiter toutes les cases, par exemple pour '
            'calculer un total. INDEXED BY et SET proposent une alternative '
            'à l\'indice classique.',
      ),
      Lesson(
        id: 'level7.lesson4',
        title: 'REDEFINES',
        objectives: <String>[
          'Comprendre le principe de la redéfinition de zone mémoire',
          'Relire une même donnée sous deux types',
          'Connaître les règles de placement de REDEFINES',
        ],
        explanation:
            '**REDEFINES** permet de réinterpréter la même zone mémoire '
            'avec un autre type. Les octets sont identiques, seule la '
            'lecture change : un numéro de 4 chiffres peut être lu comme '
            'un texte de 4 caractères.\n'
            'La clause se place sur l\'entrée qui suit immédiatement celle '
            'qu\'elle redéfinit, au même niveau. La nouvelle définition '
            'doit avoir la même taille (ou une taille plus petite, jamais '
            'plus grande).\n'
            'Usage typique : afficher une valeur numérique sans la ranger '
            'dans un champ texte séparé, ou superposer plusieurs vues sur '
            'un même enregistrement.',
        analogy:
            'REDEFINES, c\'est la même photo vue sous deux angles : un '
            'historien y voit une date, un architecte y voit une façade. '
            'Les pixels sont identiques, mais chacun lit autre chose dans '
            'la même image.',
        syntax:
            '```\n'
            '01 ZONE.\n'
            '    05 CHIFFRES PIC 9(4).\n'
            '    05 TEXTE REDEFINES CHIFFRES PIC X(4).\n'
            '```',
        example:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. ZONE.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 DONNEES.\n'
            '    05 CHIFFRES PIC 9(4).\n'
            '    05 TEXTE REDEFINES CHIFFRES PIC X(4).\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    MOVE 1234 TO CHIFFRES.\n'
            '    DISPLAY "Numérique : " CHIFFRES.\n'
            '    DISPLAY "En texte : " TEXTE.\n'
            '    STOP RUN.',
        lineByLine:
            '**01 DONNEES.** le groupe contenant les deux vues de la même '
            'zone.\n'
            '**05 CHIFFRES PIC 9(4).** la première lecture : un nombre à 4 '
            'chiffres.\n'
            '**05 TEXTE REDEFINES CHIFFRES PIC X(4).** la seconde lecture : '
            'les 4 mêmes octets vus comme du texte.\n'
            '**MOVE 1234 TO CHIFFRES.** on écrit la valeur 1234.\n'
            '**DISPLAY "En texte : " TEXTE.** on la relit comme une '
            'chaîne : le résultat est toujours 1234, car ce sont les mêmes '
            'octets.',
        expectedOutput:
            'Numérique : 1234\n'
            'En texte : 1234\n'
            '(les deux affichages lisent la même zone mémoire).',
        commonErrors: <String>[
          'Placer REDEFINES sur une entrée qui n\'est pas immédiatement '
              'après la zone redéfinie.',
          'Déclarer une taille plus grande que la zone redéfinie.',
          'Croire que REDEFINES copie les données : il n\'y a qu\'une '
              'seule zone mémoire, partagée.',
        ],
        exercisePrompt:
            'Définissez une zone ANNEE PIC 9(4) et une vue texte qui la '
            'redéfinit (PIC X(4)). Mettez 2024 dans ANNEE, puis affichez '
            'l\'année sous forme de texte.',
        hint:
            'Déclarez `05 TEXTE REDEFINES ANNEE PIC X(4)` juste après '
            'ANNEE, puis affichez TEXTE après avoir mis 2024 dans ANNEE.',
        solution:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. ANNEE.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 DONNEES.\n'
            '    05 ANNEE PIC 9(4).\n'
            '    05 TEXTE REDEFINES ANNEE PIC X(4).\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    MOVE 2024 TO ANNEE.\n'
            '    DISPLAY "Année : " TEXTE.\n'
            '    STOP RUN.',
        summary:
            'REDEFINES relit la même zone mémoire sous un autre type. La '
            'donnée n\'est pas copiée : on change simplement la façon de '
            'l\'interpréter.',
      ),
      Lesson(
        id: 'level7.lesson5',
        title: 'Bonnes pratiques des structures',
        objectives: <String>[
          'Nommer les structures de façon claire et régulière',
          'Utiliser FILLER pour l\'espace et la mise en page',
          'Garder une hiérarchie de niveaux lisible',
        ],
        explanation:
            'Les structures de données doivent être **lisibles** et '
            '**stables**, car un programme de gestion vit souvent plusieurs '
            'décennies.\n'
            'Quelques règles simples :\n'
            '- Niveaux réguliers (01, puis 05, puis 10) sans sauts '
            'inutiles.\n'
            '- Noms explicites, en majuscules, avec des tirets pour les '
            'mots composés (NOM-CLIENT).\n'
            '- **FILLER** pour réserver de l\'espace : c\'est une case sans '
            'nom, qu\'on ne peut pas référencer directement, mais qui prend '
            'sa place en mémoire.\n'
            '- Une structure alignée : les PIC et les niveaux se répondent '
            'en colonnes.',
        analogy:
            'Une structure de données bien faite, c\'est un formulaire bien '
            'présenté : chaque champ est clairement étiqueté, les cases '
            'vides (FILLER) sont prévues, et on remplit toujours la même '
            'ligne pour la même information. Un formulaire brouillon fait '
            'perdre du temps à tous ceux qui le lisent.',
        syntax:
            '```\n'
            '01 LIGNE.\n'
            '    05 NOM PIC X(6).\n'
            '    05 FILLER PIC X VALUE SPACE.\n'
            '    05 PRENOM PIC X(3).\n'
            '    05 FILLER PIC X VALUE SPACE.\n'
            '    05 AGE PIC ZZ.\n'
            '```',
        example:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. AFFICHE.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 LIGNE.\n'
            '    05 NOM PIC X(6).\n'
            '    05 FILLER PIC X VALUE SPACE.\n'
            '    05 PRENOM PIC X(3).\n'
            '    05 FILLER PIC X VALUE SPACE.\n'
            '    05 AGE PIC ZZ.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    MOVE "DURAND" TO NOM.\n'
            '    MOVE "LEA" TO PRENOM.\n'
            '    MOVE 34 TO AGE.\n'
            '    DISPLAY LIGNE.\n'
            '    STOP RUN.',
        lineByLine:
            '**01 LIGNE.** le groupe construit une ligne de sortie '
            'complète.\n'
            '**05 NOM PIC X(6).** le nom occupe 6 caractères.\n'
            '**05 FILLER PIC X VALUE SPACE.** un espace inséré '
            'automatiquement, sans nom.\n'
            '**05 PRENOM PIC X(3).** le prénom occupe 3 caractères.\n'
            '**05 AGE PIC ZZ.** l\'âge avec suppression des zéros de tête '
            '(PIC ZZ).\n'
            '**DISPLAY LIGNE.** affiche toute la ligne d\'un seul coup.',
        expectedOutput:
            'DURAND LEA 34\n'
            '(les FILLER insèrent un espace entre chaque champ).',
        commonErrors: <String>[
          'Essayer de lire ou d\'écrire FILLER : il n\'a pas de nom et ne '
              'peut pas être référencé.',
          'Changer de niveau au hasard : garder des niveaux réguliers '
              '(01, 05, 10).',
          'Mélanger les styles de noms : rester en majuscules et en '
              'tirets (NOM-CLIENT).',
        ],
        exercisePrompt:
            'Construisez une ligne d\'affichage avec FILLER : ARTICLE (PIC '
            'X(6)), un espace, QUANTITE (PIC 9). Remplissez avec "CAHIER" '
            'et 3, puis affichez la ligne.',
        hint:
            'Utilisez un FILLER PIC X VALUE SPACE entre les deux champs, '
            'puis DISPLAY sur le groupe 01.',
        solution:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. LIGNE.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 LIGNE.\n'
            '    05 ARTICLE PIC X(6).\n'
            '    05 FILLER PIC X VALUE SPACE.\n'
            '    05 QUANTITE PIC 9.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    MOVE "CAHIER" TO ARTICLE.\n'
            '    MOVE 3 TO QUANTITE.\n'
            '    DISPLAY LIGNE.\n'
            '    STOP RUN.',
        summary:
            'Des structures claires (niveaux réguliers, noms explicites, '
            'FILLER pour l\'espace) rendent les données lisibles et faciles '
            'à maintenir.',
      ),
    ],
  ),
  Level(
    id: 'level8',
    number: 8,
    title: 'Les chaînes de caractères',
    subtitle: 'Manipuler le texte',
    description:
        'Découpez, assemblez, comptez et transformez le texte avec STRING, '
        'UNSTRING et INSPECT. Maîtrisez aussi les comparaisons de chaînes '
        'et les espaces de fin qui piègent tout débutant.',
    lessons: <Lesson>[
      Lesson(
        id: 'level8.lesson1',
        title: 'STRING',
        objectives: <String>[
          'Assembler plusieurs textes en un seul avec STRING',
          'Comprendre DELIMITED BY',
          'Prévoir la taille du champ de destination',
        ],
        explanation:
            '**STRING** assemble plusieurs morceaux de texte dans un seul '
            'champ. C\'est l\'outil idéal pour construire un nom complet, '
            'une phrase ou une ligne de rapport.\n'
            'Chaque morceau est suivi de **DELIMITED BY**, qui dit où '
            's\'arrêter :\n'
            '- **DELIMITED BY SIZE** : on prend tout le morceau.\n'
            '- **DELIMITED BY SPACE** : on s\'arrête au premier espace, '
            'utile quand le champ contient des espaces de fin.\n'
            'On précise la destination avec **INTO** et on ferme par '
            '**END-STRING**. Le résultat doit tenir dans la destination, '
            'sinon il est tronqué.',
        analogy:
            'STRING, c\'est le rail de montage des jouets : vous enfilez '
            'les wagons un par un (prénom, espace, nom), chacun avec son '
            'embrayage DELIMITED BY, jusqu\'à ce que le train complet entre '
            'dans le hangar (INTO).',
        syntax:
            '```\n'
            'STRING morceau-1 DELIMITED BY SPACE\n'
            '       " " DELIMITED BY SIZE\n'
            '       morceau-2 DELIMITED BY SPACE\n'
            '    INTO destination\n'
            'END-STRING\n'
            '```',
        example:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. CONCATENATION.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 PRENOM PIC X(10) VALUE "LEA".\n'
            '01 NOM PIC X(10) VALUE "DURAND".\n'
            '01 NOM-COMPLET PIC X(10).\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    STRING PRENOM DELIMITED BY SPACE\n'
            '           " " DELIMITED BY SIZE\n'
            '           NOM DELIMITED BY SPACE\n'
            '        INTO NOM-COMPLET\n'
            '    END-STRING.\n'
            '    DISPLAY "Bonjour " NOM-COMPLET.\n'
            '    STOP RUN.',
        lineByLine:
            '**01 PRENOM PIC X(10) VALUE "LEA".** le prénom, avec des '
            'espaces de fin dans sa case.\n'
            '**01 NOM-COMPLET PIC X(10).** la destination du collage.\n'
            '**STRING PRENOM DELIMITED BY SPACE** recopie le prénom en '
            's\'arrêtant au premier espace : les espaces de fin sont '
            'ignorés.\n'
            '**" " DELIMITED BY SIZE** ajoute un espace complet.\n'
            '**NOM DELIMITED BY SPACE** ajoute le nom, sans ses espaces de '
            'fin.\n'
            '**INTO NOM-COMPLET END-STRING.** range le résultat dans le '
            'champ final.\n'
            '**DISPLAY "Bonjour " NOM-COMPLET.** affiche « Bonjour LEA '
            'DURAND ».',
        expectedOutput:
            'Bonjour LEA DURAND\n'
            '(le prénom et le nom sont collés sans leurs espaces de fin).',
        commonErrors: <String>[
          'Oublier DELIMITED BY : chaque morceau doit préciser où il '
              's\'arrête.',
          'Choisir une destination trop petite : STRING tronque '
              'silencieusement ce qui déborde.',
          'Oublier END-STRING ou le point final.',
        ],
        exercisePrompt:
            'Assemblez "MARIE" (prénom, PIC X(10)) et "LEROI" (nom, PIC '
            'X(10)) en un nom complet « MARIE LEROI » et affichez-le.',
        hint:
            'Utilisez STRING PRENOM DELIMITED BY SPACE, puis un espace '
            'DELIMITED BY SIZE, puis NOM DELIMITED BY SPACE, INTO '
            'NOM-COMPLET.',
        solution:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. NOM-COMPLET.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 PRENOM PIC X(10) VALUE "MARIE".\n'
            '01 NOM PIC X(10) VALUE "LEROI".\n'
            '01 NOM-COMPLET PIC X(11).\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    STRING PRENOM DELIMITED BY SPACE\n'
            '           " " DELIMITED BY SIZE\n'
            '           NOM DELIMITED BY SPACE\n'
            '        INTO NOM-COMPLET\n'
            '    END-STRING.\n'
            '    DISPLAY NOM-COMPLET.\n'
            '    STOP RUN.',
        summary:
            'STRING assemble plusieurs textes avec DELIMITED BY (SIZE ou '
            'SPACE) dans une destination INTO. La destination doit être '
            'assez grande.',
      ),
      Lesson(
        id: 'level8.lesson2',
        title: 'UNSTRING',
        objectives: <String>[
          'Découper un texte en plusieurs morceaux avec UNSTRING',
          'Utiliser DELIMITED BY pour repérer les séparateurs',
          'Lire les morceaux dans plusieurs champs',
        ],
        explanation:
            '**UNSTRING** fait l\'inverse de STRING : il **découpe** un '
            'texte selon un séparateur et range chaque morceau dans un '
            'champ.\n'
            'Exemple : "LEA,DURAND,34" séparé par des virgules donne trois '
            'morceaux. Chaque morceau est versé dans la destination '
            'correspondante, dans l\'ordre.\n'
            'Le séparateur lui-même n\'est jamais recopié. On ferme la '
            'structure par **END-UNSTRING**. C\'est l\'outil idéal pour '
            'lire des fichiers dont les champs sont séparés par des '
            'virgules (CSV) ou des points-virgules.',
        analogy:
            'UNSTRING, c\'est le découpeur de saucisson : vous posez le '
            'bâton (le texte) et vous coupez à chaque marque (le '
            'séparateur). Chaque tranche retombe dans son propre bac '
            '(INTO).',
        syntax:
            '```\n'
            'UNSTRING texte DELIMITED BY ","\n'
            '    INTO champ-1\n'
            '         champ-2\n'
            '         champ-3\n'
            'END-UNSTRING\n'
            '```',
        example:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. DECOUPE.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 TEXTE PIC X(30) VALUE "LEA,DURAND,34".\n'
            '01 PRENOM PIC X(3).\n'
            '01 NOM PIC X(6).\n'
            '01 AGE PIC X(2).\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    UNSTRING TEXTE DELIMITED BY ","\n'
            '        INTO PRENOM\n'
            '             NOM\n'
            '             AGE\n'
            '    END-UNSTRING.\n'
            '    DISPLAY "Prénom : " PRENOM.\n'
            '    DISPLAY "Nom : " NOM.\n'
            '    DISPLAY "Âge : " AGE.\n'
            '    STOP RUN.',
        lineByLine:
            '**01 TEXTE PIC X(30) VALUE "LEA,DURAND,34".** le texte à '
            'découper.\n'
            '**UNSTRING TEXTE DELIMITED BY ","** : on coupe à chaque '
            'virgule.\n'
            '**INTO PRENOM** reçoit le premier morceau : LEA.\n'
            '**NOM** reçoit le deuxième morceau : DURAND.\n'
            '**AGE** reçoit le troisième morceau : 34.\n'
            '**END-UNSTRING.** termine le découpage.\n'
            '**DISPLAY "Prénom : " PRENOM.** affiche le premier champ.',
        expectedOutput:
            'Prénom : LEA\n'
            'Nom : DURAND\n'
            'Âge : 34\n'
            '(les virgules ne sont pas recopiées dans les champs).',
        commonErrors: <String>[
          'Oublier un champ INTO : le morceau correspondant serait perdu.',
          'Créer une destination trop petite : le morceau est tronqué.',
          'Croire que le séparateur est recopié : DELIMITED BY exclut le '
              'séparateur du résultat.',
        ],
        exercisePrompt:
            'Découpez "MARTIN;LEA;30" avec UNSTRING DELIMITED BY ";" dans '
            'trois champs NOM, PRENOM et AGE, puis affichez-les.',
        hint:
            'Le séparateur est le point-virgule. Déclarez trois champs de '
            'la bonne taille : NOM PIC X(6), PRENOM PIC X(3), AGE PIC X(2).',
        solution:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. DECOUPE.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 TEXTE PIC X(30) VALUE "MARTIN;LEA;30".\n'
            '01 NOM PIC X(6).\n'
            '01 PRENOM PIC X(3).\n'
            '01 AGE PIC X(2).\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    UNSTRING TEXTE DELIMITED BY ";"\n'
            '        INTO NOM\n'
            '             PRENOM\n'
            '             AGE\n'
            '    END-UNSTRING.\n'
            '    DISPLAY "Nom : " NOM.\n'
            '    DISPLAY "Prénom : " PRENOM.\n'
            '    DISPLAY "Âge : " AGE.\n'
            '    STOP RUN.',
        summary:
            'UNSTRING découpe un texte selon un séparateur (DELIMITED BY) '
            'et range les morceaux dans plusieurs champs (INTO). Le '
            'séparateur est exclu du résultat.',
      ),
      Lesson(
        id: 'level8.lesson3',
        title: 'INSPECT',
        objectives: <String>[
          'Compter les occurrences d\'un caractère avec TALLYING',
          'Remplacer des caractères avec REPLACING',
          'Modifier une chaîne sans la réécrire',
        ],
        explanation:
            '**INSPECT** analyse un champ de texte sans le recopier :\n'
            '- **TALLYING** compte les occurrences : `INSPECT TEXTE '
            'TALLYING N FOR ALL "A"` compte tous les A.\n'
            '- **REPLACING** remplace : `INSPECT TEXTE REPLACING ALL "A" '
            'BY "O"` remplace chaque A par un O.\n'
            'On peut préciser FOR LEADING (au début), FOR TRAILING (à la '
            'fin) ou ALL (partout). Le champ est modifié en place : pas '
            'besoin de le recopier ailleurs.',
        analogy:
            'INSPECT, c\'est l\'inspecteur qui passe en revue une chaîne de '
            'production : il peut compter les pièces défectueuses '
            '(TALLYING) ou les remplacer par des pièces neuves (REPLACING), '
            'sans jamais déplacer toute la chaîne.',
        syntax:
            '```\n'
            'INSPECT TEXTE TALLYING N FOR ALL "A".\n'
            '\n'
            'INSPECT TEXTE REPLACING ALL "A" BY "O".\n'
            '```',
        example:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. INSPECT.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 TEXTE PIC X(13) VALUE "BANANE ANANAS".\n'
            '01 COMPTEUR PIC 9 VALUE 0.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    INSPECT TEXTE TALLYING COMPTEUR FOR ALL "A".\n'
            '    DISPLAY "Nombre de A : " COMPTEUR.\n'
            '    INSPECT TEXTE REPLACING ALL "A" BY "O".\n'
            '    DISPLAY "Texte modifié : " TEXTE.\n'
            '    STOP RUN.',
        lineByLine:
            '**01 TEXTE PIC X(13) VALUE "BANANE ANANAS".** le texte à '
            'analyser (13 caractères, espace compris).\n'
            '**01 COMPTEUR PIC 9 VALUE 0.** le compteur d\'occurrences.\n'
            '**INSPECT TEXTE TALLYING COMPTEUR FOR ALL "A".** compte les '
            'A : il y en a 5.\n'
            '**DISPLAY "Nombre de A : " COMPTEUR.** affiche 5.\n'
            '**INSPECT TEXTE REPLACING ALL "A" BY "O".** remplace chaque A '
            'par un O.\n'
            '**DISPLAY "Texte modifié : " TEXTE.** affiche BONONE ONONOS.',
        expectedOutput:
            'Nombre de A : 5\n'
            'Texte modifié : BONONE ONONOS\n'
            '(BANANE ANANAS après remplacement des A par des O).',
        commonErrors: <String>[
          'Oublier TALLYING (ou REPLACING) : INSPECT doit savoir si on '
              'compte ou si on remplace.',
          'Utiliser un compteur trop petit pour le nombre d\'occurrences.',
          'Confondre ALL et LEADING : ALL remplace partout, LEADING '
              'seulement au début.',
        ],
        exercisePrompt:
            'Comptez les « E » dans le mot "EXEMPLE", affichez le compte, '
            'puis remplacez tous les « E » par des « A » et affichez le '
            'nouveau mot.',
        hint:
            '"EXEMPLE" contient trois E. Ensuite `INSPECT MOT REPLACING '
            'ALL "E" BY "A"` donne "AXAMPLA".',
        solution:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. INSPECT.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 MOT PIC X(7) VALUE "EXEMPLE".\n'
            '01 COMPTEUR PIC 9 VALUE 0.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    INSPECT MOT TALLYING COMPTEUR FOR ALL "E".\n'
            '    DISPLAY "Nombre de E : " COMPTEUR.\n'
            '    INSPECT MOT REPLACING ALL "E" BY "A".\n'
            '    DISPLAY "Mot modifié : " MOT.\n'
            '    STOP RUN.',
        summary:
            'INSPECT compte (TALLYING) ou remplace (REPLACING) des '
            'caractères dans un texte, sans le recopier. ALL agit partout, '
            'LEADING seulement au début.',
      ),
      Lesson(
        id: 'level8.lesson4',
        title: 'Manipulation de texte',
        objectives: <String>[
          'Supprimer les espaces de fin avec FUNCTION TRIM',
          'Mettre un texte en majuscules ou minuscules',
          'Combiner les fonctions sur une même chaîne',
        ],
        explanation:
            'Les champs alphanumériques COBOL sont remplis d\'espaces à '
            'droite : un `PIC X(10)` contenant "LEA" contient en réalité '
            '"LEA" suivi de 7 espaces. Pour afficher ou assembler '
            'proprement, on dispose de fonctions intrinsèques :\n'
            '- **FUNCTION TRIM(champ)** supprime les espaces de début et '
            'de fin.\n'
            '- **FUNCTION TRIM(champ LEADING)** ou **TRAILING** ne supprime '
            'qu\'un côté.\n'
            '- **FUNCTION UPPER-CASE(champ)** met en majuscules.\n'
            '- **FUNCTION LOWER-CASE(champ)** met en minuscules.\n'
            'Ces fonctions ne modifient pas le champ : elles renvoient une '
            'valeur calculée, qu\'on affiche ou qu\'on range avec MOVE.',
        analogy:
            'TRIM, c\'est l\'élagage du jardinier : il coupe les branches '
            'qui dépassent (les espaces) pour ne garder que l\'essentiel. '
            'UPPER-CASE et LOWER-CASE sont les deux uniformes du texte : '
            'tout le monde porte le même.',
        syntax:
            '```\n'
            'FUNCTION TRIM(champ)\n'
            'FUNCTION TRIM(champ LEADING)\n'
            'FUNCTION TRIM(champ TRAILING)\n'
            'FUNCTION UPPER-CASE(champ)\n'
            'FUNCTION LOWER-CASE(champ)\n'
            '```',
        example:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. TEXTE.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 PRENOM PIC X(7) VALUE "  Lea  ".\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    DISPLAY "[" PRENOM "]".\n'
            '    DISPLAY "[" FUNCTION TRIM(PRENOM) "]".\n'
            '    DISPLAY "[" FUNCTION UPPER-CASE(PRENOM) "]".\n'
            '    DISPLAY "[" FUNCTION LOWER-CASE(PRENOM) "]".\n'
            '    STOP RUN.',
        lineByLine:
            '**01 PRENOM PIC X(7) VALUE "  Lea  ".** le champ contient des '
            'espaces de chaque côté.\n'
            '**DISPLAY "[" PRENOM "]".** montre le champ brut, avec ses '
            'espaces.\n'
            '**DISPLAY "[" FUNCTION TRIM(PRENOM) "]".** les espaces de '
            'début et de fin sont supprimés.\n'
            '**FUNCTION UPPER-CASE(PRENOM)** met la valeur en majuscules.\n'
            '**FUNCTION LOWER-CASE(PRENOM)** la met en minuscules.',
        expectedOutput:
            '[  Lea  ]\n'
            '[Lea]\n'
            '[  LEA  ]\n'
            '[  lea  ]\n'
            '(UPPER-CASE et LOWER-CASE n\'enlèvent pas les espaces : on '
            'combine avec TRIM si besoin).',
        commonErrors: <String>[
          'Croire que UPPER-CASE modifie le champ : il faut `MOVE FUNCTION '
              'UPPER-CASE(NOM) TO NOM` pour enregistrer le résultat.',
          'Oublier les parenthèses autour de l\'argument : `FUNCTION TRIM '
              'NOM` est invalide.',
          'Confondre TRIM (espaces) et UPPER-CASE (casse) : ce sont deux '
              'opérations différentes.',
        ],
        exercisePrompt:
            'Affichez le prénom "  Lea  " (PIC X(7)) en majuscules et sans '
            'espaces, entouré de crochets.',
        hint:
            'Combinez les fonctions : `FUNCTION UPPER-CASE(FUNCTION '
            'TRIM(PRENOM))`.',
        solution:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. TEXTE.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 PRENOM PIC X(7) VALUE "  Lea  ".\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    DISPLAY "[" FUNCTION UPPER-CASE(FUNCTION TRIM(PRENOM)) '
            '"]".\n'
            '    STOP RUN.',
        summary:
            'FUNCTION TRIM enlève les espaces, UPPER-CASE et LOWER-CASE '
            'changent la casse. Ces fonctions ne modifient pas le champ '
            'd\'origine : on affiche ou on range leur résultat.',
      ),
      Lesson(
        id: 'level8.lesson5',
        title: 'Comparer des chaînes',
        objectives: <String>[
          'Comparer des chaînes exactement avec =, > et <',
          'Vérifier qu\'un champ est vide avec SPACES',
          'Comprendre la casse et les espaces dans les comparaisons',
        ],
        explanation:
            'Comparer des chaînes en COBOL suit des règles précises :\n'
            '- La comparaison est **sensible à la casse** : "MARTIN" et '
            '"martin" sont différents.\n'
            '- Quand une chaîne est plus courte que l\'autre, elle est '
            'complétée par des espaces avant la comparaison : un champ PIC '
            'X(10) contenant "MARTIN" vaut bien "MARTIN".\n'
            '- L\'ordre est alphabétique selon la table des caractères : '
            '"APPLE" < "BANANA", et un texte préfixe est plus petit que le '
            'texte complet ("APP" < "APPLE").\n'
            '- **SPACES** (ou ZEROS, LOW-VALUES...) est une constante '
            'figurative : `IF NOM = SPACES` teste si le champ est '
            'entièrement vide.\n'
            'Le test le plus robuste pour un champ saisi est souvent '
            '`IF NOM = SPACES` ou `IF NOM NOT = SPACES`.',
        analogy:
            'Comparer des chaînes, c\'est ranger des étiquettes dans un '
            'classeur : on compare lettre à lettre, en partant de la '
            'gauche, et une étiquette avec une lettre en trop est classée '
            'après. Une étiquette toute blanche, elle, est mise à part : '
            'c\'est SPACES.',
        syntax:
            '```\n'
            'IF champ = "TEXTE" ...\n'
            'IF champ > "TEXTE" ...\n'
            'IF champ < "TEXTE" ...\n'
            'IF champ = SPACES ...\n'
            'IF champ NOT = SPACES ...\n'
            '```',
        example:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. COMPARER.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 MOT PIC X(6) VALUE "BANANA".\n'
            '01 VIDE PIC X(6) VALUE SPACES.\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    IF MOT = "BANANA"\n'
            '        DISPLAY "Égalité exacte"\n'
            '    END-IF.\n'
            '\n'
            '    IF MOT > "ANANAS"\n'
            '        DISPLAY "BANANA est plus grand qu\'ANANAS"\n'
            '    END-IF.\n'
            '\n'
            '    IF VIDE = SPACES\n'
            '        DISPLAY "Le champ est vide"\n'
            '    END-IF.\n'
            '\n'
            '    IF MOT NOT = SPACES\n'
            '        DISPLAY "Le champ MOT contient du texte"\n'
            '    END-IF.\n'
            '    STOP RUN.',
        lineByLine:
            '**01 MOT PIC X(6) VALUE "BANANA".** un mot à comparer.\n'
            '**01 VIDE PIC X(6) VALUE SPACES.** un champ volontairement '
            'vide.\n'
            '**IF MOT = "BANANA"** teste l\'égalité exacte.\n'
            '**IF MOT > "ANANAS"** compare l\'ordre alphabétique : BANANA '
            'est plus grand, car B vient après A.\n'
            '**IF VIDE = SPACES** vérifie que le champ est entièrement '
            'vide.\n'
            '**IF MOT NOT = SPACES** vérifie que MOT contient quelque '
            'chose.',
        expectedOutput:
            'Égalité exacte\n'
            'BANANA est plus grand qu\'ANANAS\n'
            'Le champ est vide\n'
            'Le champ MOT contient du texte\n',
        commonErrors: <String>[
          'Oublier que la comparaison est sensible à la casse : "BANANA" '
              'est différent de "banana".',
          'Croire qu\'un champ PIC X rempli partiellement est vide : seul '
              '`= SPACES` détecte le vide complet.',
          'Confondre la comparaison de chaînes et celle de nombres : pour '
              'un champ texte, on compare l\'ordre alphabétique, pas une '
              'valeur numérique.',
        ],
        exercisePrompt:
            'Écrivez un programme qui affiche « Le champ est vide » si le '
            'champ SAISIE (PIC X(6) VALUE SPACES) est vide, « Champ rempli » '
            'sinon. Vérifiez aussi que "ABC" est plus petit que "ABD".',
        hint:
            'Utilisez `IF SAISIE = SPACES` et comparez deux variables avec '
            '`<`.',
        solution:
            'IDENTIFICATION DIVISION.\n'
            'PROGRAM-ID. COMPARER.\n'
            '\n'
            'DATA DIVISION.\n'
            'WORKING-STORAGE SECTION.\n'
            '01 SAISIE PIC X(6) VALUE SPACES.\n'
            '01 MOT-1 PIC X(3) VALUE "ABC".\n'
            '01 MOT-2 PIC X(3) VALUE "ABD".\n'
            '\n'
            'PROCEDURE DIVISION.\n'
            '    IF SAISIE = SPACES\n'
            '        DISPLAY "Le champ est vide"\n'
            '    ELSE\n'
            '        DISPLAY "Champ rempli"\n'
            '    END-IF.\n'
            '\n'
            '    IF MOT-1 < MOT-2\n'
            '        DISPLAY "ABC est plus petit que ABD"\n'
            '    END-IF.\n'
            '    STOP RUN.',
        summary:
            'Comparer des chaînes demande de penser à la casse, aux '
            'espaces et à l\'ordre alphabétique. `= SPACES` détecte les '
            'champs vides.',
      ),
    ],
  ),
];
