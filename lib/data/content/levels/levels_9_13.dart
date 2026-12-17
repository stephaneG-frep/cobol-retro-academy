import '../../../core/models/models.dart';

/// Niveaux 9 à 13 — Fichiers, COBOL professionnel, batch, mainframe, expertise.
///
/// Ce fichier couvre les dernières étapes du parcours : la manipulation des
/// fichiers (niveau 9), les programmes modulaires et les COPY (niveau 10),
/// les traitements batch d'entreprise (niveau 11), l'écosystème mainframe
/// IBM Z (niveau 12) et enfin l'expertise avancée (niveau 13).
const List<Level> levelsGroup9_13 = <Level>[
  Level(
    id: 'level9',
    number: 9,
    title: 'Les fichiers',
    subtitle: 'Lire et écrire des fichiers',
    description:
        "Apprenez à lire et à écrire des fichiers avec COBOL : déclarer un "
        "fichier, décrire ses enregistrements, l'ouvrir, le lire, l'écrire et "
        "gérer les erreurs de manipulation.",
    lessons: <Lesson>[
      Lesson(
        id: 'level9.lesson1',
        title: 'Fichiers : principes',
        objectives: <String>[
          'Comprendre pourquoi les fichiers sont essentiels en COBOL',
          'Distinguer un fichier de ses enregistrements',
          'Savoir qu\u2019un fichier doit être déclaré, ouvert puis fermé',
        ],
        explanation:
            "En gestion, les données doivent survivre à la fin du programme : "
            "c'est le rôle des **fichiers**. Un fichier est une collection "
            "d'enregistrements rangés sur le disque. Un **enregistrement** est "
            "une unité de données qui décrit une chose concrète : un client, une "
            "facture, un mouvement bancaire.\n"
            "COBOL manipule les fichiers en trois temps : on **ouvre** le "
            "fichier (OPEN), on **lit ou écrit** des enregistrements (READ, "
            "WRITE, REWRITE), puis on **ferme** le fichier (CLOSE). La gestion "
            "des fichiers a été l'une des grandes forces de COBOL dès sa "
            "création : presque toutes les applications de gestion reposent "
            "sur elle.",
        analogy:
            "Un fichier, c'est un classeur de fiches cartonnées. Chaque fiche "
            "est un enregistrement : un nom, un code, un montant. Pour consulter "
            "le classeur, il faut l'ouvrir ; pour le ranger, il faut le fermer. "
            "Un programme COBOL qui oublie de fermer un fichier, c'est un "
            "classeur qu'on laisse grand ouvert dans le couloir.",
        syntax:
            "Schéma général d'un programme manipulant un fichier :\n"
            "```\n"
            "ENVIRONMENT DIVISION.\n"
            "INPUT-OUTPUT SECTION.\n"
            "FILE-CONTROL.\n"
            "    SELECT FICHIER\n"
            "        ASSIGN TO \"fichier.txt\"\n"
            "        ORGANIZATION IS LINE SEQUENTIAL.\n"
            "DATA DIVISION.\n"
            "FILE SECTION.\n"
            "FD FICHIER.\n"
            "01 ENREG PIC X(30).\n"
            "PROCEDURE DIVISION.\n"
            "    OPEN OUTPUT FICHIER.\n"
            "    WRITE ENREG.\n"
            "    CLOSE FICHIER.\n"
            "    STOP RUN.\n"
            "```",
        example:
            "IDENTIFICATION DIVISION.\n"
            "PROGRAM-ID. CREER-FICHIER.\n"
            "ENVIRONMENT DIVISION.\n"
            "INPUT-OUTPUT SECTION.\n"
            "FILE-CONTROL.\n"
            "    SELECT FICHIER-TEST\n"
            "        ASSIGN TO \"test.txt\"\n"
            "        ORGANIZATION IS LINE SEQUENTIAL.\n"
            "DATA DIVISION.\n"
            "FILE SECTION.\n"
            "FD FICHIER-TEST.\n"
            "01 ENREG-TEST PIC X(30).\n"
            "PROCEDURE DIVISION.\n"
            "    OPEN OUTPUT FICHIER-TEST.\n"
            "    MOVE \"Premiere ligne\" TO ENREG-TEST.\n"
            "    WRITE ENREG-TEST.\n"
            "    CLOSE FICHIER-TEST.\n"
            "    DISPLAY \"Fichier cree avec succes\".\n"
            "    STOP RUN.",
        lineByLine:
            "**ENVIRONMENT DIVISION. / INPUT-OUTPUT SECTION. / FILE-CONTROL.** : "
            "on relie le nom COBOL du fichier (FICHIER-TEST) à un vrai fichier "
            "disque (\"test.txt\") avec SELECT et ASSIGN.\n"
            "**DATA DIVISION. / FILE SECTION. / FD FICHIER-TEST.** : on décrit la "
            "structure des enregistrements du fichier.\n"
            "**OPEN OUTPUT FICHIER-TEST.** : on crée ou vide le fichier pour "
            "écrire dedans.\n"
            "**MOVE \"Premiere ligne\" TO ENREG-TEST.** : on prépare le contenu de "
            "l'enregistrement.\n"
            "**WRITE ENREG-TEST.** : on ajoute l'enregistrement dans le fichier.\n"
            "**CLOSE FICHIER-TEST.** : on libère le fichier proprement.",
        expectedOutput:
            "Le programme affiche `Fichier cree avec succes` et le fichier "
            "test.txt contient la ligne `Premiere ligne`.",
        commonErrors: <String>[
          "Oublier d'ouvrir le fichier avant de lire ou écrire.",
          "Oublier de fermer le fichier : les données peuvent ne pas être "
              "sauvées correctement.",
          "Confondre le nom COBOL (FICHIER-TEST) et le nom disque (test.txt).",
        ],
        exercisePrompt:
            "Modifiez le programme pour écrire trois enregistrements : "
            "\"Ligne un\", \"Ligne deux\" et \"Ligne trois\". Compilez et "
            "exécutez, puis vérifiez le contenu du fichier.",
        hint: "Faites trois MOVE et trois WRITE successifs avant le CLOSE.",
        solution:
            "IDENTIFICATION DIVISION.\n"
            "PROGRAM-ID. TROIS-LIGNES.\n"
            "ENVIRONMENT DIVISION.\n"
            "INPUT-OUTPUT SECTION.\n"
            "FILE-CONTROL.\n"
            "    SELECT FICHIER-TEST\n"
            "        ASSIGN TO \"test.txt\"\n"
            "        ORGANIZATION IS LINE SEQUENTIAL.\n"
            "DATA DIVISION.\n"
            "FILE SECTION.\n"
            "FD FICHIER-TEST.\n"
            "01 ENREG-TEST PIC X(30).\n"
            "PROCEDURE DIVISION.\n"
            "    OPEN OUTPUT FICHIER-TEST.\n"
            "    MOVE \"Ligne un\"    TO ENREG-TEST.\n"
            "    WRITE ENREG-TEST.\n"
            "    MOVE \"Ligne deux\"  TO ENREG-TEST.\n"
            "    WRITE ENREG-TEST.\n"
            "    MOVE \"Ligne trois\" TO ENREG-TEST.\n"
            "    WRITE ENREG-TEST.\n"
            "    CLOSE FICHIER-TEST.\n"
            "    STOP RUN.",
        summary:
            "Un fichier regroupe des enregistrements sur le disque. Le cycle "
            "de vie est toujours le même : OPEN, manipulation (READ/WRITE), "
            "CLOSE. Chaque enregistrement est décrit par une structure de "
            "niveau 01 dans la FILE SECTION.",
      ),
      Lesson(
        id: 'level9.lesson2',
        title: 'FILE SECTION et SELECT',
        objectives: <String>[
          'Savoir où se déclare un fichier (ENVIRONMENT puis DATA)',
          'Écrire une instruction SELECT avec ASSIGN TO',
          'Comprendre le rôle de la FILE SECTION',
        ],
        explanation:
            "Un fichier se déclare en deux endroits complémentaires.\n"
            "D'abord dans **ENVIRONMENT DIVISION**, section INPUT-OUTPUT, avec "
            "**SELECT** : on donne un nom interne au fichier et on le relie au "
            "fichier disque via **ASSIGN TO**. C'est là aussi qu'on indique "
            "l'organisation (LINE SEQUENTIAL pour des fichiers texte, "
            "SEQUENTIAL ou INDEXED pour d'autres structures).\n"
            "Ensuite dans **DATA DIVISION**, section **FILE SECTION**, avec "
            "**FD** (File Description) : on décrit le format exact de chaque "
            "enregistrement du fichier, champ par champ.",
        analogy:
            "SELECT, c'est réserver une étagère dans le local d'archives et "
            "coller une étiquette (ASSIGN TO \"clients.txt\"). La FILE SECTION, "
            "c'est décider comment sont rangées les dossiers sur cette étagère : "
            "d'abord le numéro, ensuite le nom. L'étiquette et le plan de "
            "rangement sont deux documents différents, tous deux nécessaires.",
        syntax:
            "Déclaration complète d'un fichier :\n"
            "```\n"
            "ENVIRONMENT DIVISION.\n"
            "INPUT-OUTPUT SECTION.\n"
            "FILE-CONTROL.\n"
            "    SELECT FICHIER-CLIENTS\n"
            "        ASSIGN TO \"clients.txt\"\n"
            "        ORGANIZATION IS LINE SEQUENTIAL.\n"
            "DATA DIVISION.\n"
            "FILE SECTION.\n"
            "FD FICHIER-CLIENTS.\n"
            "01 ENREG-CLIENT.\n"
            "    05 CODE-CLIENT    PIC 9(5).\n"
            "    05 NOM-CLIENT     PIC X(20).\n"
            "```",
        example:
            "IDENTIFICATION DIVISION.\n"
            "PROGRAM-ID. CREER-CLIENT.\n"
            "ENVIRONMENT DIVISION.\n"
            "INPUT-OUTPUT SECTION.\n"
            "FILE-CONTROL.\n"
            "    SELECT FICHIER-CLIENTS\n"
            "        ASSIGN TO \"clients.txt\"\n"
            "        ORGANIZATION IS LINE SEQUENTIAL.\n"
            "DATA DIVISION.\n"
            "FILE SECTION.\n"
            "FD FICHIER-CLIENTS.\n"
            "01 ENREG-CLIENT.\n"
            "    05 CODE-CLIENT    PIC 9(5).\n"
            "    05 NOM-CLIENT     PIC X(20).\n"
            "PROCEDURE DIVISION.\n"
            "    OPEN OUTPUT FICHIER-CLIENTS.\n"
            "    MOVE 00001 TO CODE-CLIENT.\n"
            "    MOVE \"DUPONT\" TO NOM-CLIENT.\n"
            "    WRITE ENREG-CLIENT.\n"
            "    CLOSE FICHIER-CLIENTS.\n"
            "    DISPLAY \"Client enregistre\".\n"
            "    STOP RUN.",
        lineByLine:
            "**SELECT FICHIER-CLIENTS ASSIGN TO \"clients.txt\"** : le programme "
            "s'occupera du fichier disque clients.txt sous le nom COBOL "
            "FICHIER-CLIENTS.\n"
            "**ORGANIZATION IS LINE SEQUENTIAL** : chaque enregistrement "
            "correspond à une ligne du fichier texte.\n"
            "**FD FICHIER-CLIENTS.** : ouvre la description du fichier.\n"
            "**01 ENREG-CLIENT.** : définit un enregistrement, décomposé en "
            "deux champs (niveau 05).\n"
            "**PIC 9(5)** : cinq chiffres pour le code. **PIC X(20)** : vingt "
            "caractères pour le nom.\n"
            "**WRITE ENREG-CLIENT.** : écrit l'enregistrement en une ligne.",
        expectedOutput:
            "Le fichier clients.txt contient la ligne `00001DUPONT` (le code "
            "sur 5 positions suivi du nom sur 20 positions).",
        commonErrors: <String>[
          "Mettre SELECT dans DATA DIVISION au lieu de ENVIRONMENT DIVISION.",
          "Oublier la FILE SECTION : le compilateur ne connaît pas "
              "l'enregistrement.",
          "Faire une faute de frappe entre le nom du SELECT et le nom du FD : "
              "ils doivent être identiques.",
        ],
        exercisePrompt:
            "Écrivez un programme qui crée le fichier produits.txt contenant "
            "un enregistrement avec un code produit (PIC 9(4)) et un libellé "
            "(PIC X(25)).",
        hint:
            "Déclarez le fichier avec SELECT, décrivez-le avec FD et un "
            "niveau 01 contenant deux champs de niveau 05.",
        solution:
            "IDENTIFICATION DIVISION.\n"
            "PROGRAM-ID. CREER-PRODUIT.\n"
            "ENVIRONMENT DIVISION.\n"
            "INPUT-OUTPUT SECTION.\n"
            "FILE-CONTROL.\n"
            "    SELECT FICHIER-PRODUITS\n"
            "        ASSIGN TO \"produits.txt\"\n"
            "        ORGANIZATION IS LINE SEQUENTIAL.\n"
            "DATA DIVISION.\n"
            "FILE SECTION.\n"
            "FD FICHIER-PRODUITS.\n"
            "01 ENREG-PRODUIT.\n"
            "    05 CODE-PRODUIT    PIC 9(4).\n"
            "    05 LIBELLE-PRODUIT PIC X(25).\n"
            "PROCEDURE DIVISION.\n"
            "    OPEN OUTPUT FICHIER-PRODUITS.\n"
            "    MOVE 1042 TO CODE-PRODUIT.\n"
            "    MOVE \"CAFE MOULU 250G\" TO LIBELLE-PRODUIT.\n"
            "    WRITE ENREG-PRODUIT.\n"
            "    CLOSE FICHIER-PRODUITS.\n"
            "    STOP RUN.",
        summary:
            "Le fichier est déclaré avec SELECT + ASSIGN TO dans "
            "ENVIRONMENT DIVISION, et son contenu est décrit avec FD et des "
            "niveaux 01/05 dans DATA DIVISION. Les deux noms doivent "
            "correspondre exactement.",
      ),
      Lesson(
        id: 'level9.lesson3',
        title: 'FD — la description d\u2019enregistrement',
        objectives: <String>[
          'Comprendre le rôle du FD',
          'Savoir construire des enregistrements à plusieurs niveaux',
          'Additionner correctement la longueur des champs',
        ],
        explanation:
            "Le **FD** (File Description) introduit la description des "
            "enregistrements d'un fichier dans la FILE SECTION. Il est suivi "
            "d'un ou plusieurs **niveaux 01**, qui représentent un "
            "enregistrement complet. Un niveau 01 peut être découpé en champs "
            "de niveaux 05, 10, 15... pour représenter la structure réelle des "
            "données.\n"
            "La longueur de l'enregistrement est la somme des longueurs de ses "
            "champs. Pour un fichier LINE SEQUENTIAL, chaque enregistrement "
            "occupe une ligne ; pour un fichier SEQUENTIAL, les enregistrements "
            "se succèdent sans séparateur et seuls les PIC déterminent où "
            "commence chaque champ.",
        analogy:
            "Le FD est le formulaire officiel de l'administration : le niveau "
            "01 est le formulaire complet, les niveaux 05 sont les cases à "
            "remplir. L'ordre des cases et leur taille sont fixés à l'avance, "
            "et tout le monde s'y tient pour que le fichier soit lisible.",
        syntax:
            "Structure d'un FD :\n"
            "```\n"
            "DATA DIVISION.\n"
            "FILE SECTION.\n"
            "FD NOM-DU-FICHIER.\n"
            "01 ENREGISTREMENT.\n"
            "    05 CHAMP1      PIC 9(4).\n"
            "    05 CHAMP2      PIC X(20).\n"
            "    05 SOUS-GROUPE.\n"
            "        10 CHAMP3  PIC 9(3)V99.\n"
            "```",
        example:
            "IDENTIFICATION DIVISION.\n"
            "PROGRAM-ID. LIRE-ELEVE.\n"
            "ENVIRONMENT DIVISION.\n"
            "INPUT-OUTPUT SECTION.\n"
            "FILE-CONTROL.\n"
            "    SELECT FICHIER-ELEVES\n"
            "        ASSIGN TO \"eleves.txt\"\n"
            "        ORGANIZATION IS LINE SEQUENTIAL.\n"
            "DATA DIVISION.\n"
            "FILE SECTION.\n"
            "FD FICHIER-ELEVES.\n"
            "01 ENREG-ELEVE.\n"
            "    05 NUMERO-ELEVE   PIC 9(4).\n"
            "    05 NOM-ELEVE      PIC X(20).\n"
            "    05 PRENOM-ELEVE   PIC X(15).\n"
            "    05 MOYENNE-ELEVE  PIC 9V99.\n"
            "PROCEDURE DIVISION.\n"
            "    OPEN INPUT FICHIER-ELEVES.\n"
            "    READ FICHIER-ELEVES\n"
            "        AT END DISPLAY \"Fichier vide\"\n"
            "    END-READ.\n"
            "    DISPLAY NOM-ELEVE \" \" PRENOM-ELEVE.\n"
            "    CLOSE FICHIER-ELEVES.\n"
            "    STOP RUN.",
        lineByLine:
            "**FD FICHIER-ELEVES.** : introduit la description du fichier "
            "eleves.txt.\n"
            "**01 ENREG-ELEVE.** : décrit un enregistrement complet.\n"
            "**05 NUMERO-ELEVE PIC 9(4).** : quatre chiffres pour le numéro.\n"
            "**05 NOM-ELEVE PIC X(20). / 05 PRENOM-ELEVE PIC X(15).** : le nom "
            "sur 20 caractères puis le prénom sur 15.\n"
            "**05 MOYENNE-ELEVE PIC 9V99.** : une moyenne à trois chiffres "
            "avec virgule implicite (exemple : 14,50).\n"
            "**READ ... AT END** : lit le premier enregistrement ou signale "
            "un fichier vide.",
        expectedOutput:
            "Si eleves.txt contient un enregistrement valide, le programme "
            "affiche le nom et le prénom de l'élève, par exemple `MARTIN  "
            "ALICE`.",
        commonErrors: <String>[
          "Oublier le niveau 01 et écrire les champs directement sous le FD.",
          "Choisir une longueur de champ trop petite : les données sont "
              "tronquées.",
          "Confondre PIC 9 (numérique) et PIC X (texte) pour des codes qui "
              "contiennent des lettres.",
        ],
        exercisePrompt:
            "Déclarez l'enregistrement d'un article avec quatre champs : "
            "référence (X(8)), désignation (X(30)), quantité (9(4)) et prix "
            "unitaire (9(3)V99). Écrivez un programme qui crée le fichier "
            "articles.txt.",
        hint:
            "Chaque champ est une ligne de niveau 05 ; additionnez les "
            "longueurs pour vérifier votre enregistrement (8 + 30 + 4 + 5 = "
            "47 caractères).",
        solution:
            "IDENTIFICATION DIVISION.\n"
            "PROGRAM-ID. CREER-ARTICLE.\n"
            "ENVIRONMENT DIVISION.\n"
            "INPUT-OUTPUT SECTION.\n"
            "FILE-CONTROL.\n"
            "    SELECT FICHIER-ARTICLES\n"
            "        ASSIGN TO \"articles.txt\"\n"
            "        ORGANIZATION IS LINE SEQUENTIAL.\n"
            "DATA DIVISION.\n"
            "FILE SECTION.\n"
            "FD FICHIER-ARTICLES.\n"
            "01 ENREG-ARTICLE.\n"
            "    05 REF-ARTICLE      PIC X(8).\n"
            "    05 DESIGNATION-ART  PIC X(30).\n"
            "    05 QUANTITE-ART     PIC 9(4).\n"
            "    05 PRIX-ART         PIC 9(3)V99.\n"
            "PROCEDURE DIVISION.\n"
            "    OPEN OUTPUT FICHIER-ARTICLES.\n"
            "    MOVE \"CAF02514\" TO REF-ARTICLE.\n"
            "    MOVE \"CAFE COLOMBIE 1KG\" TO DESIGNATION-ART.\n"
            "    MOVE 0012 TO QUANTITE-ART.\n"
            "    MOVE 835 TO PRIX-ART.\n"
            "    WRITE ENREG-ARTICLE.\n"
            "    CLOSE FICHIER-ARTICLES.\n"
            "    DISPLAY \"Article cree\".\n"
            "    STOP RUN.",
        summary:
            "Le FD décrit l'enregistrement du fichier. Un niveau 01 est "
            "découpé en champs de niveaux inférieurs ; la somme de leurs "
            "longueurs donne la longueur totale de l'enregistrement.",
      ),
      Lesson(
        id: 'level9.lesson4',
        title: 'OPEN et CLOSE',
        objectives: <String>[
          'Choisir le bon mode d\u2019ouverture : INPUT, OUTPUT, I-O ou EXTEND',
          'Comprendre le rôle du CLOSE',
          'Contrôler le succès de l\u2019ouverture avec FILE STATUS',
        ],
        explanation:
            "Avant toute lecture ou écriture, il faut **ouvrir** le fichier "
            "avec **OPEN**, en précisant le mode d'accès :\n"
            "- **OPEN INPUT** pour lire uniquement ;\n"
            "- **OPEN OUTPUT** pour créer ou vider le fichier et écrire ;\n"
            "- **OPEN EXTEND** pour ajouter des enregistrements à la fin d'un "
            "fichier existant ;\n"
            "- **OPEN I-O** pour lire et modifier (utile avec REWRITE).\n"
            "À la fin, **CLOSE** libère le fichier et garantit que les données "
            "sont bien écrites sur le disque. On peut ouvrir plusieurs fichiers "
            "dans la même instruction OPEN.\n"
            "Le mode **EXTEND** est précieux pour les journaux : on ne détruit "
            "jamais les données existantes. Si le fichier peut ne pas encore "
            "exister, déclarez-le avec **SELECT OPTIONAL** : il sera créé à la "
            "première ouverture.",
        analogy:
            "OPEN et CLOSE, c'est ouvrir et fermer le magasin. Le mode "
            "d'ouverture, c'est le type de ticket d'accès : INPUT, on ne peut "
            "que regarder ; OUTPUT, on vide le magasin pour tout réinstaller ; "
            "EXTEND, on pousse les étagères pour ajouter de nouveaux produits "
            "à la fin ; I-O, on peut corriger ce qui est déjà en rayon.",
        syntax:
            "Les modes d'ouverture :\n"
            "```\n"
            "OPEN INPUT   FICHIER.      *> lecture seule\n"
            "OPEN OUTPUT  FICHIER.      *> creation (vide le fichier)\n"
            "OPEN EXTEND  FICHIER.      *> ajout en fin de fichier\n"
            "OPEN I-O     FICHIER.      *> lecture + modification\n"
            "CLOSE FICHIER.\n"
            "```",
        example:
            "IDENTIFICATION DIVISION.\n"
            "PROGRAM-ID. AJOUTER-JOURNAL.\n"
            "ENVIRONMENT DIVISION.\n"
            "INPUT-OUTPUT SECTION.\n"
            "FILE-CONTROL.\n"
            "    SELECT OPTIONAL FICHIER-JOURNAL\n"
            "        ASSIGN TO \"journal.txt\"\n"
            "        ORGANIZATION IS LINE SEQUENTIAL\n"
            "        FILE STATUS IS STATUT-FICHIER.\n"
            "DATA DIVISION.\n"
            "FILE SECTION.\n"
            "FD FICHIER-JOURNAL.\n"
            "01 ENREG-JOURNAL PIC X(40).\n"
            "WORKING-STORAGE SECTION.\n"
            "01 STATUT-FICHIER PIC XX.\n"
            "PROCEDURE DIVISION.\n"
            "    OPEN EXTEND FICHIER-JOURNAL.\n"
            "    IF STATUT-FICHIER NOT = \"00\" AND STATUT-FICHIER NOT = \"05\"\n"
            "        DISPLAY \"Ouverture impossible, code: \" STATUT-FICHIER\n"
            "        STOP RUN\n"
            "    END-IF.\n"
            "    MOVE \"Nouvelle entree de journal\" TO ENREG-JOURNAL.\n"
            "    WRITE ENREG-JOURNAL.\n"
            "    CLOSE FICHIER-JOURNAL.\n"
            "    DISPLAY \"Ligne ajoutee\".\n"
            "    STOP RUN.",
        lineByLine:
            "**FILE STATUS IS STATUT-FICHIER.** : le système rangera dans "
            "STATUT-FICHIER un code de deux caractères après chaque opération.\n"
            "**OPEN EXTEND FICHIER-JOURNAL.** : ajoute sans détruire ce qui "
            "existe déjà.\n"
            "**SELECT OPTIONAL** : le fichier peut être absent ; sans ce mot, la "
            "première ouverture échouerait avec le code 35.\n"
            "**IF STATUT-FICHIER NOT = \"00\" AND ...** : 00 signifie succès, "
            "05 signifie que le fichier n'existait pas et vient d'être créé ; "
            "tout autre code est une erreur qu'on signale.\n"
            "**WRITE ENREG-JOURNAL.** : ajoute l'enregistrement en fin de "
            "fichier.\n"
            "**CLOSE FICHIER-JOURNAL.** : ferme proprement le fichier.",
        expectedOutput:
            "Chaque exécution affiche `Ligne ajoutee`. Après deux exécutions, journal.txt contient deux lignes "
            "identiques `Nouvelle entree de journal` : les données précédentes "
            "n'ont pas été effacées.",
        commonErrors: <String>[
          "Utiliser OPEN OUTPUT pour ajouter des lignes : le fichier est "
              "vidé à chaque exécution.",
          "Tenter de lire un fichier ouvert en OUTPUT : c'est interdit.",
          "Oublier le FILE STATUS et ne jamais vérifier l'ouverture.",
        ],
        exercisePrompt:
            "Écrivez un programme qui ajoute la date du jour au fichier "
            "journal.txt en utilisant OPEN EXTEND, puis l'affiche à l'écran.",
        hint:
            "Utilisez MOVE FUNCTION CURRENT-DATE TO une variable PIC X(8) "
            "pour obtenir la date sous forme AAAA MM JJ.",
        solution:
            "IDENTIFICATION DIVISION.\n"
            "PROGRAM-ID. JOURNAL-DATE.\n"
            "ENVIRONMENT DIVISION.\n"
            "INPUT-OUTPUT SECTION.\n"
            "FILE-CONTROL.\n"
            "    SELECT OPTIONAL FICHIER-JOURNAL\n"
            "        ASSIGN TO \"journal.txt\"\n"
            "        ORGANIZATION IS LINE SEQUENTIAL.\n"
            "DATA DIVISION.\n"
            "FILE SECTION.\n"
            "FD FICHIER-JOURNAL.\n"
            "01 ENREG-JOURNAL PIC X(40).\n"
            "WORKING-STORAGE SECTION.\n"
            "01 DATE-ACTUELLE PIC X(8).\n"
            "PROCEDURE DIVISION.\n"
            "    MOVE FUNCTION CURRENT-DATE(1:8) TO DATE-ACTUELLE.\n"
            "    OPEN EXTEND FICHIER-JOURNAL.\n"
            "    STRING \"Entree du \" DATE-ACTUELLE\n"
            "        INTO ENREG-JOURNAL\n"
            "    END-STRING.\n"
            "    WRITE ENREG-JOURNAL.\n"
            "    CLOSE FICHIER-JOURNAL.\n"
            "    DISPLAY ENREG-JOURNAL.\n"
            "    STOP RUN.",
        summary:
            "OPEN choisit le mode d'accès (INPUT, OUTPUT, EXTEND, I-O), CLOSE "
            "ferme le fichier. Le FILE STATUS permet de vérifier que "
            "l'ouverture s'est bien passée : le code 00 signifie succès.",
      ),
      Lesson(
        id: 'level9.lesson5',
        title: 'READ et la fin de fichier',
        objectives: <String>[
          'Lire des enregistrements avec READ',
          'Détecter la fin de fichier avec AT END',
          'Parcourir un fichier entier avec PERFORM UNTIL',
        ],
        explanation:
            "**READ** charge le prochain enregistrement du fichier dans la zone "
            "décrite par le FD. Chaque READ avance d'un enregistrement. Quand "
            "il ne reste plus rien à lire, READ déclenche la condition **AT "
            "END** : c'est le signal de la fin de fichier.\n"
            "Le modèle classique est une boucle **PERFORM UNTIL** qui lit, "
            "traite l'enregistrement s'il existe, et s'arrête dès que AT END "
            "est rencontré. On utilise un indicateur (une variable 88) pour "
            "mémoriser la fin de fichier.",
        analogy:
            "READ, c'est tourner une page dans un épais registre. À un "
            "moment, il n'y a plus de pages : c'est AT END, vous refermez le "
            "registre. Le PERFORM UNTIL est le geste de la main qui tourne les "
            "pages une à une jusqu'à la dernière.",
        syntax:
            "Lecture de tout un fichier :\n"
            "```\n"
            "WORKING-STORAGE SECTION.\n"
            "01 FLAG-FIN PIC 9 VALUE ZERO.\n"
            "    88 FIN-FICHIER VALUE 1.\n"
            "PROCEDURE DIVISION.\n"
            "    OPEN INPUT FICHIER.\n"
            "    PERFORM UNTIL FIN-FICHIER\n"
            "        READ FICHIER\n"
            "            AT END SET FIN-FICHIER TO TRUE\n"
            "            NOT AT END\n"
            "                DISPLAY ENREGISTREMENT\n"
            "        END-READ\n"
            "    END-PERFORM.\n"
            "    CLOSE FICHIER.\n"
            "```",
        example:
            "IDENTIFICATION DIVISION.\n"
            "PROGRAM-ID. LIRE-TOUT.\n"
            "ENVIRONMENT DIVISION.\n"
            "INPUT-OUTPUT SECTION.\n"
            "FILE-CONTROL.\n"
            "    SELECT FICHIER-DONNEES\n"
            "        ASSIGN TO \"donnees.txt\"\n"
            "        ORGANIZATION IS LINE SEQUENTIAL.\n"
            "DATA DIVISION.\n"
            "FILE SECTION.\n"
            "FD FICHIER-DONNEES.\n"
            "01 ENREG-DONNEES PIC X(80).\n"
            "WORKING-STORAGE SECTION.\n"
            "01 FLAG-FIN PIC 9 VALUE ZERO.\n"
            "    88 FIN-FICHIER VALUE 1.\n"
            "PROCEDURE DIVISION.\n"
            "    OPEN INPUT FICHIER-DONNEES.\n"
            "    PERFORM UNTIL FIN-FICHIER\n"
            "        READ FICHIER-DONNEES\n"
            "            AT END SET FIN-FICHIER TO TRUE\n"
            "            NOT AT END\n"
            "                DISPLAY ENREG-DONNEES\n"
            "        END-READ\n"
            "    END-PERFORM.\n"
            "    CLOSE FICHIER-DONNEES.\n"
            "    DISPLAY \"Lecture terminee\".\n"
            "    STOP RUN.",
        lineByLine:
            "**01 FLAG-FIN PIC 9 VALUE ZERO. / 88 FIN-FICHIER VALUE 1.** : un "
            "indicateur qui vaut ZERO tant qu'il reste des enregistrements.\n"
            "**PERFORM UNTIL FIN-FICHIER** : la boucle tourne tant que la fin "
            "n'est pas atteinte.\n"
            "**READ FICHIER-DONNEES** : lit l'enregistrement suivant.\n"
            "**AT END SET FIN-FICHIER TO TRUE** : plus rien à lire, on "
            "indique la fin et la boucle s'arrêtera.\n"
            "**NOT AT END DISPLAY ENREG-DONNEES** : on affiche chaque ligne "
            "lue tant que le fichier n'est pas fini.",
        expectedOutput:
            "Le programme affiche toutes les lignes de donnees.txt, puis le "
            "message `Lecture terminee`.",
        commonErrors: <String>[
          "Oublier le NOT AT END : seule la première ligne est traitée, le "
              "reste du fichier est ignoré.",
          "Lire après la fin de fichier sans test : une erreur de "
              "programmation se produit.",
          "Inverser les branches AT END et NOT AT END.",
        ],
        exercisePrompt:
            "Écrivez un programme qui lit le fichier eleves.txt et affiche "
            "chaque ligne précédée de son numéro de ligne (1, 2, 3...).",
        hint:
            "Ajoutez un compteur dans WORKING-STORAGE et incrémentez-le dans "
            "la branche NOT AT END.",
        solution:
            "IDENTIFICATION DIVISION.\n"
            "PROGRAM-ID. LIRE-NUMEROTE.\n"
            "ENVIRONMENT DIVISION.\n"
            "INPUT-OUTPUT SECTION.\n"
            "FILE-CONTROL.\n"
            "    SELECT FICHIER-ELEVES\n"
            "        ASSIGN TO \"eleves.txt\"\n"
            "        ORGANIZATION IS LINE SEQUENTIAL.\n"
            "DATA DIVISION.\n"
            "FILE SECTION.\n"
            "FD FICHIER-ELEVES.\n"
            "01 ENREG-ELEVE PIC X(50).\n"
            "WORKING-STORAGE SECTION.\n"
            "01 NUMERO-LIGNE PIC 9(4) VALUE ZERO.\n"
            "01 FLAG-FIN PIC 9 VALUE ZERO.\n"
            "    88 FIN-FICHIER VALUE 1.\n"
            "PROCEDURE DIVISION.\n"
            "    OPEN INPUT FICHIER-ELEVES.\n"
            "    PERFORM UNTIL FIN-FICHIER\n"
            "        READ FICHIER-ELEVES\n"
            "            AT END SET FIN-FICHIER TO TRUE\n"
            "            NOT AT END\n"
            "                ADD 1 TO NUMERO-LIGNE\n"
            "                DISPLAY NUMERO-LIGNE \": \" ENREG-ELEVE\n"
            "        END-READ\n"
            "    END-PERFORM.\n"
            "    CLOSE FICHIER-ELEVES.\n"
            "    STOP RUN.",
        summary:
            "READ lit un enregistrement à la fois. AT END signale la fin du "
            "fichier. Un PERFORM UNTIL combiné à un indicateur 88 permet de "
            "parcourir tout le fichier sans risque de boucle infinie.",
      ),
      Lesson(
        id: 'level9.lesson6',
        title: 'WRITE et REWRITE',
        objectives: <String>[
          'Écrire des enregistrements avec WRITE',
          'Modifier un enregistrement existant avec REWRITE',
          'Choisir entre OUTPUT, EXTEND et I-O selon l\u2019opération',
        ],
        explanation:
            "**WRITE** ajoute un enregistrement dans un fichier ouvert en "
            "OUTPUT ou en EXTEND. C'est l'opération d'ajout classique.\n"
            "**REWRITE** remplace l'enregistrement qu'on vient de lire : il "
            "nécessite un fichier ouvert en **I-O** et un READ effectué juste "
            "avant. Le nouvel enregistrement doit avoir exactement la même "
            "longueur.\n"
            "REWRITE demande des enregistrements de longueur fixe : on déclare "
            "donc le fichier **ORGANIZATION IS SEQUENTIAL**. Avec LINE "
            "SEQUENTIAL (fichier texte, lignes de longueur variable), "
            "plusieurs versions de GnuCOBOL refusent la compilation.\n"
            "Pour un fichier séquentiel, on ne peut pas modifier n'importe "
            "quel enregistrement : il faut parcourir le fichier, repérer la "
            "cible, puis utiliser REWRITE à ce moment précis.",
        analogy:
            "WRITE, c'est ajouter une nouvelle fiche dans le classeur. "
            "REWRITE, c'est corriger une fiche déjà rangée : on la sort "
            "(READ), on la corrige, puis on la remet exactement à sa place "
            "(REWRITE). On ne peut corriger que la fiche qu'on tient en main.",
        syntax:
            "Ajouter puis modifier :\n"
            "```\n"
            "OPEN OUTPUT FICHIER.      *> pour WRITE\n"
            "    MOVE ... TO CHAMP.\n"
            "    WRITE ENREGISTREMENT.\n"
            "CLOSE FICHIER.\n"
            "\n"
            "OPEN I-O FICHIER.         *> pour REWRITE\n"
            "    READ FICHIER AT END ... END-READ.\n"
            "    MOVE ... TO CHAMP.\n"
            "    REWRITE ENREGISTREMENT.\n"
            "CLOSE FICHIER.\n"
            "```",
        example:
            "IDENTIFICATION DIVISION.\n"
            "PROGRAM-ID. CORRIGER-CLIENT.\n"
            "ENVIRONMENT DIVISION.\n"
            "INPUT-OUTPUT SECTION.\n"
            "FILE-CONTROL.\n"
            "    SELECT FICHIER-CLIENTS\n"
            "        ASSIGN TO \"clients.dat\"\n"
            "        ORGANIZATION IS SEQUENTIAL\n"
            "        FILE STATUS IS STATUT-FICHIER.\n"
            "DATA DIVISION.\n"
            "FILE SECTION.\n"
            "FD FICHIER-CLIENTS.\n"
            "01 ENREG-CLIENT.\n"
            "    05 CODE-CLIENT    PIC 9(5).\n"
            "    05 NOM-CLIENT     PIC X(20).\n"
            "WORKING-STORAGE SECTION.\n"
            "01 STATUT-FICHIER PIC XX.\n"
            "PROCEDURE DIVISION.\n"
            "    OPEN OUTPUT FICHIER-CLIENTS.\n"
            "    MOVE 1 TO CODE-CLIENT.\n"
            "    MOVE \"DUPONT\" TO NOM-CLIENT.\n"
            "    WRITE ENREG-CLIENT.\n"
            "    CLOSE FICHIER-CLIENTS.\n"
            "    OPEN I-O FICHIER-CLIENTS.\n"
            "    READ FICHIER-CLIENTS\n"
            "        AT END DISPLAY \"Fichier vide\"\n"
            "    END-READ.\n"
            "    IF CODE-CLIENT = 00001\n"
            "        MOVE \"MARTIN\" TO NOM-CLIENT\n"
            "        REWRITE ENREG-CLIENT\n"
            "        DISPLAY \"Enregistrement corrige: \" ENREG-CLIENT\n"
            "    END-IF.\n"
            "    CLOSE FICHIER-CLIENTS.\n"
            "    STOP RUN.",
        lineByLine:
            "**OPEN OUTPUT ... WRITE ... CLOSE** : crée clients.dat avec un "
            "premier client, DUPONT.\n"
            "**OPEN I-O FICHIER-CLIENTS.** : ouverture lecture/écriture, "
            "indispensable pour REWRITE.\n"
            "**READ FICHIER-CLIENTS** : lit l'enregistrement cible ; REWRITE "
            "ne fonctionne que sur l'enregistrement qui vient d'être lu.\n"
            "**IF CODE-CLIENT = 00001** : on vérifie que c'est bien le bon "
            "client.\n"
            "**MOVE \"MARTIN\" TO NOM-CLIENT** : on corrige le champ.\n"
            "**REWRITE ENREG-CLIENT.** : remplace l'enregistrement lu par la "
            "version corrigée, à la même position.",
        expectedOutput:
            "Le premier enregistrement du fichier est remplacé : son nom "
            "passe de DUPONT à `MARTIN`, son code ne change pas. Le programme "
            "affiche `Enregistrement corrige: 00001MARTIN`.",
        commonErrors: <String>[
          "Utiliser WRITE sur un fichier ouvert en I-O : l'ajout n'est pas "
              "autorisé dans ce mode.",
          "Utiliser REWRITE sans avoir lu l'enregistrement juste avant.",
          "Modifier la longueur de l'enregistrement entre le READ et le "
              "REWRITE : c'est une erreur.",
          "Utiliser REWRITE sur un fichier LINE SEQUENTIAL : choisissez "
              "SEQUENTIAL.",
        ],
        exercisePrompt:
            "Écrivez un programme qui crée articles.dat avec un article, puis "
            "le rouvre, change le prix à 999 et réécrit l'enregistrement.",
        hint:
            "Créez le fichier avec OUTPUT et WRITE, fermez-le. Rouvrez-le en I-O, lisez le premier enregistrement, faites un MOVE "
            "sur le champ du prix, puis REWRITE.",
        solution:
            "IDENTIFICATION DIVISION.\n"
            "PROGRAM-ID. CHANGER-PRIX.\n"
            "ENVIRONMENT DIVISION.\n"
            "INPUT-OUTPUT SECTION.\n"
            "FILE-CONTROL.\n"
            "    SELECT FICHIER-ARTICLES\n"
            "        ASSIGN TO \"articles.dat\"\n"
            "        ORGANIZATION IS SEQUENTIAL.\n"
            "DATA DIVISION.\n"
            "FILE SECTION.\n"
            "FD FICHIER-ARTICLES.\n"
            "01 ENREG-ARTICLE.\n"
            "    05 REF-ARTICLE      PIC X(8).\n"
            "    05 DESIGNATION-ART  PIC X(30).\n"
            "    05 QUANTITE-ART     PIC 9(4).\n"
            "    05 PRIX-ART         PIC 9(3)V99.\n"
            "PROCEDURE DIVISION.\n"
            "    OPEN OUTPUT FICHIER-ARTICLES.\n"
            "    MOVE \"REF00001\" TO REF-ARTICLE.\n"
            "    MOVE \"CLAVIER\" TO DESIGNATION-ART.\n"
            "    MOVE 10 TO QUANTITE-ART.\n"
            "    MOVE 49.90 TO PRIX-ART.\n"
            "    WRITE ENREG-ARTICLE.\n"
            "    CLOSE FICHIER-ARTICLES.\n"
            "    OPEN I-O FICHIER-ARTICLES.\n"
            "    READ FICHIER-ARTICLES\n"
            "        AT END DISPLAY \"Fichier vide\"\n"
            "    END-READ.\n"
            "    MOVE 999 TO PRIX-ART.\n"
            "    REWRITE ENREG-ARTICLE.\n"
            "    CLOSE FICHIER-ARTICLES.\n"
            "    DISPLAY \"Prix modifie\".\n"
            "    STOP RUN.",
        summary:
            "WRITE ajoute un enregistrement (fichier en OUTPUT ou EXTEND). "
            "REWRITE remplace l'enregistrement qui vient d'être lu (fichier "
            "en I-O). Chaque opération exige le bon mode d'ouverture.",
      ),
      Lesson(
        id: 'level9.lesson7',
        title: 'Gérer les erreurs de fichiers',
        objectives: <String>[
          'Comprendre le FILE STATUS et ses codes principaux',
          'Vérifier systématiquement les opérations sur fichiers',
          'Construire un programme robuste face aux erreurs',
        ],
        explanation:
            "Les fichiers disque peuvent échouer : fichier absent, permissions "
            "refusées, disque plein... COBOL fournit le **FILE STATUS** : une "
            "variable PIC XX remplie automatiquement après chaque opération "
            "sur le fichier.\n"
            "Les codes principaux :\n"
            "- **00** : opération réussie ;\n"
            "- **10** : fin de fichier (AT END) ;\n"
            "- **30** : erreur permanente (disque plein, etc.) ;\n"
            "- **35** : fichier non trouvé à l'ouverture ;\n"
            "- **41** : tentative d'ouverture d'un fichier déjà ouvert.\n"
            "Un programme professionnel vérifie le statut après l'ouverture et "
            "arrête proprement si une erreur survient.",
        analogy:
            "Le FILE STATUS est le voyant d'état de la machine à café : vert "
            "quand tout va bien (00), orange quand le réservoir est vide, "
            "rouge quand il y a une panne. Ignorer le voyant, c'est servir un "
            "café raté à toute l'entreprise.",
        syntax:
            "Vérification type après une ouverture :\n"
            "```\n"
            "SELECT FICHIER\n"
            "    ASSIGN TO \"donnees.txt\"\n"
            "    FILE STATUS IS STATUT-FICHIER.\n"
            "...\n"
            "01 STATUT-FICHIER PIC XX.\n"
            "...\n"
            "OPEN INPUT FICHIER.\n"
            "IF STATUT-FICHIER NOT = \"00\"\n"
            "    DISPLAY \"Erreur d'ouverture: \" STATUT-FICHIER\n"
            "    STOP RUN\n"
            "END-IF.\n"
            "```",
        example:
            "IDENTIFICATION DIVISION.\n"
            "PROGRAM-ID. LIRE-SECURISE.\n"
            "ENVIRONMENT DIVISION.\n"
            "INPUT-OUTPUT SECTION.\n"
            "FILE-CONTROL.\n"
            "    SELECT FICHIER-COMPTES\n"
            "        ASSIGN TO \"comptes.txt\"\n"
            "        ORGANIZATION IS LINE SEQUENTIAL\n"
            "        FILE STATUS IS STATUT-FICHIER.\n"
            "DATA DIVISION.\n"
            "FILE SECTION.\n"
            "FD FICHIER-COMPTES.\n"
            "01 ENREG-COMPTE PIC X(50).\n"
            "WORKING-STORAGE SECTION.\n"
            "01 STATUT-FICHIER PIC XX.\n"
            "PROCEDURE DIVISION.\n"
            "    OPEN INPUT FICHIER-COMPTES.\n"
            "    PERFORM VERIFIER-OUVERTURE.\n"
            "    PERFORM LIRE-ENREGISTREMENTS.\n"
            "    CLOSE FICHIER-COMPTES.\n"
            "    DISPLAY \"Traitement termine\".\n"
            "    STOP RUN.\n"
            "\n"
            "VERIFIER-OUVERTURE.\n"
            "    IF STATUT-FICHIER NOT = \"00\"\n"
            "        DISPLAY \"Erreur d'ouverture, code: \" STATUT-FICHIER\n"
            "        STOP RUN\n"
            "    END-IF.\n"
            "\n"
            "LIRE-ENREGISTREMENTS.\n"
            "    PERFORM UNTIL STATUT-FICHIER = \"10\"\n"
            "        READ FICHIER-COMPTES\n"
            "            AT END CONTINUE\n"
            "            NOT AT END DISPLAY ENREG-COMPTE\n"
            "        END-READ\n"
            "    END-PERFORM.",
        lineByLine:
            "**FILE STATUS IS STATUT-FICHIER.** : active le contrôle d'état.\n"
            "**OPEN INPUT FICHIER-COMPTES.** : tentative d'ouverture ; si le "
            "fichier n'existe pas, le code devient 35.\n"
            "**PERFORM VERIFIER-OUVERTURE.** : le code 00 valide "
            "l'ouverture ; sinon on affiche l'erreur et on s'arrête.\n"
            "**PERFORM UNTIL STATUT-FICHIER = \"10\"** : on lit jusqu'à la "
            "fin de fichier (code 10).\n"
            "**AT END CONTINUE** : à la fin, on ne fait rien ; la condition "
            "de la boucle arrête le parcours.",
        expectedOutput:
            "Si comptes.txt existe : toutes ses lignes s'affichent puis "
            "`Traitement termine`. S'il n'existe pas : "
            "`Erreur d'ouverture, code: 35`.",
        commonErrors: <String>[
          "Ne jamais vérifier le statut : une erreur silencieuse corrompt le "
              "traitement.",
          "Confondre le code 10 (fin normale) avec une vraie erreur.",
          "Oublier d'initialiser ou de déclarer la variable de statut.",
        ],
        exercisePrompt:
            "Améliorez le programme pour détecter le cas où comptes.txt "
            "n'existe pas (code 35) et afficher un message clair.",
        hint:
            "Après OPEN INPUT, comparez STATUT-FICHIER à \"35\" avant le "
            "traitement normal.",
        solution:
            "IDENTIFICATION DIVISION.\n"
            "PROGRAM-ID. LIRE-ROBUSTE.\n"
            "ENVIRONMENT DIVISION.\n"
            "INPUT-OUTPUT SECTION.\n"
            "FILE-CONTROL.\n"
            "    SELECT FICHIER-COMPTES\n"
            "        ASSIGN TO \"comptes.txt\"\n"
            "        ORGANIZATION IS LINE SEQUENTIAL\n"
            "        FILE STATUS IS STATUT-FICHIER.\n"
            "DATA DIVISION.\n"
            "FILE SECTION.\n"
            "FD FICHIER-COMPTES.\n"
            "01 ENREG-COMPTE PIC X(50).\n"
            "WORKING-STORAGE SECTION.\n"
            "01 STATUT-FICHIER PIC XX.\n"
            "PROCEDURE DIVISION.\n"
            "    OPEN INPUT FICHIER-COMPTES.\n"
            "    IF STATUT-FICHIER = \"35\"\n"
            "        DISPLAY \"Fichier comptes.txt introuvable\"\n"
            "        STOP RUN\n"
            "    END-IF.\n"
            "    IF STATUT-FICHIER NOT = \"00\"\n"
            "        DISPLAY \"Autre erreur, code: \" STATUT-FICHIER\n"
            "        STOP RUN\n"
            "    END-IF.\n"
            "    PERFORM UNTIL STATUT-FICHIER = \"10\"\n"
            "        READ FICHIER-COMPTES\n"
            "            AT END CONTINUE\n"
            "            NOT AT END DISPLAY ENREG-COMPTE\n"
            "        END-READ\n"
            "    END-PERFORM.\n"
            "    CLOSE FICHIER-COMPTES.\n"
            "    DISPLAY \"Traitement termine\".\n"
            "    STOP RUN.",
        summary:
            "Le FILE STATUS rend les programmes robustes : le code 00 est le "
            "succès, 10 la fin de fichier, 35 un fichier introuvable. Un "
            "programme professionnel teste le statut après chaque opération "
            "critique.",
      ),
    ],
  ),
  Level(
    id: 'level10',
    number: 10,
    title: 'COBOL professionnel',
    subtitle: 'Programmes modulaires et COPY',
    description:
        "Passez au niveau professionnel : copiez des structures de données "
        "avec COPY, découpez vos programmes en sous-programmes appelables et "
        "appliquez les bonnes pratiques du métier.",
    lessons: <Lesson>[
      Lesson(
        id: 'level10.lesson1',
        title: 'COPY et COPYBOOK',
        objectives: <String>[
          'Comprendre l\u2019intérêt des copybooks',
          'Insérer un copybook avec COPY',
          'Compiler un programme qui utilise un COPY',
        ],
        explanation:
            "Les mêmes structures de données (client, facture, compte) sont "
            "souvent utilisées par plusieurs programmes. Sans outil, chaque "
            "programme redéclarerait ses champs à la main, au risque de "
            "diverger.\n"
            "Le **COPY** insère le contenu d'un fichier **copybook** dans le "
            "programme au moment de la compilation. Le copybook est un fichier "
            "source partagé (généralement avec l'extension .cpy) qui contient "
            "des déclarations de données. Une modification dans le copybook "
            "est répercutée dans tous les programmes qui l'utilisent.",
        analogy:
            "Le copybook, c'est le formulaire type imprimé en mille "
            "exemplaires : tout le monde remplit la même version. Quand "
            "l'administration change le formulaire, elle imprime un nouveau "
            "lot et tout le monde utilise la même version corrigée, sans "
            "redessiner chaque page.",
        syntax:
            "Copybook CLIENT.cpy :\n"
            "```\n"
            "01 ENREG-CLIENT.\n"
            "    05 CODE-CLIENT    PIC 9(5).\n"
            "    05 NOM-CLIENT     PIC X(20).\n"
            "```\n"
            "Utilisation dans un programme :\n"
            "```\n"
            "DATA DIVISION.\n"
            "FILE SECTION.\n"
            "FD FICHIER-CLIENTS.\n"
            "        COPY CLIENT.\n"
            "```",
        example:
            "IDENTIFICATION DIVISION.\n"
            "PROGRAM-ID. UTILISER-COPY.\n"
            "ENVIRONMENT DIVISION.\n"
            "INPUT-OUTPUT SECTION.\n"
            "FILE-CONTROL.\n"
            "    SELECT FICHIER-CLIENTS\n"
            "        ASSIGN TO \"clients.txt\"\n"
            "        ORGANIZATION IS LINE SEQUENTIAL.\n"
            "DATA DIVISION.\n"
            "FILE SECTION.\n"
            "FD FICHIER-CLIENTS.\n"
            "        COPY CLIENT.\n"
            "PROCEDURE DIVISION.\n"
            "    OPEN OUTPUT FICHIER-CLIENTS.\n"
            "    MOVE 00042 TO CODE-CLIENT.\n"
            "    MOVE \"SMITH\" TO NOM-CLIENT.\n"
            "    WRITE ENREG-CLIENT.\n"
            "    CLOSE FICHIER-CLIENTS.\n"
            "    DISPLAY \"Copybook utilise\".\n"
            "    STOP RUN.\n"
            "\n"
            "*> ===== Fichier CLIENT.cpy (à enregistrer à part) =====\n"
            "01 ENREG-CLIENT.\n"
            "    05 CODE-CLIENT    PIC 9(5).\n"
            "    05 NOM-CLIENT     PIC X(20).",
        lineByLine:
            "**COPY CLIENT.** : remplace cette ligne par le contenu du fichier "
            "CLIENT.cpy au moment de la compilation (sous Linux, respectez les "
            "majuscules du nom). Le niveau 01 ENREG-CLIENT "
            "et ses champs proviennent donc du copybook.\n"
            "Le compilateur cherche le copybook dans le dossier courant ou dans "
            "les dossiers indiqués par l'option `-I` :\n"
            "```\n"
            "cobc -x -free -I dossier-copies programme.cob\n"
            "```\n"
            "**MOVE 00042 TO CODE-CLIENT.** : remplit un champ défini par le "
            "copybook.",
        expectedOutput:
            "Le programme affiche `Copybook utilise` et clients.txt contient "
            "l'enregistrement `00042SMITH`.",
        commonErrors: <String>[
          "Ne pas créer le fichier copybook : COPY échoue à la compilation.",
          "Oublier le dossier des copybooks avec l'option -I.",
          "Renommer un champ dans le copybook : tous les programmes qui "
              "l'utilisent doivent être recompilés.",
        ],
        exercisePrompt:
            "Créez un copybook ELEVE.cpy (numéro, nom, prénom) et écrivez un "
            "programme qui crée un fichier eleves.txt en l'utilisant.",
        hint:
            "Placez le COPY dans la FILE SECTION sous le FD, ou dans "
            "WORKING-STORAGE SECTION pour une simple zone de données.",
        solution:
            "IDENTIFICATION DIVISION.\n"
            "PROGRAM-ID. CREER-ELEVE.\n"
            "ENVIRONMENT DIVISION.\n"
            "INPUT-OUTPUT SECTION.\n"
            "FILE-CONTROL.\n"
            "    SELECT FICHIER-ELEVES\n"
            "        ASSIGN TO \"eleves.txt\"\n"
            "        ORGANIZATION IS LINE SEQUENTIAL.\n"
            "DATA DIVISION.\n"
            "FILE SECTION.\n"
            "FD FICHIER-ELEVES.\n"
            "        COPY ELEVE.\n"
            "PROCEDURE DIVISION.\n"
            "    OPEN OUTPUT FICHIER-ELEVES.\n"
            "    MOVE 1042 TO NUMERO-ELEVE.\n"
            "    MOVE \"DURAND\" TO NOM-ELEVE.\n"
            "    MOVE \"LEA\" TO PRENOM-ELEVE.\n"
            "    WRITE ENREG-ELEVE.\n"
            "    CLOSE FICHIER-ELEVES.\n"
            "    STOP RUN.\n"
            "\n"
            "*> ===== Fichier ELEVE.cpy (à enregistrer à part) =====\n"
            "01 ENREG-ELEVE.\n"
            "    05 NUMERO-ELEVE   PIC 9(4).\n"
            "    05 NOM-ELEVE      PIC X(20).\n"
            "    05 PRENOM-ELEVE   PIC X(15).",
        summary:
            "COPY insère un copybook partagé dans le programme à la "
            "compilation. Un seul source, plusieurs programmes : c'est la "
            "base de la cohérence des données en entreprise.",
      ),
      Lesson(
        id: 'level10.lesson2',
        title: 'CALL et les sous-programmes',
        objectives: <String>[
          'Découper un programme en sous-programmes',
          'Appeler un sous-programme avec CALL',
          'Transmettre des données avec USING et récupérer un résultat',
        ],
        explanation:
            "Un gros programme devient vite illisible. La solution "
            "professionnelle est de découper le travail en **sous-programmes** "
            "indépendants : chaque sous-programme a son propre PROGRAM-ID, "
            "exécute une tâche précise et se termine par **GOBACK** (qui rend "
            "la main au programme appelant) au lieu de STOP RUN.\n"
            "Le programme principal utilise **CALL \"NOM\" USING ...** pour "
            "invoquer un sous-programme et lui passer des données. Les données "
            "sont partagées par référence : le sous-programme peut modifier "
            "les variables du programme appelant.",
        analogy:
            "Le programme principal est le chef d'orchestre. Chaque "
            "sous-programme est un musicien qui joue sa partition. Le chef "
            "donne le départ (CALL), le musicien joue, puis rend la main "
            "(GOBACK). On peut changer de trompettiste sans réécrire toute la "
            "symphonie.",
        syntax:
            "Appel depuis le programme principal :\n"
            "```\n"
            "CALL \"SOUS-PROGRAMME\"\n"
            "    USING A B RESULTAT\n"
            "END-CALL.\n"
            "```\n"
            "Fin du sous-programme :\n"
            "```\n"
            "GOBACK.\n"
            "```",
        example:
            "IDENTIFICATION DIVISION.\n"
            "PROGRAM-ID. PROGRAMME-PRINCIPAL.\n"
            "DATA DIVISION.\n"
            "WORKING-STORAGE SECTION.\n"
            "01 A PIC 9(3) VALUE 15.\n"
            "01 B PIC 9(3) VALUE 27.\n"
            "01 RESULTAT PIC 9(4).\n"
            "PROCEDURE DIVISION.\n"
            "    CALL \"SOUS-PROGRAMME\"\n"
            "        USING A B RESULTAT\n"
            "    END-CALL.\n"
            "    DISPLAY \"Resultat: \" RESULTAT.\n"
            "    STOP RUN.\n"
            "END PROGRAM PROGRAMME-PRINCIPAL.\n"
            "\n"
            "*> Sous-programme (ici à la suite, ou dans son propre fichier)\n"
            "IDENTIFICATION DIVISION.\n"
            "PROGRAM-ID. SOUS-PROGRAMME.\n"
            "DATA DIVISION.\n"
            "LINKAGE SECTION.\n"
            "01 PARAM-A PIC 9(3).\n"
            "01 PARAM-B PIC 9(3).\n"
            "01 PARAM-R PIC 9(4).\n"
            "PROCEDURE DIVISION USING PARAM-A PARAM-B PARAM-R.\n"
            "    COMPUTE PARAM-R = PARAM-A + PARAM-B.\n"
            "    GOBACK.\n"
            "END PROGRAM SOUS-PROGRAMME.",
        lineByLine:
            "**CALL \"SOUS-PROGRAMME\" USING A B RESULTAT** : le programme "
            "principal appelle le sous-programme SOUS-PROGRAMME et lui passe "
            "trois zones de données.\n"
            "**LINKAGE SECTION.** : dans le sous-programme, les zones reçues "
            "sont décrites dans la LINKAGE SECTION.\n"
            "**PROCEDURE DIVISION USING PARAM-A PARAM-B PARAM-R.** : les "
            "paramètres du sous-programme correspondent, dans l'ordre, aux "
            "zones du CALL.\n"
            "**GOBACK.** : rend la main au programme appelant, sans terminer "
            "le programme.\n"
            "**END PROGRAM** : sépare les programmes écrits dans un même fichier.\n"
            "Si vous les rangez dans deux fichiers, compilez-les ensemble :\n"
            "```\n"
            "cobc -x -free -o principal programme_principal.cob sous_programme.cob\n"
            "```",
        expectedOutput:
            "`Resultat: 0042` : le sous-programme a additionné 15 et 27 puis a "
            "rangé le résultat dans RESULTAT.",
        commonErrors: <String>[
          "Mettre STOP RUN dans le sous-programme : cela arrête tout le "
              "programme, plus seulement le sous-programme.",
          "Inverser l'ordre des paramètres du CALL et du USING.",
          "Oublier de lier les deux fichiers à la compilation.",
        ],
        exercisePrompt:
            "Créez un sous-programme MULTIPLIER qui calcule le produit de "
            "deux nombres, puis un programme principal qui l'appelle avec 6 "
            "et 7.",
        hint:
            "Copiez la structure de l'exemple et remplacez l'addition par un "
            "COMPUTE avec multiplication.",
        solution:
            "IDENTIFICATION DIVISION.\n"
            "PROGRAM-ID. ESSAI-MULTIPLIER.\n"
            "DATA DIVISION.\n"
            "WORKING-STORAGE SECTION.\n"
            "01 X PIC 9(2) VALUE 6.\n"
            "01 Y PIC 9(2) VALUE 7.\n"
            "01 PRODUIT PIC 9(4).\n"
            "PROCEDURE DIVISION.\n"
            "    CALL \"MULTIPLIER\" USING X Y PRODUIT END-CALL.\n"
            "    DISPLAY \"6 x 7 = \" PRODUIT.\n"
            "    STOP RUN.\n"
            "END PROGRAM ESSAI-MULTIPLIER.\n"
            "\n"
            "IDENTIFICATION DIVISION.\n"
            "PROGRAM-ID. MULTIPLIER.\n"
            "DATA DIVISION.\n"
            "LINKAGE SECTION.\n"
            "01 PARAM-X PIC 9(2).\n"
            "01 PARAM-Y PIC 9(2).\n"
            "01 PARAM-P PIC 9(4).\n"
            "PROCEDURE DIVISION USING PARAM-X PARAM-Y PARAM-P.\n"
            "    COMPUTE PARAM-P = PARAM-X * PARAM-Y.\n"
            "    GOBACK.\n"
            "END PROGRAM MULTIPLIER.",
        summary:
            "CALL invoque un sous-programme et USING transmet les données. "
            "Le sous-programme se termine par GOBACK et peut modifier les "
            "zones reçues. Les sources doivent être compilés ensemble.",
      ),
      Lesson(
        id: 'level10.lesson3',
        title: 'LINKAGE SECTION et paramètres',
        objectives: <String>[
          'Décrire les paramètres dans la LINKAGE SECTION',
          'Comprendre le passage des paramètres par référence',
          'Écrire des sous-programmes réutilisables',
        ],
        explanation:
            "La **LINKAGE SECTION** est une section de la DATA DIVISION "
            "réservée aux sous-programmes : elle décrit les zones de données "
            "qui seront transmises par le programme appelant. Les niveaux 01 "
            "de la LINKAGE SECTION correspondent, dans l'ordre, aux variables "
            "énumérées dans PROCEDURE DIVISION USING.\n"
            "Le passage est **par référence** : le sous-programme travaille "
            "directement sur les zones du programme appelant. S'il les "
            "modifie, le programme appelant voit la modification. C'est ainsi "
            "qu'un sous-programme peut renvoyer un résultat : en écrivant dans "
            "une zone de la LINKAGE SECTION.",
        analogy:
            "La LINKAGE SECTION, c'est le plan du bureau partagé entre deux "
            "collègues : ils annoncent à l'avance quels dossiers ils vont "
            "passer de main en main. Chacun sait que les annotations écrites "
            "sur le dossier partagé sont visibles par l'autre.",
        syntax:
            "Sous-programme avec paramètres :\n"
            "```\n"
            "IDENTIFICATION DIVISION.\n"
            "PROGRAM-ID. SOUS-PROGRAMME.\n"
            "DATA DIVISION.\n"
            "LINKAGE SECTION.\n"
            "01 PARAM-ENTREE  PIC 9(5).\n"
            "01 PARAM-SORTIE  PIC 9(5).\n"
            "PROCEDURE DIVISION USING PARAM-ENTREE PARAM-SORTIE.\n"
            "    COMPUTE PARAM-SORTIE = PARAM-ENTREE * 2.\n"
            "    GOBACK.\n"
            "```",
        example:
            "IDENTIFICATION DIVISION.\n"
            "PROGRAM-ID. FACTURE.\n"
            "DATA DIVISION.\n"
            "WORKING-STORAGE SECTION.\n"
            "01 MONTANT PIC 9(5)V99 VALUE 100.00.\n"
            "01 TAUX    PIC 9V99 VALUE 0.20.\n"
            "01 TOTAL   PIC 9(5)V99.\n"
            "PROCEDURE DIVISION.\n"
            "    CALL \"REMISE-CALCUL\" USING MONTANT TAUX TOTAL.\n"
            "    DISPLAY \"Total apres remise: \" TOTAL.\n"
            "    STOP RUN.\n"
            "END PROGRAM FACTURE.\n"
            "\n"
            "IDENTIFICATION DIVISION.\n"
            "PROGRAM-ID. REMISE-CALCUL.\n"
            "DATA DIVISION.\n"
            "LINKAGE SECTION.\n"
            "01 MONTANT-ENTREE  PIC 9(5)V99.\n"
            "01 TAUX-REMISE     PIC 9V99.\n"
            "01 MONTANT-FINAL   PIC 9(5)V99.\n"
            "PROCEDURE DIVISION USING MONTANT-ENTREE TAUX-REMISE "
            "MONTANT-FINAL.\n"
            "    COMPUTE MONTANT-FINAL =\n"
            "        MONTANT-ENTREE * (1 - TAUX-REMISE).\n"
            "    GOBACK.\n"
            "END PROGRAM REMISE-CALCUL.",
        lineByLine:
            "**LINKAGE SECTION.** : décrit les zones reçues du programme "
            "appelant ; aucune n'est initialisée à la déclaration.\n"
            "**PROCEDURE DIVISION USING MONTANT-ENTREE TAUX-REMISE "
            "MONTANT-FINAL.** : les trois paramètres correspondent, dans "
            "l'ordre, à MONTANT, TAUX et TOTAL du programme appelant.\n"
            "**COMPUTE MONTANT-FINAL = MONTANT-ENTREE * (1 - TAUX-REMISE).** : "
            "le calcul. Le résultat est écrit dans la zone MONTANT-FINAL, "
            "c'est-à-dire la variable TOTAL du programme appelant.\n"
            "**GOBACK.** : retour au programme appelant, qui peut afficher "
            "le résultat.",
        expectedOutput:
            "`Total apres remise: 00080.00` : 100 moins 20 % de remise.",
        commonErrors: <String>[
          "Initialiser des variables de la LINKAGE SECTION au niveau de la "
              "déclaration : c'est interdit.",
          "Ne pas aligner le nombre et l'ordre des paramètres entre CALL et "
              "USING.",
          "Utiliser STOP RUN au lieu de GOBACK dans le sous-programme.",
        ],
        exercisePrompt:
            "Écrivez un sous-programme TVA-CALCUL qui prend un montant HT et "
            "un taux de TVA et renvoie le montant TTC. Appelez-le depuis un "
            "programme principal.",
        hint:
            "TTC = HT * (1 + taux). Utilisez deux paramètres d'entrée et un "
            "paramètre de sortie.",
        solution:
            "IDENTIFICATION DIVISION.\n"
            "PROGRAM-ID. FACTURE-TTC.\n"
            "DATA DIVISION.\n"
            "WORKING-STORAGE SECTION.\n"
            "01 HT  PIC 9(5)V99 VALUE 200.00.\n"
            "01 TVA PIC 9V99 VALUE 0.20.\n"
            "01 TTC PIC 9(5)V99.\n"
            "PROCEDURE DIVISION.\n"
            "    CALL \"TVA-CALCUL\" USING HT TVA TTC.\n"
            "    DISPLAY \"Montant TTC: \" TTC.\n"
            "    STOP RUN.\n"
            "END PROGRAM FACTURE-TTC.\n"
            "\n"
            "IDENTIFICATION DIVISION.\n"
            "PROGRAM-ID. TVA-CALCUL.\n"
            "DATA DIVISION.\n"
            "LINKAGE SECTION.\n"
            "01 MONTANT-HT   PIC 9(5)V99.\n"
            "01 TAUX-TVA     PIC 9V99.\n"
            "01 MONTANT-TTC  PIC 9(5)V99.\n"
            "PROCEDURE DIVISION USING MONTANT-HT TAUX-TVA MONTANT-TTC.\n"
            "    COMPUTE MONTANT-TTC = MONTANT-HT * (1 + TAUX-TVA).\n"
            "    GOBACK.\n"
            "END PROGRAM TVA-CALCUL.",
        summary:
            "La LINKAGE SECTION décrit les paramètres reçus. Le passage est "
            "par référence : modifier un paramètre dans le sous-programme "
            "modifie la variable du programme appelant. GOBACK rend la main.",
      ),
      Lesson(
        id: 'level10.lesson4',
        title: 'Développer des programmes modulaires',
        objectives: <String>[
          'Concevoir un programme par responsabilité',
          'Organiser le code en modules qui communiquent',
          'Mettre en place des codes de retour',
        ],
        explanation:
            "Un programme modulaire est découpé en petites unités qui ont "
            "chacune une responsabilité unique : lire une donnée, valider, "
            "calculer, écrire. Le programme principal orchestre les modules et "
            "transmet les données avec CALL et USING.\n"
            "Deux règles structurent cette approche :\n"
            "- chaque module retourne un **code de retour** (0 si tout va "
            "bien, autre chose si erreur) pour que l'appelant décide de la "
            "suite ;\n"
            "- les structures partagées sont définies dans des copybooks pour "
            "éviter la duplication.\n"
            "Cette conception rend les tests et la maintenance beaucoup plus "
            "simples.",
        analogy:
            "Une usine ne fabrique pas une voiture dans un seul atelier : on "
            "a un atelier moteur, un atelier carrosserie, un atelier "
            "électronique. Chaque atelier reçoit une pièce en entrée, la "
            "transforme, rend une pièce en sortie et signale ses problèmes. "
            "Le programme modulaire fonctionne exactement ainsi.",
        syntax:
            "Code de retour avec CANCEL :\n"
            "```\n"
            "CALL \"MODULE-VALIDATION\" USING DONNEE CODE-RETOUR\n"
            "END-CALL.\n"
            "CANCEL \"MODULE-VALIDATION\".\n"
            "IF CODE-RETOUR NOT = 0\n"
            "    DISPLAY \"Validation refusee\"\n"
            "    STOP RUN\n"
            "END-IF.\n"
            "```",
        example:
            "IDENTIFICATION DIVISION.\n"
            "PROGRAM-ID. GESTION-COMMANDE.\n"
            "DATA DIVISION.\n"
            "WORKING-STORAGE SECTION.\n"
            "01 CODE-PRODUIT  PIC X(6).\n"
            "01 QUANTITE      PIC 9(3).\n"
            "01 CODE-RETOUR   PIC 9 VALUE 0.\n"
            "PROCEDURE DIVISION.\n"
            "    MOVE \"P00042\" TO CODE-PRODUIT.\n"
            "    MOVE 10 TO QUANTITE.\n"
            "    CALL \"VALIDER-COMMANDE\"\n"
            "        USING CODE-PRODUIT QUANTITE CODE-RETOUR\n"
            "    END-CALL.\n"
            "    IF CODE-RETOUR = 0\n"
            "        PERFORM LIVRER\n"
            "    ELSE\n"
            "        PERFORM REFUSER\n"
            "    END-IF.\n"
            "    STOP RUN.\n"
            "\n"
            "LIVRER.\n"
            "    DISPLAY \"Commande livree\".\n"
            "\n"
            "REFUSER.\n"
            "    DISPLAY \"Commande refusee, code: \" CODE-RETOUR.\n"
            "END PROGRAM GESTION-COMMANDE.\n"
            "\n"
            "*> Module VALIDER-COMMANDE\n"
            "IDENTIFICATION DIVISION.\n"
            "PROGRAM-ID. VALIDER-COMMANDE.\n"
            "DATA DIVISION.\n"
            "LINKAGE SECTION.\n"
            "01 P-CODE-PRODUIT PIC X(6).\n"
            "01 P-QUANTITE     PIC 9(3).\n"
            "01 P-CODE-RETOUR  PIC 9.\n"
            "PROCEDURE DIVISION USING P-CODE-PRODUIT P-QUANTITE "
            "P-CODE-RETOUR.\n"
            "    IF P-QUANTITE = ZERO\n"
            "        MOVE 1 TO P-CODE-RETOUR\n"
            "    ELSE\n"
            "        MOVE 0 TO P-CODE-RETOUR\n"
            "    END-IF.\n"
            "    GOBACK.\n"
            "END PROGRAM VALIDER-COMMANDE.",
        lineByLine:
            "**CALL \"VALIDER-COMMANDE\" USING CODE-PRODUIT QUANTITE "
            "CODE-RETOUR** : le principal délègue la validation à un module "
            "dédié.\n"
            "**IF CODE-RETOUR = 0 ... ELSE ... PERFORM LIVRER / PERFORM "
            "REFUSER** : le principal décide de la suite selon le code "
            "retourné.\n"
            "**LIVRER. / REFUSER.** : deux paragraphes qui isolent les "
            "comportements.\n"
            "**P-QUANTITE = ZERO -> P-CODE-RETOUR = 1** : le module signale "
            "une commande invalide.\n"
            "**GOBACK.** : le module rend la main, le principal continue.",
        expectedOutput:
            "Avec une quantité de 10, le programme affiche `Commande livree`. "
            "Avec une quantité nulle, la commande serait refusée "
            "avec le code 1.",
        commonErrors: <String>[
          "Créer un module énorme qui fait tout : on perd l'intérêt de la "
              "modularité.",
          "Ignorer le code de retour du module.",
          "Faire communiquer les modules par des variables globales au lieu "
              "des paramètres USING.",
        ],
        exercisePrompt:
            "Ajoutez un module VALIDER-STOCK qui refuse une commande (code 2) "
            "si la quantité dépasse 100, en plus de la validation existante.",
        hint:
            "Appelez les deux modules à la suite ; le code de retour final "
            "doit être celui du module qui échoue.",
        solution:
            "IDENTIFICATION DIVISION.\n"
            "PROGRAM-ID. VALIDER-STOCK.\n"
            "DATA DIVISION.\n"
            "LINKAGE SECTION.\n"
            "01 P-CODE-PRODUIT PIC X(6).\n"
            "01 P-QUANTITE     PIC 9(3).\n"
            "01 P-CODE-RETOUR  PIC 9.\n"
            "PROCEDURE DIVISION USING P-CODE-PRODUIT P-QUANTITE "
            "P-CODE-RETOUR.\n"
            "    IF P-QUANTITE > 100\n"
            "        MOVE 2 TO P-CODE-RETOUR\n"
            "    ELSE\n"
            "        MOVE 0 TO P-CODE-RETOUR\n"
            "    END-IF.\n"
            "    GOBACK.\n"
            "\n"
            "*> Dans GESTION-COMMANDE, ajoutez après le premier CALL :\n"
            "*>     IF CODE-RETOUR = 0\n"
            "*>         CALL \"VALIDER-STOCK\"\n"
            "*>             USING CODE-PRODUIT QUANTITE CODE-RETOUR\n"
            "*>         END-CALL\n"
            "*>     END-IF.",
        summary:
            "Un programme modulaire répartit les responsabilités dans des "
            "sous-programmes qui communiquent par CALL/USING et renvoient un "
            "code de retour. Le programme principal orchestre et décide.",
      ),
      Lesson(
        id: 'level10.lesson5',
        title: 'Bonnes pratiques professionnelles',
        objectives: <String>[
          'Nommer clairement les identifiants',
          'Écrire du code structuré avec PERFORM',
          'Documenter et lire un programme facilement',
        ],
        explanation:
            "Un programme professionnel n'est pas seulement correct : il doit "
            "être compréhensible par d'autres développeurs, parfois des années "
            "plus tard. Les bonnes pratiques COBOL incluent :\n"
            "- des noms explicites (TOTAL-FACTURE plutôt que TF) ;\n"
            "- une structure par paragraphes avec PERFORM, jamais de GO TO "
            "en cascade ;\n"
            "- des commentaires utiles, pas des banalités ;\n"
            "- une seule tâche par paragraphe ;\n"
            "- des vérifications systématiques (FILE STATUS, codes de "
            "retour).",
        analogy:
            "Écrire du code propre, c'est comme ranger un atelier : chaque "
            "outil à sa place, étiqueté. On perd un peu de temps à ranger, "
            "mais on en gagne énormément quand il faut retrouver un outil "
            "d'urgence, en pleine nuit de production.",
        syntax:
            "Structure type d'un programme propre :\n"
            "```\n"
            "PROCEDURE DIVISION.\n"
            "    PERFORM INITIALISATION.\n"
            "    PERFORM TRAITEMENT.\n"
            "    PERFORM FIN-PROGRAMME.\n"
            "    STOP RUN.\n"
            "\n"
            "INITIALISATION.\n"
            "    MOVE ZERO TO COMPTEUR.\n"
            "\n"
            "TRAITEMENT.\n"
            "    ADD 1 TO COMPTEUR.\n"
            "\n"
            "FIN-PROGRAMME.\n"
            "    DISPLAY \"Fin\".\n"
            "```",
        example:
            "IDENTIFICATION DIVISION.\n"
            "PROGRAM-ID. TRAITEMENT-FACTURES.\n"
            "DATA DIVISION.\n"
            "WORKING-STORAGE SECTION.\n"
            "01 COMPTEUR-FACTURES PIC 9(4) VALUE ZERO.\n"
            "PROCEDURE DIVISION.\n"
            "    PERFORM INITIALISATION.\n"
            "    PERFORM TRAITEMENT.\n"
            "    PERFORM FIN-PROGRAMME.\n"
            "    STOP RUN.\n"
            "\n"
            "INITIALISATION.\n"
            "    DISPLAY \"Debut du traitement\".\n"
            "    MOVE ZERO TO COMPTEUR-FACTURES.\n"
            "\n"
            "TRAITEMENT.\n"
            "    ADD 1 TO COMPTEUR-FACTURES.\n"
            "    DISPLAY \"Facture traitee: \" COMPTEUR-FACTURES.\n"
            "\n"
            "FIN-PROGRAMME.\n"
            "    DISPLAY \"Fin du traitement\".\n"
            "    DISPLAY \"Total: \" COMPTEUR-FACTURES.",
        lineByLine:
            "**PERFORM INITIALISATION / TRAITEMENT / FIN-PROGRAMME.** : le "
            "corps du programme se lit comme une table des matières : on sait "
            "tout de suite ce qu'il fait.\n"
            "**INITIALISATION.** : une tâche unique : préparer les données.\n"
            "**TRAITEMENT.** : la tâche principale, isolée dans son "
            "paragraphe.\n"
            "**FIN-PROGRAMME.** : le bilan et la fin.\n"
            "Chaque paragraphe a un nom explicite et ne fait qu'une chose. "
            "Le programme se lit du haut vers le bas, sans saut de GO TO.",
        expectedOutput:
            "Le programme affiche `Debut du traitement`, "
            "`Facture traitee: 0001`, `Fin du traitement` et `Total: 0001`.",
        commonErrors: <String>[
          "Utiliser GO TO pour se promener dans le code : illisible et "
              "fragile.",
          "Nommer les paragraphes P1, P2, P3 : ils ne veulent rien dire.",
          "Commenter ce que fait une instruction (DISPLAY affiche) au lieu "
              "de pourquoi elle est là.",
        ],
        exercisePrompt:
            "Réécrivez le programme suivant en version structurée : trois "
            "paragraphes nommés avec PERFORM, sans GO TO.",
        hint:
            "Le GO TO POINT-A se transforme en PERFORM qui appelle le "
            "paragraphe cible.",
        solution:
            "IDENTIFICATION DIVISION.\n"
            "PROGRAM-ID. VERSION-PROPRE.\n"
            "DATA DIVISION.\n"
            "WORKING-STORAGE SECTION.\n"
            "01 COMPTEUR PIC 9(3) VALUE ZERO.\n"
            "PROCEDURE DIVISION.\n"
            "    PERFORM DEMARRAGE.\n"
            "    PERFORM 3 TIMES\n"
            "        ADD 1 TO COMPTEUR\n"
            "        PERFORM TRAITER-ETAPE\n"
            "    END-PERFORM.\n"
            "    PERFORM BILAN.\n"
            "    STOP RUN.\n"
            "\n"
            "DEMARRAGE.\n"
            "    DISPLAY \"Demarrage du traitement\".\n"
            "\n"
            "TRAITER-ETAPE.\n"
            "    DISPLAY \"Etape \" COMPTEUR \" effectuee\".\n"
            "\n"
            "BILAN.\n"
            "    DISPLAY \"Bilan: \" COMPTEUR \" etapes\".\n"
            "    IF COMPTEUR > 0\n"
            "        DISPLAY \"Traitement reussi\"\n"
            "    END-IF.",
        summary:
            "Les bonnes pratiques COBOL : noms explicites, paragraphes à "
            "tâche unique, structure par PERFORM, commentaires utiles et "
            "vérifications systématiques. Le code doit se lire comme un "
            "livre.",
      ),
    ],
  ),
  Level(
    id: 'level11',
    number: 11,
    title: 'Batch et entreprise',
    subtitle: 'Traitements en masse pour les entreprises',
    description:
        "Découvrez le monde du batch : traiter des fichiers volumineux, "
        "générer des rapports et réaliser des traitements comptables et "
        "bancaires en masse.",
    lessons: <Lesson>[
      Lesson(
        id: 'level11.lesson1',
        title: 'Les traitements batch',
        objectives: <String>[
          'Comprendre la différence entre batch et interactif',
          'Connaître le schéma entrée → traitement → sortie',
          'Écrire un traitement batch complet',
        ],
        explanation:
            "Un traitement **batch** traite de grandes quantités de données "
            "sans intervention humaine, dans l'ordre, du début à la fin. Il "
            "se distingue du mode **interactif** (saisie à l'écran) où un "
            "utilisateur attend une réponse immédiate.\n"
            "Le schéma classique d'un batch : un fichier d'**entrée** est lu "
            "ligne à ligne, chaque enregistrement est **traité** selon une "
            "règle de gestion, et les résultats sont écrits dans un fichier "
            "de **sortie** ou un rapport. Les relevés bancaires, les factures "
            "mensuelles et les paies sont des traitements batch typiques.",
        analogy:
            "Le batch, c'est la machine à laver industrielle : on charge "
            "d'un côté des milliers de draps (les données), on lance le cycle "
            "sans surveiller, et de l'autre côté sortent des draps propres "
            "pliés (les résultats). Personne n'appuie sur le bouton pour "
            "chaque drap.",
        syntax:
            "Schéma d'un batch :\n"
            "```\n"
            "OPEN INPUT FICHIER-ENTREE\n"
            "     OUTPUT FICHIER-SORTIE.\n"
            "PERFORM UNTIL FIN-FICHIER\n"
            "    READ FICHIER-ENTREE\n"
            "        AT END SET FIN-FICHIER TO TRUE\n"
            "        NOT AT END\n"
            "            PERFORM TRAITER-ENREGISTREMENT\n"
            "    END-READ\n"
            "END-PERFORM.\n"
            "CLOSE FICHIER-ENTREE FICHIER-SORTIE.\n"
            "```",
        example:
            "IDENTIFICATION DIVISION.\n"
            "PROGRAM-ID. LOT-JOURNAL.\n"
            "ENVIRONMENT DIVISION.\n"
            "INPUT-OUTPUT SECTION.\n"
            "FILE-CONTROL.\n"
            "    SELECT FICHIER-ENTREE\n"
            "        ASSIGN TO \"transactions.txt\"\n"
            "        ORGANIZATION IS LINE SEQUENTIAL.\n"
            "    SELECT FICHIER-SORTIE\n"
            "        ASSIGN TO \"resume.txt\"\n"
            "        ORGANIZATION IS LINE SEQUENTIAL.\n"
            "DATA DIVISION.\n"
            "FILE SECTION.\n"
            "FD FICHIER-ENTREE.\n"
            "01 ENREG-TRANSACTION.\n"
            "    05 NUMERO-TRANSACTION  PIC 9(6).\n"
            "    05 MONTANT-TRANSACTION PIC 9(5)V99.\n"
            "FD FICHIER-SORTIE.\n"
            "01 ENREG-SORTIE PIC X(40).\n"
            "WORKING-STORAGE SECTION.\n"
            "01 COMPTEUR PIC 9(4) VALUE ZERO.\n"
            "01 FLAG-FIN PIC 9 VALUE ZERO.\n"
            "    88 FIN-FICHIER VALUE 1.\n"
            "PROCEDURE DIVISION.\n"
            "    OPEN INPUT FICHIER-ENTREE\n"
            "         OUTPUT FICHIER-SORTIE.\n"
            "    PERFORM UNTIL FIN-FICHIER\n"
            "        READ FICHIER-ENTREE\n"
            "            AT END SET FIN-FICHIER TO TRUE\n"
            "            NOT AT END\n"
            "                ADD 1 TO COMPTEUR\n"
            "                STRING \"Transaction \" NUMERO-TRANSACTION\n"
            "                    \" traitee\"\n"
            "                    INTO ENREG-SORTIE\n"
            "                END-STRING\n"
            "                WRITE ENREG-SORTIE\n"
            "        END-READ\n"
            "    END-PERFORM.\n"
            "    CLOSE FICHIER-ENTREE FICHIER-SORTIE.\n"
            "    DISPLAY \"Transactions traitees: \" COMPTEUR.\n"
            "    STOP RUN.",
        lineByLine:
            "**OPEN INPUT FICHIER-ENTREE OUTPUT FICHIER-SORTIE.** : on "
            "prépare les deux fichiers du batch : la source et la "
            "destination.\n"
            "**PERFORM UNTIL FIN-FICHIER** : la boucle du batch, parcourt "
            "tout le fichier d'entrée.\n"
            "**NOT AT END** : pour chaque enregistrement valide, on "
            "incrémente le compteur, on construit la ligne de sortie avec "
            "STRING et on l'écrit.\n"
            "**CLOSE FICHIER-ENTREE FICHIER-SORTIE.** : on ferme les deux "
            "fichiers ensemble.\n"
            "**DISPLAY \"Transactions traitees: \" COMPTEUR.** : le rapport "
            "de fin de traitement.",
        expectedOutput:
            "Pour un fichier de trois transactions, le programme écrit trois "
            "lignes dans resume.txt et affiche `Transactions traitees: 3`.",
        commonErrors: <String>[
          "Ouvrir le fichier de sortie en INPUT : l'écriture est interdite.",
          "Oublier le compteur : aucun bilan de fin de traitement.",
          "Confondre le fichier d'entrée et le fichier de sortie dans le "
              "READ.",
        ],
        exercisePrompt:
            "Modifiez le batch pour écrire dans resume.txt uniquement les "
            "transactions dont le montant dépasse 100.",
        hint:
            "Ajoutez un IF MONTANT-TRANSACTION > 100 autour du STRING et du "
            "WRITE.",
        solution:
            "Dans la boucle du programme LOT-JOURNAL, remplacez le bloc "
            "NOT AT END par :\n"
            "```\n"
            "            NOT AT END\n"
            "                IF MONTANT-TRANSACTION > 100\n"
            "                    ADD 1 TO COMPTEUR\n"
            "                    STRING \"Transaction \" NUMERO-TRANSACTION\n"
            "                        \" traitee\"\n"
            "                        INTO ENREG-SORTIE\n"
            "                    END-STRING\n"
            "                    WRITE ENREG-SORTIE\n"
            "                END-IF\n"
            "```",
        summary:
            "Un batch lit un fichier d'entrée, traite chaque enregistrement "
            "dans l'ordre, écrit des résultats et produit un bilan. C'est le "
            "cœur des traitements de masse en entreprise.",
      ),
      Lesson(
        id: 'level11.lesson2',
        title: 'Traitement de fichiers volumineux',
        objectives: <String>[
          'Comprendre l\u2019importance du traitement séquentiel',
          'Traiter un enregistrement à la fois sans tout charger',
          'Calculer des totaux sur des millions de lignes',
        ],
        explanation:
            "Les fichiers d'entreprise peuvent contenir des millions "
            "d'enregistrements. La règle d'or du batch : ne jamais tout "
            "charger en mémoire. On **lit, on traite, on oublie** : chaque "
            "enregistrement est traité puis remplacé par le suivant. La "
            "mémoire utilisée reste constante, quel que soit le volume. "
            "C'est le principe du traitement **séquentiel**.\n"
            "Les compteurs et totaux en WORKING-STORAGE accumulent les "
            "résultats au fil de la lecture. Un programme qui additionne "
            "un million de montants n'occupe jamais plus qu'un seul "
            "enregistrement en mémoire.",
        analogy:
            "C'est le compteur de l'autoroute à péage : la barrière traite "
            "chaque voiture, l'enregistre dans son compteur, puis passe à la "
            "suivante. Jamais toutes les voitures de l'autoroute ne sont "
            "garées dans le péage en même temps. Le compteur, lui, retient le "
            "total de la journée.",
        syntax:
            "Accumulation d'un total :\n"
            "```\n"
            "01 TOTAL-GENERAL PIC 9(12)V99 VALUE ZERO.\n"
            "01 NB-LIGNES     PIC 9(8) VALUE ZERO.\n"
            "...\n"
            "NOT AT END\n"
            "    ADD 1 TO NB-LIGNES\n"
            "    ADD MONTANT TO TOTAL-GENERAL\n"
            "```",
        example:
            "IDENTIFICATION DIVISION.\n"
            "PROGRAM-ID. TOTAL-MASSE.\n"
            "ENVIRONMENT DIVISION.\n"
            "INPUT-OUTPUT SECTION.\n"
            "FILE-CONTROL.\n"
            "    SELECT FICHIER-VENTES\n"
            "        ASSIGN TO \"ventes.txt\"\n"
            "        ORGANIZATION IS LINE SEQUENTIAL.\n"
            "DATA DIVISION.\n"
            "FILE SECTION.\n"
            "FD FICHIER-VENTES.\n"
            "01 ENREG-VENTE.\n"
            "    05 PRODUIT-VENTE   PIC X(15).\n"
            "    05 QUANTITE-VENTE  PIC 9(5).\n"
            "    05 PRIX-VENTE      PIC 9(5)V99.\n"
            "WORKING-STORAGE SECTION.\n"
            "01 TOTAL-GENERAL PIC 9(12)V99 VALUE ZERO.\n"
            "01 NB-LIGNES     PIC 9(8) VALUE ZERO.\n"
            "01 FLAG-FIN PIC 9 VALUE ZERO.\n"
            "    88 FIN-FICHIER VALUE 1.\n"
            "PROCEDURE DIVISION.\n"
            "    OPEN INPUT FICHIER-VENTES.\n"
            "    PERFORM UNTIL FIN-FICHIER\n"
            "        READ FICHIER-VENTES\n"
            "            AT END SET FIN-FICHIER TO TRUE\n"
            "            NOT AT END\n"
            "                ADD 1 TO NB-LIGNES\n"
            "                COMPUTE TOTAL-GENERAL = TOTAL-GENERAL\n"
            "                    + QUANTITE-VENTE * PRIX-VENTE\n"
            "        END-READ\n"
            "    END-PERFORM.\n"
            "    CLOSE FICHIER-VENTES.\n"
            "    DISPLAY \"Lignes lues: \" NB-LIGNES.\n"
            "    DISPLAY \"Total general: \" TOTAL-GENERAL.\n"
            "    STOP RUN.",
        lineByLine:
            "**COMPUTE TOTAL-GENERAL = TOTAL-GENERAL + QUANTITE-VENTE * "
            "PRIX-VENTE.** : pour chaque ligne, on ajoute au total le produit "
            "de la quantité par le prix. Le total grossit à chaque "
            "enregistrement.\n"
            "**NB-LIGNES** compte les enregistrements : utile pour vérifier "
            "que rien n'a été perdu.\n"
            "**PIC 9(12)V99** : un total capable de contenir de très grands "
            "montants (12 chiffres + 2 décimales), dimensionné pour des "
            "volumes massifs.\n"
            "La mémoire est constante : un seul enregistrement occupe la "
            "zone de lecture.",
        expectedOutput:
            "Le programme affiche le nombre de lignes lues et le total "
            "général des ventes, par exemple `Lignes lues: 1000000` et "
            "`Total general: 245800042.50`.",
        commonErrors: <String>[
          "Tenter de charger tout le fichier dans un tableau : la mémoire "
              "dépasse pour les gros volumes.",
          "Utiliser un PIC trop petit pour le total : débordement et "
              "résultats faux.",
          "Oublier d'initialiser les totaux à ZERO.",
        ],
        exercisePrompt:
            "Écrivez un programme qui compte le nombre de lignes du fichier "
            "ventes.txt et le nombre de lignes dont la quantité est "
            "strictement supérieure à 1000.",
        hint:
            "Deux compteurs en WORKING-STORAGE ; incrémentez le second "
            "uniquement sous condition.",
        solution:
            "IDENTIFICATION DIVISION.\n"
            "PROGRAM-ID. COMPTER-LIGNES.\n"
            "ENVIRONMENT DIVISION.\n"
            "INPUT-OUTPUT SECTION.\n"
            "FILE-CONTROL.\n"
            "    SELECT FICHIER-VENTES\n"
            "        ASSIGN TO \"ventes.txt\"\n"
            "        ORGANIZATION IS LINE SEQUENTIAL.\n"
            "DATA DIVISION.\n"
            "FILE SECTION.\n"
            "FD FICHIER-VENTES.\n"
            "01 ENREG-VENTE.\n"
            "    05 PRODUIT-VENTE   PIC X(15).\n"
            "    05 QUANTITE-VENTE  PIC 9(5).\n"
            "    05 PRIX-VENTE      PIC 9(5)V99.\n"
            "WORKING-STORAGE SECTION.\n"
            "01 NB-LIGNES    PIC 9(8) VALUE ZERO.\n"
            "01 NB-QUANTITES PIC 9(8) VALUE ZERO.\n"
            "01 FLAG-FIN PIC 9 VALUE ZERO.\n"
            "    88 FIN-FICHIER VALUE 1.\n"
            "PROCEDURE DIVISION.\n"
            "    OPEN INPUT FICHIER-VENTES.\n"
            "    PERFORM UNTIL FIN-FICHIER\n"
            "        READ FICHIER-VENTES\n"
            "            AT END SET FIN-FICHIER TO TRUE\n"
            "            NOT AT END\n"
            "                ADD 1 TO NB-LIGNES\n"
            "                IF QUANTITE-VENTE > 1000\n"
            "                    ADD 1 TO NB-QUANTITES\n"
            "                END-IF\n"
            "        END-READ\n"
            "    END-PERFORM.\n"
            "    CLOSE FICHIER-VENTES.\n"
            "    DISPLAY \"Lignes: \" NB-LIGNES.\n"
            "    DISPLAY \"Quantites > 1000: \" NB-QUANTITES.\n"
            "    STOP RUN.",
        summary:
            "Le traitement séquentiel lit un enregistrement, le traite, puis "
            "passe au suivant : la mémoire reste constante même pour des "
            "millions de lignes. Les totaux et compteurs accumulent les "
            "résultats.",
      ),
      Lesson(
        id: 'level11.lesson3',
        title: 'Génération de rapports',
        objectives: <String>[
          'Écrire des lignes de rapport dans un fichier de sortie',
          'Mettre en forme un rapport avec un en-tête et des totaux',
          'Produire des rapports lisibles pour la gestion',
        ],
        explanation:
            "Le résultat final de beaucoup de batches est un **rapport** : un "
            "fichier de sortie structuré avec un en-tête, des lignes de "
            "détail et des totaux. Le rapport est ensuite imprimé ou archivé "
            "pour la direction, la comptabilité ou l'audit.\n"
            "Un bon rapport présente : un titre et la date en tête, une ligne "
            "par enregistrement, puis un total final. La mise en forme se "
            "fait en construisant chaque ligne dans une zone PIC X(80) avant "
            "de l'écrire.",
        analogy:
            "Le rapport, c'est le bulletin de notes trimestriel : une page de "
            "garde avec le nom de l'école et la date, une ligne par matière, "
            "et en bas la moyenne générale. La direction lit les totaux ; "
            "l'audit relit les lignes.",
        syntax:
            "Construire et écrire une ligne :\n"
            "```\n"
            "01 LIGNE-RAPPORT PIC X(80).\n"
            "...\n"
            "    MOVE \"RAPPORT DE STOCK\" TO LIGNE-RAPPORT.\n"
            "    WRITE LIGNE-RAPPORT.\n"
            "```",
        example:
            "IDENTIFICATION DIVISION.\n"
            "PROGRAM-ID. RAPPORT-STOCK.\n"
            "ENVIRONMENT DIVISION.\n"
            "INPUT-OUTPUT SECTION.\n"
            "FILE-CONTROL.\n"
            "    SELECT FICHIER-STOCK\n"
            "        ASSIGN TO \"stock.txt\"\n"
            "        ORGANIZATION IS LINE SEQUENTIAL.\n"
            "    SELECT FICHIER-RAPPORT\n"
            "        ASSIGN TO \"rapport.txt\"\n"
            "        ORGANIZATION IS LINE SEQUENTIAL.\n"
            "DATA DIVISION.\n"
            "FILE SECTION.\n"
            "FD FICHIER-STOCK.\n"
            "01 ENREG-ARTICLE.\n"
            "    05 REF-ARTICLE   PIC X(8).\n"
            "    05 QUANTITE-ART  PIC 9(6).\n"
            "FD FICHIER-RAPPORT.\n"
            "01 LIGNE-RAPPORT PIC X(80).\n"
            "WORKING-STORAGE SECTION.\n"
            "01 FLAG-FIN PIC 9 VALUE ZERO.\n"
            "    88 FIN-FICHIER VALUE 1.\n"
            "01 TOTAL-STOCK PIC 9(9) VALUE ZERO.\n"
            "PROCEDURE DIVISION.\n"
            "    OPEN INPUT FICHIER-STOCK OUTPUT FICHIER-RAPPORT.\n"
            "    PERFORM EN-TETE.\n"
            "    PERFORM UNTIL FIN-FICHIER\n"
            "        READ FICHIER-STOCK\n"
            "            AT END SET FIN-FICHIER TO TRUE\n"
            "            NOT AT END\n"
            "                ADD QUANTITE-ART TO TOTAL-STOCK\n"
            "                MOVE REF-ARTICLE TO LIGNE-RAPPORT\n"
            "                WRITE LIGNE-RAPPORT\n"
            "        END-READ\n"
            "    END-PERFORM.\n"
            "    PERFORM PIED-DE-PAGE.\n"
            "    CLOSE FICHIER-STOCK FICHIER-RAPPORT.\n"
            "    STOP RUN.\n"
            "\n"
            "EN-TETE.\n"
            "    MOVE \"RAPPORT DE STOCK - 16/08/2026\" TO LIGNE-RAPPORT.\n"
            "    WRITE LIGNE-RAPPORT.\n"
            "\n"
            "PIED-DE-PAGE.\n"
            "    MOVE \"TOTAL GENERAL: \" TO LIGNE-RAPPORT.\n"
            "    WRITE LIGNE-RAPPORT.",
        lineByLine:
            "**FICHIER-RAPPORT / LIGNE-RAPPORT PIC X(80).** : un deuxième "
            "fichier, dédié à la sortie du rapport, avec des lignes de 80 "
            "caractères.\n"
            "**PERFORM EN-TETE.** : écrit le titre avant la boucle de "
            "traitement.\n"
            "**ADD QUANTITE-ART TO TOTAL-STOCK** : cumule la quantité au fil "
            "des lignes.\n"
            "**MOVE REF-ARTICLE TO LIGNE-RAPPORT** puis **WRITE** : chaque "
            "référence devient une ligne du rapport.\n"
            "**PERFORM PIED-DE-PAGE.** : après le parcours, écrit la ligne "
            "de total final.",
        expectedOutput:
            "rapport.txt contient le titre `RAPPORT DE STOCK - 16/08/2026`, "
            "une ligne par référence d'article, puis `TOTAL GENERAL: ` suivi "
            "du total des quantités.",
        commonErrors: <String>[
          "Réutiliser LIGNE-RAPPORT sans le MOVE : des restes de la ligne "
              "précédente subsistent.",
          "Écrire les lignes de rapport dans le fichier d'entrée au lieu du "
              "fichier de sortie.",
          "Oublier le total final : le rapport n'a pas de bilan.",
        ],
        exercisePrompt:
            "Ajoutez au rapport une ligne qui affiche le nombre total "
            "d'articles traités, sous la ligne du total général.",
        hint:
            "Ajoutez un compteur NB-ARTICLES incrémenté dans la boucle, puis "
            "un MOVE/WRITE supplémentaire dans PIED-DE-PAGE.",
        solution:
            "Dans PIED-DE-PAGE, après la ligne TOTAL GENERAL, ajoutez :\n"
            "```\n"
            "    MOVE \"NOMBRE D'ARTICLES: \" TO LIGNE-RAPPORT.\n"
            "    WRITE LIGNE-RAPPORT.\n"
            "```\n"
            "Et dans la boucle NOT AT END, incrémentez un compteur :\n"
            "```\n"
            "                ADD 1 TO NB-ARTICLES\n"
            "```\n"
            "en déclarant `01 NB-ARTICLES PIC 9(6) VALUE ZERO.` dans "
            "WORKING-STORAGE.",
        summary:
            "Un rapport se compose d'un en-tête, de lignes de détail et d'un "
            "pied de page avec les totaux. Chaque ligne est construite dans "
            "une zone PIC X(80) puis écrite dans le fichier de rapport.",
      ),
      Lesson(
        id: 'level11.lesson4',
        title: 'Traitements comptables et bancaires',
        objectives: <String>[
          'Comprendre les montants à décimales avec PIC V99',
          'Additionner des débits et des crédits',
          'Calculer et contrôler un solde',
        ],
        explanation:
            "Les traitements comptables et bancaires exigent une grande "
            "précision. Les montants utilisent le **PIC 9(n)V99** : le V "
            "désigne la virgule implicite, sans occuper de caractère. Les "
            "débits et les crédits sont additionnés séparément, puis le "
            "**solde** est la différence. Un livre de comptes est équilibré "
            "quand la somme des débits égale la somme des crédits.\n"
            "Pour les soldes qui peuvent être négatifs (découverts), on "
            "utilise **PIC S9(n)V99** : le S autorise le signe. Un traitement "
            "bancaire calcule les totaux du jour, contrôle l'équilibre et "
            "produit un rapport d'écarts éventuels.",
        analogy:
            "Le traitement comptable, c'est la caisse d'une boutique à la "
            "fermeture : on compte les entrées d'argent (les débits), les "
            "sorties (les crédits), et on vérifie que le solde correspond à "
            "ce qu'il y a dans le tiroir. Si ça ne colle pas, on cherche où "
            "est l'erreur avant de fermer.",
        syntax:
            "Montants monétaires :\n"
            "```\n"
            "01 MONTANT-DEBIT  PIC 9(7)V99.   *> sans signe\n"
            "01 SOLDE          PIC S9(13)V99. *> avec signe\n"
            "```\n"
            "Équilibre d'un livre :\n"
            "```\n"
            "IF TOTAL-DEBIT = TOTAL-CREDIT\n"
            "    DISPLAY \"Livre equilibre\"\n"
            "ELSE\n"
            "    COMPUTE SOLDE = TOTAL-DEBIT - TOTAL-CREDIT\n"
            "    DISPLAY \"Ecart de: \" SOLDE\n"
            "END-IF.\n"
            "```",
        example:
            "IDENTIFICATION DIVISION.\n"
            "PROGRAM-ID. EQUILIBRE.\n"
            "ENVIRONMENT DIVISION.\n"
            "INPUT-OUTPUT SECTION.\n"
            "FILE-CONTROL.\n"
            "    SELECT FICHIER-ECRITURES\n"
            "        ASSIGN TO \"ecritures.txt\"\n"
            "        ORGANIZATION IS LINE SEQUENTIAL.\n"
            "DATA DIVISION.\n"
            "FILE SECTION.\n"
            "FD FICHIER-ECRITURES.\n"
            "01 ENREG-ECRITURE.\n"
            "    05 LIBELLE-ECRITURE PIC X(25).\n"
            "    05 DEBIT-ECRITURE   PIC 9(7)V99.\n"
            "    05 CREDIT-ECRITURE  PIC 9(7)V99.\n"
            "WORKING-STORAGE SECTION.\n"
            "01 TOTAL-DEBIT  PIC 9(12)V99 VALUE ZERO.\n"
            "01 TOTAL-CREDIT PIC 9(12)V99 VALUE ZERO.\n"
            "01 SOLDE        PIC S9(13)V99 VALUE ZERO.\n"
            "01 FLAG-FIN PIC 9 VALUE ZERO.\n"
            "    88 FIN-FICHIER VALUE 1.\n"
            "PROCEDURE DIVISION.\n"
            "    OPEN INPUT FICHIER-ECRITURES.\n"
            "    PERFORM UNTIL FIN-FICHIER\n"
            "        READ FICHIER-ECRITURES\n"
            "            AT END SET FIN-FICHIER TO TRUE\n"
            "            NOT AT END\n"
            "                ADD DEBIT-ECRITURE  TO TOTAL-DEBIT\n"
            "                ADD CREDIT-ECRITURE TO TOTAL-CREDIT\n"
            "        END-READ\n"
            "    END-PERFORM.\n"
            "    CLOSE FICHIER-ECRITURES.\n"
            "    COMPUTE SOLDE = TOTAL-DEBIT - TOTAL-CREDIT.\n"
            "    DISPLAY \"Total debit:  \" TOTAL-DEBIT.\n"
            "    DISPLAY \"Total credit: \" TOTAL-CREDIT.\n"
            "    DISPLAY \"Solde:        \" SOLDE.\n"
            "    IF SOLDE = ZERO\n"
            "        DISPLAY \"Livre equilibre\"\n"
            "    ELSE\n"
            "        DISPLAY \"Attention: livre desequilibre\"\n"
            "    END-IF.\n"
            "    STOP RUN.",
        lineByLine:
            "**05 DEBIT-ECRITURE PIC 9(7)V99. / 05 CREDIT-ECRITURE PIC "
            "9(7)V99.** : chaque écriture a un champ débit et un champ "
            "crédit, avec deux décimales implicites.\n"
            "**ADD DEBIT-ECRITURE TO TOTAL-DEBIT.** : on cumule séparément "
            "les deux colonnes.\n"
            "**COMPUTE SOLDE = TOTAL-DEBIT - TOTAL-CREDIT.** : le solde peut "
            "être négatif grâce au S de son PIC.\n"
            "**IF SOLDE = ZERO ... ELSE ...** : le contrôle d'équilibre du "
            "livre.\n"
            "Les totaux en PIC 9(12)V99 évitent tout débordement pour de "
            "très gros volumes d'écritures.",
        expectedOutput:
            "Pour un livre équilibré : les deux totaux s'affichent, puis "
            "`Solde: 0.00` et `Livre equilibre`. En cas d'écart, le solde "
            "non nul et le message d'alerte apparaissent.",
        commonErrors: <String>[
          "Utiliser PIC 9V99 sans le V : la virgule devient un caractère et "
              "les montants sont décalés.",
          "Oublier le signe S pour un solde négatif : le signe est perdu.",
          "Comparer SOLDE à ZERO avec un PIC 9 au lieu d'un PIC S9.",
        ],
        exercisePrompt:
            "Modifiez le programme pour afficher la différence entre débits "
            "et crédits en valeur absolue (l'écart, toujours positif), puis "
            "le message correspondant.",
        hint:
            "Utilisez FUNCTION ABS sur la différence, ou comparez les deux "
            "totaux avant de soustraire.",
        solution:
            "Après le calcul du solde, remplacez l'affichage par :\n"
            "```\n"
            "    IF SOLDE < ZERO\n"
            "        COMPUTE SOLDE = - SOLDE\n"
            "    END-IF.\n"
            "    DISPLAY \"Ecart absolu: \" SOLDE.\n"
            "```\n"
            "Ou plus simplement, utilisez la fonction intrinsèque :\n"
            "```\n"
            "    COMPUTE SOLDE = FUNCTION ABS(TOTAL-DEBIT - TOTAL-CREDIT).\n"
            "    DISPLAY \"Ecart absolu: \" SOLDE.\n"
            "```",
        summary:
            "Les montants bancaires utilisent PIC V99 pour les décimales et "
            "PIC S pour le signe. On totalise débits et crédits séparément, "
            "puis on contrôle l'équilibre du livre avec le solde.",
      ),
    ],
  ),
  Level(
    id: 'level12',
    number: 12,
    title: 'Le mainframe',
    subtitle: 'IBM Z, z/OS et l\u2019écosystème entreprise',
    description:
        "Explorez l'écosystème des mainframes IBM Z : z/OS, datasets, JCL, "
        "VSAM, DB2 et CICS. Autant d'outils qui entourent le COBOL sans être "
        "le langage COBOL lui-même.",
    lessons: <Lesson>[
      Lesson(
        id: 'level12.lesson1',
        title: 'Les mainframes IBM Z',
        objectives: <String>[
          'Comprendre ce qu\u2019est un mainframe',
          'Savoir pourquoi les banques et administrations les utilisent',
          'Situer le rôle du COBOL sur mainframe',
        ],
        explanation:
            "Un **mainframe** est un ordinateur central très puissant, conçu "
            "pour traiter des milliards de transactions sans jamais "
            "s'arrêter. La gamme **IBM Z** est la plus répandue dans les "
            "banques, assurances et administrations. Un mainframe tourne 24 "
            "heures sur 24 et peut héberger des milliers d'applications "
            "simultanément.\n"
            "**Point essentiel : le mainframe est l'ÉCOSYSTÈME dans lequel "
            "tourne le COBOL, ce n'est pas le langage COBOL lui-même.** "
            "COBOL est le langage ; le mainframe est la machine. Le même "
            "programme COBOL peut aussi tourner sur un serveur classique "
            "avec GnuCOBOL, mais c'est sur mainframe que la majorité du "
            "COBOL mondial est exécutée.",
        analogy:
            "Le mainframe, c'est le central téléphonique d'une grande ville "
            "au XXe siècle : des millions d'appels passent par lui chaque "
            "jour, sans interruption. Le COBOL est le langage parlé dans ces "
            "appels. Le central et la langue sont deux choses distinctes.",
        syntax: null,
        example:
            "*> Sur mainframe, la syntaxe COBOL est la même.\n"
            "*> Seul l'environnement change (Enterprise COBOL, z/OS).\n"
            "IDENTIFICATION DIVISION.\n"
            "PROGRAM-ID. BONJOUR-Z.\n"
            "PROCEDURE DIVISION.\n"
            "    DISPLAY \"Bonjour depuis le mainframe\".\n"
            "    STOP RUN.",
        lineByLine:
            "**IDENTIFICATION DIVISION. / PROGRAM-ID. / PROCEDURE DIVISION.** : "
            "la même structure qu'avec GnuCOBOL. Le langage ne change pas.\n"
            "**DISPLAY \"Bonjour depuis le mainframe\".** : l'affichage se "
            "fait ici dans le flux de sortie du job, pas dans un terminal "
            "classique.\n"
            "La machine (le mainframe) et le langage (COBOL) sont deux "
            "couches indépendantes : on programme le COBOL, le mainframe "
            "l'exécute.",
        expectedOutput:
            "Le message `Bonjour depuis le mainframe` apparaît dans le spool "
            "du job, consultable via l'interface de gestion du mainframe.",
        commonErrors: <String>[
          "Confondre COBOL et mainframe : COBOL est un langage, le "
              "mainframe est une machine.",
          "Croire que COBOL ne tourne que sur mainframe : GnuCOBOL le fait "
              "tourner sur PC et serveurs classiques.",
          "Confondre le compileur (Enterprise COBOL sur z/OS, GnuCOBOL "
              "ailleurs) avec le langage.",
        ],
        exercisePrompt:
            "Expliquez en deux phrases la différence entre le langage COBOL "
            "et le mainframe IBM Z.",
        hint:
            "L'un est un langage de programmation, l'autre une machine. "
            "Lequel contient l'autre ?",
        solution:
            "COBOL est le langage de programmation dans lequel les "
            "applications sont écrites. Le mainframe IBM Z est la machine "
            "puissante qui exécute ces applications. Le langage peut tourner "
            "sur d'autres machines ; le mainframe est l'écosystème "
            "historique du COBOL.",
        summary:
            "Les mainframes IBM Z sont des machines centrales ultra-fiables "
            "qui exécutent l'essentiel du COBOL mondial. Important : le "
            "mainframe est l'écosystème d'exécution, pas le langage COBOL "
            "lui-même.",
      ),
      Lesson(
        id: 'level12.lesson2',
        title: 'z/OS',
        objectives: <String>[
          'Comprendre le rôle d\u2019un système d\u2019exploitation mainframe',
          'Découvrir TSO/ISPF et le mode batch',
          'Situer z/OS par rapport au langage COBOL',
        ],
        explanation:
            "**z/OS** est le système d'exploitation des mainframes IBM Z. "
            "C'est lui qui gère la mémoire, les processeurs, les fichiers "
            "et les millions d'utilisateurs. Il est né dans les années 1960 "
            "sous le nom MVS et n'a cessé d'évoluer. Sur z/OS, on travaille "
            "de deux façons :\n"
            "- **TSO/ISPF** : l'environnement interactif pour éditer des "
            "programmes et lancer des commandes à l'écran ;\n"
            "- **le batch** : des traitements lancés automatiquement, "
            "décrits par des fichiers JCL.\n"
            "**Point essentiel : z/OS est un système d'exploitation, "
            "l'écosystème qui héberge COBOL. Ce n'est pas le langage COBOL.** "
            "On écrit le COBOL avec des éditeurs de z/OS, on le compile avec "
            "des outils de z/OS, mais les instructions du programme restent "
            "du COBOL standard.",
        analogy:
            "z/OS est à l'ordinateur central ce que Windows ou Linux sont à "
            "un PC : le système qui fait tourner les programmes. Le COBOL "
            "est, lui, le langage dans lequel on écrit ces programmes. "
            "Changer de système ne change pas la langue du programme.",
        syntax:
            "Les deux mondes de z/OS :\n"
            "```\n"
            "* Mode interactif (TSO/ISPF) :\n"
            "    editer le programme, compiler, tester pas à pas.\n"
            "* Mode batch :\n"
            "    lancer un job (JCL) qui compile et exécute sans ecran.\n"
            "```",
        example:
            "//ETUDJOB   JOB (ACCT1),'ETUDE Z/OS',CLASS=A\n"
            "//COMPILER  EXEC PGM=IGYCRCTL\n"
            "//SYSIN     DD DSN=USER.SOURCE(BONJOUR),DISP=SHR\n"
            "//SYSLIN    DD DSN=&&OBJ,DISP=(NEW,PASS),UNIT=SYSDA\n"
            "//SYSPRINT  DD SYSOUT=*\n"
            "//\n"
            "//BONJOUR   EXEC PGM=BONJOUR\n"
            "//SYSOUT    DD SYSOUT=*\n"
            "//SYSIN     DD DUMMY",
        lineByLine:
            "**//ETUDJOB JOB ...** : déclare le job (le lot de travaux) "
            "auprès du système.\n"
            "**//COMPILER EXEC PGM=IGYCRCTL** : exécute le compileur COBOL "
            "d'Enterprise COBOL. C'est l'équivalent z/OS de `cobc`.\n"
            "**//SYSIN DD DSN=USER.SOURCE(BONJOUR)** : indique où se trouve "
            "le code source.\n"
            "**//BONJOUR EXEC PGM=BONJOUR** : exécute le programme compilé.\n"
            "**//SYSOUT DD SYSOUT=*** : le résultat (le DISPLAY) est dirigé "
            "vers le spool.\n"
            "Tout ceci est du JCL : la façon de piloter l'exécution sur "
            "z/OS, distincte du langage COBOL.",
        expectedOutput:
            "Le job s'exécute et son spool contient le message du programme "
            "BONJOUR, consultable dans le spool système.",
        commonErrors: <String>[
          "Confondre le JCL (la syntaxe de pilotage de z/OS) avec le "
              "langage COBOL.",
          "Croire que le COBOL change selon l'éditeur ou le système : la "
              "syntaxe reste du COBOL.",
          "Oublier que le mainframe gère les programmes via des jobs, pas "
              "via des terminaux ouverts à la main.",
        ],
        exercisePrompt:
            "Dans le job de l'exemple, quelles lignes appartiennent au "
            "système z/OS et quelle ligne exécute réellement du COBOL ?",
        hint:
            "Le COBOL s'exécute quand le programme BONJOUR est lancé ; le "
            "reste pilote z/OS.",
        solution:
            "Toutes les lignes commençant par // sont du JCL, le langage de "
            "pilotage de z/OS. Le COBOL s'exécute au moment où z/OS lance "
            "le programme BONJOUR : le programme lui-même est du COBOL, "
            "mais il est invisible dans le JCL (il se trouve dans le "
            "dataset du code source).",
        summary:
            "z/OS est le système d'exploitation des mainframes IBM Z : il "
            "héberge, compile et exécute le COBOL. TSO/ISPF et le batch "
            "sont ses deux modes d'utilisation. z/OS est l'écosystème, pas "
            "le langage.",
      ),
      Lesson(
        id: 'level12.lesson3',
        title: 'Datasets et PDS',
        objectives: <String>[
          'Comprendre ce qu\u2019est un dataset sur z/OS',
          'Distinguer un dataset séquentiel d\u2019un PDS',
          'Voir comment un programme COBOL accède à un dataset',
        ],
        explanation:
            "Sur z/OS, un fichier s'appelle un **dataset**. Il existe deux "
            "grandes familles :\n"
            "- le **dataset séquentiel** : une longue suite de données, "
            "comme un fichier texte classique ;\n"
            "- le **PDS** (Partitioned Dataset) : un conteneur de "
            "**membres**, chacun étant un fichier à part entière. Les "
            "programmes sources sont rangés dans des PDS, un membre par "
            "programme.\n"
            "Les noms de datasets suivent une convention (ex. "
            "USER.SOURCE.BONJOUR), séparés par des points.\n"
            "**Point essentiel : les datasets sont des fichiers de "
            "l'écosystème z/OS, pas des notions du langage COBOL.** En "
            "COBOL, on manipule toujours des fichiers via SELECT/FD ; c'est "
            "le système qui connecte le nom logique du programme au "
            "dataset physique.",
        analogy:
            "Le dataset séquentiel, c'est un rouleau de papier continu. Le "
            "PDS, c'est un classeur à tiroirs : le classeur entier a un nom, "
            "et chaque tiroir (membre) a son propre nom. Les sources COBOL "
            "sont des fiches rangées dans le tiroir du programmeur.",
        syntax:
            "En COBOL, le fichier logique ne mentionne pas le nom du "
            "dataset : il est relié par le système via une DD (en batch) :\n"
            "```\n"
            "//FICHIER  DD DSN=USER.PAYS.PROD(TAUX),DISP=SHR\n"
            "```\n"
            "Ici, FICHIER est le nom logique utilisé dans le SELECT du "
            "programme COBOL ; USER.PAYS.PROD(TAUX) est le dataset réel.",
        example:
            "IDENTIFICATION DIVISION.\n"
            "PROGRAM-ID. LIRE-PDS.\n"
            "ENVIRONMENT DIVISION.\n"
            "INPUT-OUTPUT SECTION.\n"
            "FILE-CONTROL.\n"
            "    SELECT FICHIER-MEMBRE\n"
            "        ASSIGN TO DD-FICHIER\n"
            "        ORGANIZATION IS SEQUENTIAL.\n"
            "DATA DIVISION.\n"
            "FILE SECTION.\n"
            "FD FICHIER-MEMBRE.\n"
            "01 ENREG-MEMBRE PIC X(80).\n"
            "PROCEDURE DIVISION.\n"
            "    OPEN INPUT FICHIER-MEMBRE.\n"
            "    READ FICHIER-MEMBRE\n"
            "        AT END DISPLAY \"Membre vide\"\n"
            "    END-READ.\n"
            "    DISPLAY ENREG-MEMBRE.\n"
            "    CLOSE FICHIER-MEMBRE.\n"
            "    STOP RUN.",
        lineByLine:
            "**ASSIGN TO DD-FICHIER** : le programme déclare un nom logique "
            "DD-FICHIER. Il ne connaît pas le nom réel du dataset.\n"
            "**ORGANIZATION IS SEQUENTIAL** : un dataset séquentiel ou un "
            "membre de PDS se lit en séquence.\n"
            "**READ / AT END** : la lecture reste exactement ce que vous "
            "avez appris au niveau 9 : le COBOL ne change pas.\n"
            "C'est la DD du JCL qui fait le lien entre le nom logique et le "
            "dataset physique au moment de l'exécution.",
        expectedOutput:
            "Le programme affiche le contenu du membre de PDS pointé par la "
            "DD FICHIER (ou `Membre vide` si le membre est vide).",
        commonErrors: <String>[
          "Mettre le nom du dataset (USER.PAYS...) dans le SELECT : sur "
              "z/OS, c'est la DD qui fait le lien.",
          "Confondre PDS (conteneur de membres) et dataset séquentiel.",
          "Oublier que les datasets relèvent de z/OS, pas de la syntaxe "
              "COBOL.",
        ],
        exercisePrompt:
            "Expliquez quelle partie du système connecte un dataset physique "
            "au nom logique utilisé dans le programme COBOL.",
        hint: "Regardez la ligne //FICHIER DD DSN=... de l'exemple.",
        solution:
            "C'est l'instruction DD (Data Definition) du JCL qui fait le "
            "lien : elle associe le nom logique FICHIER (utilisé par le "
            "SELECT COBOL) au dataset physique USER.PAYS.PROD(TAUX). Le "
            "programme COBOL reste indépendant du nom physique du fichier.",
        summary:
            "Sur z/OS, les fichiers sont des datasets : séquentiels ou "
            "PDS (conteneurs de membres). Le programme COBOL utilise un nom "
            "logique relié au dataset par le JCL. Les datasets sont des "
            "objets de l'écosystème z/OS, pas du langage COBOL.",
      ),
      Lesson(
        id: 'level12.lesson4',
        title: 'JCL : JOB, STEP, JES et spool',
        objectives: <String>[
          'Comprendre le rôle du JCL',
          'Lire un job composé de JOB, EXEC, DD',
          'Découvrir JES et le spool',
        ],
        explanation:
            "Le **JCL** (Job Control Language) est le langage qui pilote les "
            "travaux batch sur z/OS. Ce n'est pas du COBOL : c'est la "
            "manière de dire au système quoi compiler, exécuter, avec quels "
            "fichiers. Un **job** est un lot de travail, découpé en "
            "**steps** (étapes) : chaque step exécute un programme.\n"
            "JES (Job Entry Subsystem) gère la file des jobs : il les "
            "reçoit, les planifie, les exécute et range leurs résultats dans "
            "le **spool**, la zone où l'on consulte les sorties et les "
            "messages. Une instruction **DD** décrit un fichier utilisé par "
            "un step.",
        analogy:
            "Le JCL, c'est le bon de fabrication qui accompagne une "
            "commande dans une usine : il indique la suite d'ateliers à "
            "suivre et quelles pièces fournir à chacun. JES est le "
            "contremaître qui gère la file des commandes. Le spool, c'est le "
            "panier où l'on dépose les bons de sortie consultables par "
            "n'importe qui.",
        syntax:
            "Un job minimal :\n"
            "```\n"
            "//MONJOB   JOB (ACCT),'MA PREMIERE EXP' ,CLASS=A\n"
            "//ETAPE1   EXEC PGM=MONPROGRAMME\n"
            "//SYSOUT   DD SYSOUT=*\n"
            "//\n"
            "```",
        example:
            "//ETUDJOB   JOB (ACCT1),'ETUDIANT COBOL',CLASS=A\n"
            "//COMPILER  EXEC PGM=IGYCRCTL\n"
            "//SYSIN     DD DSN=USER.SOURCE(MONPROG),DISP=SHR\n"
            "//SYSLIB    DD DSN=USER.COPY,DISP=SHR\n"
            "//SYSLIN    DD DSN=&&OBJ,DISP=(NEW,PASS),UNIT=SYSDA\n"
            "//SYSPRINT  DD SYSOUT=*\n"
            "//\n"
            "//LINKER    EXEC PGM=IEWL\n"
            "//SYSLIN    DD DSN=&&OBJ,DISP=(OLD,DELETE)\n"
            "//SYSLMOD   DD DSN=USER.LOAD(MONPROG),DISP=(NEW,CATLG)\n"
            "//SYSPRINT  DD SYSOUT=*\n"
            "//\n"
            "//EXECUTER  EXEC PGM=MONPROG\n"
            "//SYSOUT    DD SYSOUT=*\n"
            "//SYSIN     DD DUMMY",
        lineByLine:
            "**//ETUDJOB JOB ...** : déclare le job et ses attributs "
            "comptables (ACCT1), le commentaire et la classe.\n"
            "**//COMPILER EXEC PGM=IGYCRCTL** : premier step : lancer le "
            "compileur COBOL.\n"
            "**//SYSIN DD DSN=USER.SOURCE(MONPROG)** : le code source est le "
            "membre MONPROG du PDS USER.SOURCE.\n"
            "**//SYSLIN DD DSN=&&OBJ,DISP=(NEW,PASS)** : les objets compilés "
            "sont temporaires (&&OBJ) et transmis au step suivant.\n"
            "**//LINKER EXEC PGM=IEWL** : le linkeur assemble les objets en "
            "programme exécutable.\n"
            "**//EXECUTER EXEC PGM=MONPROG** : dernier step : exécuter le "
            "programme COBOL compilé.\n"
            "**//SYSOUT DD SYSOUT=*** : la sortie du programme est envoyée "
            "au spool, consultable après le job.\n"
            "Tout ceci est du JCL : de l'écosystème z/OS, pas du COBOL.",
        expectedOutput:
            "Le job COMPILE, lie et EXÉCUTE MONPROG. Les messages et "
            "l'affichage du programme se retrouvent dans le spool du job.",
        commonErrors: <String>[
          "Croire que le JCL est une variante de COBOL : c'est le langage "
              "de pilotage de z/OS.",
          "Oublier qu'un step exécute un programme : EXEC PGM=... ",
          "Confondre JES (gestion des jobs) et le spool (stockage des "
              "sorties).",
        ],
        exercisePrompt:
            "Identifiez dans le job de l'exemple les trois étapes "
            "(compileur, linkeur, exécution) et dites où va la sortie de la "
            "dernière.",
        hint:
            "Cherchez les trois lignes EXEC PGM= et la DD SYSOUT=* du "
            "dernier step.",
        solution:
            "Le job a trois steps : COMPILER (IGYCRCTL, le compileur), "
            "LINKER (IEWL, le linkeur) et EXECUTER (MONPROG, le programme "
            "COBOL). La sortie du dernier step est envoyée au spool via "
            "//SYSOUT DD SYSOUT=*, où l'on peut la consulter.",
        summary:
            "Le JCL pilote les jobs batch de z/OS : un job contient des "
            "steps (EXEC) et des fichiers (DD). JES planifie les jobs et le "
            "spool stocke leurs sorties. Le JCL est de l'écosystème z/OS, "
            "pas du langage COBOL.",
      ),
      Lesson(
        id: 'level12.lesson5',
        title: 'VSAM',
        objectives: <String>[
          'Comprendre ce qu\u2019est VSAM',
          'Découvrir les accès indexés',
          'Accéder à un fichier VSAM depuis COBOL',
        ],
        explanation:
            "**VSAM** (Virtual Storage Access Method) est la méthode de "
            "gestion de fichiers à accès structuré des mainframes IBM. C'est "
            "lui qui permet de retrouver un enregistrement par sa clé sans "
            "parcourir tout le fichier. Les principaux types :\n"
            "- **KSDS** (Key-Sequenced) : enregistrements classés et "
            "recherchables par clé ;\n"
            "- **ESDS** : enregistrements dans l'ordre de création ;\n"
            "- **RRDS** : enregistrements à numéros relatifs.\n"
            "**Point essentiel : VSAM est une technologie de stockage de "
            "l'écosystème mainframe, pas une instruction du langage COBOL.** "
            "Le COBOL accède à VSAM à travers SELECT/FD en organisation "
            "INDEXED et une clé d'accès.",
        analogy:
            "VSAM, c'est le standard du bureau de classement moderne : une "
            "fichier avec un index alphabétique. On trouve la fiche du "
            "client PARIS en ouvrant directement la bonne page, sans "
            "relire les milliers de fiches une à une. La clé est le nom "
            "écrit en gros sur l'onglet.",
        syntax:
            "Création VSAM avec IDCAMS :\n"
            "```\n"
            "DEFINE CLUSTER (NAME(USER.CLIENTS.KSDS) INDEXED -\n"
            "  KEYS(6 0) RECORDSIZE(36 36))\n"
            "```\n"
            "Déclaration dans le SELECT COBOL :\n"
            "```\n"
            "ORGANIZATION IS INDEXED\n"
            "ACCESS MODE IS DYNAMIC\n"
            "RECORD KEY IS CLE-VSAM\n"
            "```",
        example:
            "IDENTIFICATION DIVISION.\n"
            "PROGRAM-ID. LIRE-VSAM.\n"
            "ENVIRONMENT DIVISION.\n"
            "INPUT-OUTPUT SECTION.\n"
            "FILE-CONTROL.\n"
            "    SELECT FICHIER-VSAM\n"
            "        ASSIGN TO DD-VSAM\n"
            "        ORGANIZATION IS INDEXED\n"
            "        ACCESS MODE IS DYNAMIC\n"
            "        RECORD KEY IS CLE-VSAM\n"
            "        FILE STATUS IS STATUT-FICHIER.\n"
            "DATA DIVISION.\n"
            "FILE SECTION.\n"
            "FD FICHIER-VSAM.\n"
            "01 ENREG-VSAM.\n"
            "    05 CLE-VSAM      PIC X(6).\n"
            "    05 DONNEES-VSAM  PIC X(30).\n"
            "WORKING-STORAGE SECTION.\n"
            "01 STATUT-FICHIER PIC XX.\n"
            "PROCEDURE DIVISION.\n"
            "    OPEN INPUT FICHIER-VSAM.\n"
            "    MOVE \"000012\" TO CLE-VSAM.\n"
            "    READ FICHIER-VSAM KEY IS CLE-VSAM\n"
            "        INVALID KEY DISPLAY \"Cle introuvable\"\n"
            "        NOT INVALID KEY DISPLAY DONNEES-VSAM\n"
            "    END-READ.\n"
            "    CLOSE FICHIER-VSAM.\n"
            "    STOP RUN.",
        lineByLine:
            "**ORGANIZATION IS INDEXED** : le fichier est indexé (VSAM "
            "KSDS), on ne le lit plus en séquence stricte.\n"
            "**ACCESS MODE IS DYNAMIC** : on peut lire en séquence ou par "
            "clé.\n"
            "**RECORD KEY IS CLE-VSAM** : la clé qui sert à retrouver "
            "l'enregistrement.\n"
            "**MOVE \"000012\" TO CLE-VSAM.** : on prépare la clé recherchée.\n"
            "**READ ... KEY IS CLE-VSAM / INVALID KEY** : lecture directe "
            "par clé ; INVALID KEY se déclenche si la clé n'existe pas.\n"
            "La logique reste du COBOL ; VSAM est la technologie de "
            "stockage derrière.",
        expectedOutput:
            "Si la clé 000012 existe : affichage des données associées. "
            "Sinon : `Cle introuvable`.",
        commonErrors: <String>[
          "Confondre VSAM (technologie de stockage) et l'instruction READ "
              "du COBOL.",
          "Oublier le FILE STATUS : les erreurs VSAM ne sont pas "
              "silencieuses.",
          "Déclarer ORGANIZATION SEQUENTIAL pour un fichier indexé : la "
              "clé n'est pas utilisée.",
        ],
        exercisePrompt:
            "Modifiez le programme pour afficher tous les enregistrements "
            "du fichier VSAM dont la clé commence par 000, en lecture "
            "séquentielle.",
        hint:
            "Utilisez START pour se positionner sur la première clé 000 puis "
            "READ NEXT, ou lisez séquentiellement en filtrant avec IF.",
        solution:
            "Ajoutez une boucle de lecture séquentielle et un test :\n"
            "```\n"
            "    MOVE \"000000\" TO CLE-VSAM.\n"
            "    START FICHIER-VSAM KEY IS >= CLE-VSAM\n"
            "        INVALID KEY DISPLAY \"Aucune cle trouvee\"\n"
            "    END-START.\n"
            "    PERFORM UNTIL STATUT-FICHIER = \"10\"\n"
            "        READ FICHIER-VSAM NEXT\n"
            "            AT END CONTINUE\n"
            "            NOT AT END\n"
            "                IF CLE-VSAM(1:3) = \"000\"\n"
            "                    DISPLAY CLE-VSAM \" \" DONNEES-VSAM\n"
            "                END-IF\n"
            "        END-READ\n"
            "    END-PERFORM.\n"
            "```",
        summary:
            "VSAM est la méthode de stockage indexé des mainframes : KSDS, "
            "ESDS et RRDS. Le COBOL y accède via ORGANIZATION IS INDEXED "
            "et RECORD KEY. VSAM est une technologie de l'écosystème, pas "
            "le langage COBOL.",
      ),
      Lesson(
        id: 'level12.lesson6',
        title: 'DB2 et CICS',
        objectives: <String>[
          'Comprendre le rôle de DB2 et de CICS',
          'Exécuter du SQL embarqué dans du COBOL',
          'Situer ces technologies dans l\u2019écosystème COBOL',
        ],
        explanation:
            "Deux piliers de l'écosystème mainframe travaillent avec COBOL :\n"
            "- **DB2** est la base de données relationnelle des mainframes. "
            "Les programmes COBOL l'interrogent avec du **SQL embarqué** "
            "dans des blocs EXEC SQL ... END-EXEC. Le résultat se vérifie "
            "dans la zone SQLCA (SQLCODE = 0 signifie succès).\n"
            "- **CICS** (Customer Information Control System) gère les "
            "transactions interactives : un utilisateur tape une requête à "
            "l'écran, CICS appelle un programme COBOL et renvoie la "
            "réponse.\n"
            "**Point essentiel : DB2 et CICS font partie de l'écosystème "
            "autour de COBOL, pas du langage COBOL lui-même.** Ils "
            "fournissent les données et les écrans ; COBOL fournit la "
            "logique de traitement.",
        analogy:
            "DB2, c'est la grande bibliothèque centrale où sont rangés tous "
            "les dossiers. CICS, c'est le guichet : le client demande "
            "quelque chose, le guichetier (COBOL) va chercher le dossier à "
            "la bibliothèque (DB2) et rend la réponse au guichet. Le "
            "guichetier parle COBOL, la bibliothèque et le guichet parlent "
            "leurs propres protocoles.",
        syntax:
            "SQL embarqué dans un programme COBOL :\n"
            "```\n"
            "EXEC SQL\n"
            "    SELECT NOM\n"
            "    INTO :CLIENT-NOM\n"
            "    FROM CLIENTS\n"
            "    WHERE CLE = :CLIENT-CLE\n"
            "END-EXEC.\n"
            "```\n"
            "CICS : les appels s'écrivent aussi en EXEC CICS :\n"
            "```\n"
            "EXEC CICS\n"
            "    SEND TEXT FROM (MESSAGE)\n"
            "END-EXEC.\n"
            "```",
        example:
            "IDENTIFICATION DIVISION.\n"
            "PROGRAM-ID. CONSULTATION-DB2.\n"
            "DATA DIVISION.\n"
            "WORKING-STORAGE SECTION.\n"
            "01 CLIENT-CLE PIC X(6).\n"
            "01 CLIENT-NOM PIC X(30).\n"
            "EXEC SQL\n"
            "    INCLUDE SQLCA\n"
            "END-EXEC.\n"
            "PROCEDURE DIVISION.\n"
            "    MOVE \"000042\" TO CLIENT-CLE.\n"
            "    EXEC SQL\n"
            "        SELECT NOM\n"
            "        INTO :CLIENT-NOM\n"
            "        FROM CLIENTS\n"
            "        WHERE CLE = :CLIENT-CLE\n"
            "    END-EXEC.\n"
            "    IF SQLCODE = 0\n"
            "        DISPLAY \"Nom: \" CLIENT-NOM\n"
            "    ELSE\n"
            "        DISPLAY \"Client introuvable (SQLCODE=\" SQLCODE \")\"\n"
            "    END-IF.\n"
            "    STOP RUN.",
        lineByLine:
            "**EXEC SQL INCLUDE SQLCA END-EXEC.** : inclut la zone de "
            "contrôle SQL : le système y rangera le code de retour SQLCODE.\n"
            "**EXEC SQL SELECT ... INTO :CLIENT-NOM ...** : le SQL est "
            "marqué par EXEC SQL / END-EXEC ; les variables COBOL sont "
            "précédées de **:**.\n"
            "**:CLIENT-CLE** : valeur d'entrée (la clé du client).\n"
            "**:CLIENT-NOM** : résultat reçu de la requête.\n"
            "**IF SQLCODE = 0** : SQLCODE 0 signifie que la requête a "
            "réussi. DB2 et le SQL embarqué sont des technologies de "
            "l'écosystème, pas des instructions COBOL natives.",
        expectedOutput:
            "Si le client 000042 existe : `Nom: ...`. Sinon : `Client "
            "introuvable (SQLCODE=100)` (100 = aucune ligne trouvée).",
        commonErrors: <String>[
          "Oublier les deux-points devant les variables COBOL dans le SQL "
              "embarqué.",
          "Confondre SQLCODE = 0 (succès) et SQLCODE = 100 (aucune ligne).",
          "Croire que le SQL et CICS sont du COBOL : ce sont des "
              "technologies de l'écosystème.",
        ],
        exercisePrompt:
            "Dans l'exemple, que signifie SQLCODE = 100 et comment le "
            "programme devrait-il réagir ?",
        hint:
            "SQLCODE 100 signifie qu'aucune ligne ne correspond : le "
            "programme doit traiter ce cas distinctement de l'erreur "
            "technique.",
        solution:
            "SQLCODE = 100 signifie que la requête a réussi mais n'a "
            "retourné aucune ligne (client inexistant). Le programme doit "
            "afficher un message clair, par exemple `Client introuvable`, "
            "sans déclencher une erreur technique, et continuer son "
            "traitement normalement.",
        summary:
            "DB2 (base de données) et CICS (transactions) complètent COBOL "
            "sur mainframe : le SQL embarqué via EXEC SQL et les écrans via "
            "EXEC CICS. Ce sont des technologies de l'écosystème mainframe, "
            "pas le langage COBOL.",
      ),
    ],
  ),
  Level(
    id: 'level13',
    number: 13,
    title: 'Avancé et expertise',
    subtitle: 'Devenir expert COBOL',
    description:
        "Devenez expert : architecture des applications, lecture et "
        "maintenance de vieux programmes, refactoring, performances, tests "
        "et modernisation vers les environnements modernes.",
    lessons: <Lesson>[
      Lesson(
        id: 'level13.lesson1',
        title: 'Architecture des applications COBOL',
        objectives: <String>[
          'Distinguer les couches d\u2019une application COBOL',
          'Comprendre les flux batch et transactionnel',
          'Concevoir des programmes à l\u2019architecture claire',
        ],
        explanation:
            "Une application COBOL professionnelle n'est pas un seul "
            "programme : c'est un ensemble de programmes organisés en "
            "couches. On retrouve généralement :\n"
            "- la **couche de présentation** (écrans CICS ou fichiers de "
            "saisie) ;\n"
            "- la **couche de contrôle** (programmes principaux, batch ou "
            "transactionnel) ;\n"
            "- la **couche métier** (calculs et règles de gestion, dans des "
            "sous-programmes) ;\n"
            "- la **couche de données** (fichiers VSAM, SQL DB2).\n"
            "En batch, le flux est linéaire : entrée → traitement → "
            "sortie. En transactionnel (CICS), le flux est interactif : "
            "écran → programme → réponse.",
        analogy:
            "L'architecture COBOL, c'est un restaurant. En salle, le serveur "
            "(la présentation) prend la commande ; le chef de cuisine (le "
            "contrôle) organise ; les cuisiniers (le métier) exécutent les "
            "recettes ; les réserves (les données) fournissent les "
            "ingrédients. Chaque personne fait son métier, sans tout "
            "mélanger.",
        syntax: null,
        example:
            "IDENTIFICATION DIVISION.\n"
            "PROGRAM-ID. ARCHITECTURE.\n"
            "DATA DIVISION.\n"
            "WORKING-STORAGE SECTION.\n"
            "01 CODE-ENTREE PIC X(10).\n"
            "PROCEDURE DIVISION.\n"
            "    PERFORM RECEVOIR-REQUETE.\n"
            "    PERFORM VALIDER-REQUETE.\n"
            "    PERFORM TRAITER-REQUETE.\n"
            "    PERFORM ENVOYER-REPONSE.\n"
            "    STOP RUN.\n"
            "\n"
            "RECEVOIR-REQUETE.\n"
            "    MOVE \"1234567890\" TO CODE-ENTREE.\n"
            "    DISPLAY \"Requete recue: \" CODE-ENTREE.\n"
            "\n"
            "VALIDER-REQUETE.\n"
            "    IF CODE-ENTREE IS NOT NUMERIC\n"
            "        DISPLAY \"Erreur de validation\"\n"
            "        STOP RUN\n"
            "    END-IF.\n"
            "\n"
            "TRAITER-REQUETE.\n"
            "    DISPLAY \"Traitement en cours\".\n"
            "\n"
            "ENVOYER-REPONSE.\n"
            "    DISPLAY \"Reponse envoyee\".",
        lineByLine:
            "**PERFORM RECEVOIR-REQUETE / VALIDER-REQUETE / TRAITER-REQUETE "
            "/ ENVOYER-REPONSE.** : le programme se lit comme la description "
            "d'un flux d'architecture : réception, validation, traitement, "
            "envoi.\n"
            "**RECEVOIR-REQUETE.** : simule la couche de présentation (ici, "
            "une saisie).\n"
            "**VALIDER-REQUETE.** : la couche de contrôle vérifie les "
            "données.\n"
            "**TRAITER-REQUETE.** : la logique métier.\n"
            "**ENVOYER-REPONSE.** : la sortie vers l'utilisateur.\n"
            "Cette structure en quatre temps se retrouve dans les vraies "
            "applications COBOL, batch comme transactionnelles.",
        expectedOutput:
            "Le programme affiche `Requete recue: 1234567890`, "
            "`Traitement en cours` et `Reponse envoyee`.",
        commonErrors: <String>[
          "Mélanger présentation, contrôle et données dans un seul "
              "paragraphe : le programme devient impossible à maintenir.",
          "Oublier la couche de validation : des données invalides "
              "corrompent le traitement.",
          "Créer des dépendances croisées entre modules au lieu de "
              "couches verticales.",
        ],
        exercisePrompt:
            "Dessinez sur papier l'architecture d'une application de "
            "consultation de solde : quelles couches interviennent et dans "
            "quel ordre ?",
        hint:
            "Partez de l'écran utilisateur et descendez jusqu'à la "
            "donnée : présentation, contrôle, métier, données.",
        solution:
            "1. Couche présentation : l'écran CICS qui montre la demande et "
            "recevra le solde.\n"
            "2. Couche contrôle : le programme principal qui reçoit le "
            "numéro de compte.\n"
            "3. Couche métier : le calcul ou la règle (par exemple, les "
            "agios éventuels).\n"
            "4. Couche données : la lecture du solde dans DB2 ou le "
            "fichier VSAM. La réponse remonte les couches en sens inverse.",
        summary:
            "Une application COBOL est organisée en couches : "
            "présentation, contrôle, métier et données. Le flux batch est "
            "linéaire, le flux transactionnel est interactif. Une bonne "
            "architecture sépare les responsabilités.",
      ),
      Lesson(
        id: 'level13.lesson2',
        title: 'Maintenance et lecture de vieux programmes',
        objectives: <String>[
          'Aborder un vieux programme sans paniquer',
          'Lire un programme dans le bon ordre',
          'Documenter ses découvertes avant de modifier',
        ],
        explanation:
            "Une grande partie du travail COBOL consiste à maintenir des "
            "programmes écrits il y a des dizaines d'années. La méthode de "
            "lecture :\n"
            "1. Lire la division IDENTIFICATION (qui l'a écrit, quand) ;\n"
            "2. Lire la DATA DIVISION : la structure des données est la clé "
            "de tout ;\n"
            "3. Lire la PROCEDURE DIVISION du haut vers le bas, en "
            "repérant les PERFORM ;\n"
            "4. Repérer les instructions inhabituelles (GO TO, ALTER) et "
            "les vérifier soigneusement ;\n"
            "5. Prendre des notes avant de modifier quoi que ce soit.",
        analogy:
            "Lire un vieux programme, c'est déchiffrer un vieux parchemin : "
            "on commence par regarder le titre et la signature, puis on "
            "examine le plan de la carte, et seulement ensuite on suit les "
            "chemins tracés. On n'efface rien avant d'avoir compris "
            "l'ensemble.",
        syntax:
            "Méthode de lecture :\n"
            "```\n"
            "1. IDENTIFICATION -> qui, quand, quoi ?\n"
            "2. DATA DIVISION   -> quelles donnees, quelle structure ?\n"
            "3. PROCEDURE       -> PERFORM : quelles taches ?\n"
            "4. Cas particuliers-> GO TO, ALTER, redefinitions\n"
            "5. Notes           -> schemas avant modification\n"
            "```",
        example:
            "IDENTIFICATION DIVISION.\n"
            "PROGRAM-ID. ANCIEN-PROG.\n"
            "*> Programme historique : mise a jour des soldes.\n"
            "DATA DIVISION.\n"
            "WORKING-STORAGE SECTION.\n"
            "01 WS-SOLDE PIC S9(7)V99 VALUE ZERO.\n"
            "01 WS-LIGNE PIC X(30).\n"
            "PROCEDURE DIVISION.\n"
            "MAIN-PARA.\n"
            "    DISPLAY \"Lecture du programme\".\n"
            "    PERFORM TRAITEMENT.\n"
            "    STOP RUN.\n"
            "TRAITEMENT.\n"
            "    MOVE 1000 TO WS-SOLDE.\n"
            "    ADD 250 TO WS-SOLDE.\n"
            "    MOVE \"Solde: \" TO WS-LIGNE.\n"
            "    DISPLAY WS-LIGNE WS-SOLDE.",
        lineByLine:
            "**ID : `*> Programme historique`** : le commentaire de tête "
            "explique l'objectif général.\n"
            "**WS- : préfixe courant des zones WORKING-STORAGE.** : le nom "
            "des variables aide à comprendre.\n"
            "**MAIN-PARA.** : le paragraphe de départ, suivi d'un PERFORM : "
            "on suit le flux.\n"
            "**TRAITEMENT.** : la logique métier, courte et isolée.\n"
            "La lecture dans l'ordre : identification, données, puis "
            "procédure du haut vers le bas en suivant les PERFORM.",
        expectedOutput:
            "Le programme affiche `Lecture du programme` puis `Solde:` suivi "
            "de `+0001250.00` (signe et zéros de tête compris).",
        commonErrors: <String>[
          "Modifier un programme avant de l'avoir compris entièrement.",
          "Ignorer la DATA DIVISION : la structure des données est la "
              "clé de lecture.",
          "Sauter les commentaires historiques qui expliquent les "
              "choix de gestion.",
        ],
        exercisePrompt:
            "Lisez le programme de l'exemple et expliquez en une phrase ce "
            "qu'il fait, sans l'exécuter.",
        hint: "Suivez le PERFORM : que se passe-t-il dans TRAITEMENT ?",
        solution:
            "Le programme initialise un solde à 1000, y ajoute 250 et "
            "affiche le résultat. Il calcule donc un nouveau solde à "
            "partir d'un solde initial et d'une augmentation.",
        summary:
            "Lire un vieux programme : identification, données, procédure, "
            "cas particuliers, notes. On ne modifie jamais avant d'avoir "
            "compris. La maintenance commence par la lecture méthodique.",
      ),
      Lesson(
        id: 'level13.lesson3',
        title: 'Refactoring',
        objectives: <String>[
          'Identifier le code difficile à maintenir',
          'Remplacer les GO TO par des PERFORM',
          'Refactorer sans changer le comportement',
        ],
        explanation:
            "Le **refactoring** consiste à améliorer la structure d'un "
            "programme sans changer son comportement. Les vieux programmes "
            "utilisent souvent des **GO TO** en cascade qui rendent le flux "
            "illisible. On les remplace par des **PERFORM** : chaque bloc "
            "deviendra un paragraphe nommé. On découpe aussi les paragraphes "
            "trop longs, on renomme les variables obscures et on supprime "
            "le code mort (jamais exécuté).\n"
            "Règle d'or : après chaque étape, recompiler et comparer les "
            "résultats avec ceux d'avant. Si la sortie change, le "
            "refactoring est raté.",
        analogy:
            "Le refactoring, c'est rénover une maison sans la démolir : on "
            "ne change pas l'adresse ni les pièces de vie, mais on refait "
            "l'électricité, on abat un mur porteur en installant une poutre "
            "(le PERFORM), et on range chaque chose à sa place. À la fin, "
            "les habitants (les données) ne voient aucune différence.",
        syntax:
            "Avant (illisible) :\n"
            "```\n"
            "MAIN. IF A = 1 GO TO CAS-1 ELSE GO TO CAS-2.\n"
            "CAS-1. DISPLAY \"Un\". GO TO FIN.\n"
            "CAS-2. DISPLAY \"Deux\". GO TO FIN.\n"
            "```\n"
            "Après (structuré) :\n"
            "```\n"
            "MAIN. IF A = 1 PERFORM CAS-1\n"
            "      ELSE PERFORM CAS-2 END-IF.\n"
            "      STOP RUN.\n"
            "CAS-1. DISPLAY \"Un\".\n"
            "CAS-2. DISPLAY \"Deux\".\n"
            "```",
        example:
            "IDENTIFICATION DIVISION.\n"
            "PROGRAM-ID. REFACTORISE.\n"
            "DATA DIVISION.\n"
            "WORKING-STORAGE SECTION.\n"
            "01 COMPTEUR PIC 9(3) VALUE ZERO.\n"
            "01 FLAG-FIN PIC 9 VALUE ZERO.\n"
            "    88 FINI VALUE 1.\n"
            "PROCEDURE DIVISION.\n"
            "    PERFORM INITIALISER.\n"
            "    PERFORM UNTIL FINI\n"
            "        PERFORM TRAITER-UN\n"
            "        ADD 1 TO COMPTEUR\n"
            "        IF COMPTEUR > 5\n"
            "            SET FINI TO TRUE\n"
            "        END-IF\n"
            "    END-PERFORM.\n"
            "    PERFORM TERMINER.\n"
            "    STOP RUN.\n"
            "\n"
            "INITIALISER.\n"
            "    DISPLAY \"Demarrage\".\n"
            "\n"
            "TRAITER-UN.\n"
            "    DISPLAY \"Iteration: \" COMPTEUR.\n"
            "\n"
            "TERMINER.\n"
            "    DISPLAY \"Termine\".",
        lineByLine:
            "**PERFORM INITIALISER / UNTIL FINI ... PERFORM TRAITER-UN ... "
            "/ TERMINER.** : plus aucun GO TO ; le flux est lisible de haut "
            "en bas.\n"
            "**TRAITER-UN.** : le travail répété est isolé dans un "
            "paragraphe unique.\n"
            "**SET FINI TO TRUE** : la condition de sortie de boucle, "
            "claire et locale.\n"
            "**Comportement inchangé** : le programme fait exactement ce "
            "qu'il faisait avant, mais chacun peut le lire.",
        expectedOutput:
            "`Demarrage`, puis `Iteration: 000` à `Iteration: 005` (six "
            "itérations au total), puis `Termine`.",
        commonErrors: <String>[
          "Changer la logique pendant le refactoring : la sortie doit "
              "rester identique.",
          "Ne pas tester avant/après : on ne sait pas si le refactoring "
              "a cassé quelque chose.",
          "Laisser du code mort en cours de route.",
        ],
        exercisePrompt:
            "Prenez un paragraphe de 20 lignes avec trois GO TO et "
            "transformez-le en trois paragraphes reliés par PERFORM.",
        hint:
            "Chaque GO TO pointe vers un endroit : transformez chaque "
            "endroit en paragraphe et appelez-le avec PERFORM.",
        solution:
            "IDENTIFICATION DIVISION.\n"
            "PROGRAM-ID. REFACTORING-DEMO.\n"
            "PROCEDURE DIVISION.\n"
            "    PERFORM ETAPE-1.\n"
            "    PERFORM ETAPE-2.\n"
            "    PERFORM ETAPE-3.\n"
            "    STOP RUN.\n"
            "\n"
            "ETAPE-1.\n"
            "    DISPLAY \"Etape 1\".\n"
            "\n"
            "ETAPE-2.\n"
            "    DISPLAY \"Etape 2\".\n"
            "\n"
            "ETAPE-3.\n"
            "    DISPLAY \"Etape 3\".",
        summary:
            "Le refactoring améliore la structure sans changer le "
            "comportement : remplacer les GO TO par des PERFORM, découper "
            "les paragraphes, renommer et nettoyer. On vérifie toujours "
            "avant/après que la sortie est identique.",
      ),
      Lesson(
        id: 'level13.lesson4',
        title: 'Performances et tests',
        objectives: <String>[
          'Optimiser les boucles et les fichiers',
          'Construire des tests de validation simples',
          'Mesurer avant d\u2019optimiser',
        ],
        explanation:
            "En batch, la performance se joue sur les boucles et les "
            "fichiers : lire en séquence, limiter les opérations dans les "
            "boucles, dimensionner les PIC pour éviter les conversions. "
            "Surtout, on **mesure avant d'optimiser** : un programme est "
            "optimisé en un endroit, on compare les temps, on recommence.\n"
            "Les **tests** garantissent que la logique est correcte : on "
            "crée de petits jeux de données, on connaît le résultat "
            "attendu, et on compare avec le résultat obtenu. Un programme "
            "de test affiche TEST OK ou TEST ECHEC pour chaque cas. En "
            "production, ces jeux de test sont réexécutés après chaque "
            "modification (tests de régression).",
        analogy:
            "La performance, c'est le chronométrage d'un relais : on ne "
            "devine pas qui est lent, on chronomètre chaque coureur. Les "
            "tests, c'est le banc d'essai : on connaît le temps de "
            "référence et on vérifie que le coureur fait le même temps à "
            "chaque entraînement.",
        syntax:
            "Répétition pour un test :\n"
            "```\n"
            "PERFORM 3 TIMES\n"
            "    ADD 2 TO COMPTEUR\n"
            "END-PERFORM.\n"
            "```",
        example:
            "IDENTIFICATION DIVISION.\n"
            "PROGRAM-ID. TEST-VALIDATION.\n"
            "DATA DIVISION.\n"
            "WORKING-STORAGE SECTION.\n"
            "01 COMPTEUR PIC 9(2) VALUE ZERO.\n"
            "01 ATTENDU  PIC 9(2) VALUE 6.\n"
            "01 OBTENU   PIC 9(2).\n"
            "PROCEDURE DIVISION.\n"
            "    PERFORM 3 TIMES\n"
            "        ADD 2 TO COMPTEUR\n"
            "    END-PERFORM.\n"
            "    MOVE COMPTEUR TO OBTENU.\n"
            "    IF OBTENU = ATTENDU\n"
            "        DISPLAY \"TEST OK: \" OBTENU\n"
            "    ELSE\n"
            "        DISPLAY \"TEST ECHEC: attendu \" ATTENDU\n"
            "            \" obtenu \" OBTENU\n"
            "    END-IF.\n"
            "    STOP RUN.",
        lineByLine:
            "**ATTENDU / OBTENU.** : le test compare une valeur de "
            "référence (attendue) au résultat calculé (obtenu).\n"
            "**PERFORM 3 TIMES ADD 2 TO COMPTEUR.** : le code à tester. "
            "Ici on attend 3 x 2 = 6.\n"
            "**IF OBTENU = ATTENDU ... ELSE ...** : le verdict du test. Un "
            "résultat clair : TEST OK ou TEST ECHEC avec les valeurs.\n"
            "Ce petit programme est réutilisable comme modèle de test de "
            "régression.",
        expectedOutput:
            "`TEST OK: 06` : le calcul a produit le résultat attendu.",
        commonErrors: <String>[
          "Optimiser au hasard sans mesurer d'abord les temps.",
          "Tester uniquement le cas favorable : les cas limites "
              "(valeur zéro, maximum) sont les plus dangereux.",
          "Modifier un programme sans relancer les tests de régression.",
        ],
        exercisePrompt:
            "Modifiez le test pour vérifier que 4 x 5 = 20 : changez le "
            "compteur et le résultat attendu, puis exécutez.",
        hint:
            "Remplacez l'ADD par ADD 5 et le PERFORM 3 TIMES par "
            "PERFORM 4 TIMES ; ATTENDU doit devenir 20.",
        solution:
            "Identique à l'exemple, avec :\n"
            "```\n"
            "01 ATTENDU PIC 9(2) VALUE 20.\n"
            "...\n"
            "    PERFORM 4 TIMES\n"
            "        ADD 5 TO COMPTEUR\n"
            "    END-PERFORM.\n"
            "```\n"
            "Le programme doit afficher `TEST OK: 20`.",
        summary:
            "Performance : mesurer avant d'optimiser, lire en séquence, "
            "alléger les boucles. Tests : comparer un résultat obtenu à un "
            "résultat attendu, couvrir les cas limites, relancer les tests "
            "de régression après chaque modification.",
      ),
      Lesson(
        id: 'level13.lesson5',
        title: 'Modernisation et interopérabilité',
        objectives: <String>[
          'Comprendre pourquoi et comment moderniser',
          'Faire communiquer COBOL avec d\u2019autres technologies',
          'Envisager des stratégies de modernisation',
        ],
        explanation:
            "Le COBOL gère encore une énorme part des transactions "
            "mondiales. La modernisation ne consiste pas toujours à "
            "réécrire : elle consiste souvent à rendre les programmes "
            "anciens **interopérables** avec le monde moderne. Plusieurs "
            "stratégies existent :\n"
            "- **exposer** les fonctions COBOL comme des services (via "
            "CICS Web Services, REST, SOAP) ;\n"
            "- **appeler** du COBOL depuis d'autres langages (C, Java, "
            "Python) via des interfaces de liaison ;\n"
            "- **réécrire progressivement** les briques critiques.\n"
            "La clé : des interfaces propres et stables, des tests de "
            "régression, et la préservation du comportement métier.",
        analogy:
            "Moderniser, c'est garder le moteur de la vieille voiture qui "
            "tourne parfaitement, mais remplacer le tableau de bord par un "
            "écran moderne et ajouter une prise USB. On ne jette pas le "
            "moteur : on le rend accessible aux nouveaux usages.",
        syntax:
            "Un sous-programme COBOL exposé comme service :\n"
            "```\n"
            "IDENTIFICATION DIVISION.\n"
            "PROGRAM-ID. SERVICE-SOLDE.\n"
            "DATA DIVISION.\n"
            "LINKAGE SECTION.\n"
            "01 PARAM-COMPTE PIC X(10).\n"
            "01 PARAM-SOLDE  PIC S9(9)V99.\n"
            "PROCEDURE DIVISION USING PARAM-COMPTE PARAM-SOLDE.\n"
            "    ...\n"
            "    GOBACK.\n"
            "```",
        example:
            "IDENTIFICATION DIVISION.\n"
            "PROGRAM-ID. SERVICE-SOLDE.\n"
            "DATA DIVISION.\n"
            "LINKAGE SECTION.\n"
            "01 PARAM-COMPTE PIC X(10).\n"
            "01 PARAM-SOLDE  PIC S9(9)V99.\n"
            "PROCEDURE DIVISION USING PARAM-COMPTE PARAM-SOLDE.\n"
            "    IF PARAM-COMPTE = \"0000000042\"\n"
            "        MOVE 1234.56 TO PARAM-SOLDE\n"
            "    ELSE\n"
            "        MOVE ZERO TO PARAM-SOLDE\n"
            "    END-IF.\n"
            "    GOBACK.\n"
            "\n"
            "*> Expose ce sous-programme comme un service : n'importe quel\n"
            "*> autre langage peut l'appeler en lui passant un numero de\n"
            "*> compte et recevoir le solde en retour.",
        lineByLine:
            "**LINKAGE SECTION / PROCEDURE DIVISION USING** : le "
            "sous-programme accepte un numéro de compte en entrée et "
            "renvoie le solde. C'est déjà une interface.\n"
            "**IF PARAM-COMPTE = \"0000000042\"** : la logique métier "
            "minimaliste de l'exemple.\n"
            "**GOBACK.** : rend la main.\n"
            "Pour la modernisation, ce sous-programme est encapsulé "
            "derrière un service web : une application mobile ou un site "
            "peut l'invoquer sans connaître le COBOL.",
        expectedOutput:
            "Appelé avec le compte 0000000042, le service renvoie le solde "
            "1234.56 ; avec tout autre compte, il renvoie 0.",
        commonErrors: <String>[
          "Réécrire tout d'un coup sans tests de régression : le risque "
              "est énorme.",
          "Changer le comportement métier pendant la modernisation.",
          "Oublier que la modernisation commence par des interfaces "
              "stables, pas par la technologie.",
        ],
        exercisePrompt:
            "Proposez une stratégie en trois étapes pour moderniser une "
            "application COBOL existante sans l'arrêter.",
        hint:
            "Commencez par l'interface, continuez par l'encapsulation, "
            "terminez par la réécriture éventuelle.",
        solution:
            "1. Définir des interfaces stables : les mêmes données "
            "d'entrée/sortie pour chaque fonction métier.\n"
            "2. Encapsuler les programmes derrière des services (CICS "
            "Web Services, API) et mettre en place des tests de "
            "régression.\n"
            "3. Moderniser progressivement : réécrire ou remplacer une "
            "brique à la fois, en validant chaque étape, sans jamais "
            "arrêter la production.",
        summary:
            "La modernisation rend le COBOL interopérable : on expose les "
            "fonctions existantes en services, on les appelle depuis "
            "d'autres langages, on réécrit progressivement. Interfaces "
            "stables et tests de régression sont les garants du succès.",
      ),
    ],
  ),
];
