import '../../core/models/models.dart';

/// Références pédagogiques : erreurs (COBOL Doctor), glossaire,
/// aide-mémoire (cheat sheet) et frise historique.

/// Erreurs fréquentes de compilation GnuCOBOL, expliquées en français.
const List<ErrorGuide> kErrorGuides = <ErrorGuide>[
  ErrorGuide(
    id: 'err15',
    message: 'invalid indicator \'F\' at column 7',
    translation:
        'Le compilateur lit le programme en format fixe alors qu’il est '
        'écrit en format libre.',
    cause:
        'L’option `-free` manque dans la commande. Avant la version 3.2 '
        '(par exemple la 3.1.2 d’Ubuntu), `cobc` attend par défaut '
        'l’ancien format à colonnes fixes : la colonne 7 est réservée à '
        'un indicateur et le code commence en colonne 8. Il prend donc '
        'la 7e lettre de chaque ligne (le F de IDENTIFICATION) pour un '
        'indicateur.',
    badCode:
        'IDENTIFICATION DIVISION.\n'
        'PROGRAM-ID. EXEMPLE.\n'
        '\n'
        'PROCEDURE DIVISION.\n'
        '    DISPLAY "Bonjour".\n'
        '    STOP RUN.',
    fixedCode:
        '      >>SOURCE FORMAT IS FREE\n'
        'IDENTIFICATION DIVISION.\n'
        'PROGRAM-ID. EXEMPLE.\n'
        '\n'
        'PROCEDURE DIVISION.\n'
        '    DISPLAY "Bonjour".\n'
        '    STOP RUN.',
    explanation:
        'La solution la plus simple est de compiler avec `cobc -x -free '
        'programme.cob`, sans toucher au code. L’autre solution, montrée '
        'ici, est d’écrire la directive >>SOURCE FORMAT IS FREE en '
        'première ligne, précédée de plusieurs espaces : le programme se '
        'compile alors même sans l’option. GnuCOBOL 3.2 détecte le '
        'format libre tout seul, mais `-free` y reste valable : gardez '
        'l’habitude.',
    keywords: <String>['format libre', 'free', 'format fixe', 'colonne 7', 'indicator', 'indicateur'],
  ),
  ErrorGuide(
    id: 'err1',
    message: 'syntax error, unexpected end of file',
    translation:
        'Fin de fichier inattendue : le programme se termine au milieu '
        'd’une phrase COBOL.',
    cause:
        'La dernière instruction n’est pas terminée par un point. Le '
        'compilateur attend la suite et rencontre la fin du fichier.',
    badCode:
        'IDENTIFICATION DIVISION.\n'
        'PROGRAM-ID. EXEMPLE.\n'
        '\n'
        'PROCEDURE DIVISION.\n'
        '    DISPLAY "Bonjour"\n'
        '    STOP RUN',
    fixedCode:
        'IDENTIFICATION DIVISION.\n'
        'PROGRAM-ID. EXEMPLE.\n'
        '\n'
        'PROCEDURE DIVISION.\n'
        '    DISPLAY "Bonjour".\n'
        '    STOP RUN.',
    explanation:
        'Le point clôture une phrase COBOL. Ajoutez toujours le point '
        'final, notamment après STOP RUN. Entre deux instructions, son '
        'absence est tolérée. GnuCOBOL 3.2 tolère aussi l’oubli du '
        'dernier point, avec l’avertissement « optional period used », '
        'mais les autres versions le refusent.',
    keywords: <String>['fin de fichier', 'point', 'syntaxe', 'end of file', 'phrase'],
  ),
  ErrorGuide(
    id: 'err2',
    message: 'PROGRAM-ID header missing',
    translation:
        'L’en-tête PROGRAM-ID est absent : chaque programme doit '
        'déclarer son nom interne.',
    cause:
        'La ligne PROGRAM-ID manque ou est mal orthographiée. Si toutes '
        'les lignes sont aussi signalées « invalid indicator », le vrai '
        'problème est l’option `-free` oubliée.',
    badCode:
        'PROCEDURE DIVISION.\n'
        '    DISPLAY "Bonjour".\n'
        '    STOP RUN.',
    fixedCode:
        'IDENTIFICATION DIVISION.\n'
        'PROGRAM-ID. EXEMPLE.\n'
        '\n'
        'PROCEDURE DIVISION.\n'
        '    DISPLAY "Bonjour".\n'
        '    STOP RUN.',
    explanation:
        'La IDENTIFICATION DIVISION ouvre le programme et le PROGRAM-ID '
        'lui donne un nom interne (lettres, chiffres et tirets, sans '
        'espace).',
    keywords: <String>['PROGRAM-ID', 'nom', 'identification', 'identifiant'],
  ),
  ErrorGuide(
    id: 'err3',
    message: 'syntax error, unexpected ENVIRONMENT',
    translation:
        'Erreur de syntaxe : ENVIRONMENT n’est pas attendu à cet endroit.',
    cause:
        'Les divisions ne sont pas dans le bon ordre : ici, ENVIRONMENT '
        'DIVISION est placée après DATA DIVISION.',
    badCode:
        'IDENTIFICATION DIVISION.\n'
        'PROGRAM-ID. EXEMPLE.\n'
        '\n'
        'DATA DIVISION.\n'
        'WORKING-STORAGE SECTION.\n'
        '77 W-NOM PIC X(20).\n'
        '\n'
        'ENVIRONMENT DIVISION.\n'
        '\n'
        'PROCEDURE DIVISION.\n'
        '    STOP RUN.',
    fixedCode:
        'IDENTIFICATION DIVISION.\n'
        'PROGRAM-ID. EXEMPLE.\n'
        '\n'
        'ENVIRONMENT DIVISION.\n'
        '\n'
        'DATA DIVISION.\n'
        'WORKING-STORAGE SECTION.\n'
        '77 W-NOM PIC X(20).\n'
        '\n'
        'PROCEDURE DIVISION.\n'
        '    STOP RUN.',
    explanation:
        'L’ordre des divisions est imposé : IDENTIFICATION, ENVIRONMENT, '
        'DATA puis PROCEDURE. ENVIRONMENT et DATA sont facultatives, '
        'mais gardent leur place.',
    keywords: <String>['ENVIRONMENT', 'division', 'ordre', 'structure'],
  ),
  ErrorGuide(
    id: 'err4',
    message: 'PROCEDURE DIVISION header missing',
    translation:
        'L’en-tête PROCEDURE DIVISION est absent : des instructions '
        'apparaissent avant elle.',
    cause:
        'Les instructions sont écrites juste après la DATA DIVISION, ou '
        'la ligne PROCEDURE DIVISION est mal orthographiée.',
    badCode:
        'IDENTIFICATION DIVISION.\n'
        'PROGRAM-ID. EXEMPLE.\n'
        '\n'
        'DATA DIVISION.\n'
        'WORKING-STORAGE SECTION.\n'
        '77 W-NOM PIC X(20).\n'
        '\n'
        '    DISPLAY W-NOM.\n'
        '    STOP RUN.',
    fixedCode:
        'IDENTIFICATION DIVISION.\n'
        'PROGRAM-ID. EXEMPLE.\n'
        '\n'
        'DATA DIVISION.\n'
        'WORKING-STORAGE SECTION.\n'
        '77 W-NOM PIC X(20).\n'
        '\n'
        'PROCEDURE DIVISION.\n'
        '    DISPLAY W-NOM.\n'
        '    STOP RUN.',
    explanation:
        'La PROCEDURE DIVISION contient toutes les instructions '
        'exécutables (DISPLAY, MOVE, PERFORM, STOP RUN…). Son en-tête '
        'doit précéder la première instruction.',
    keywords: <String>['PROCEDURE', 'division', 'instructions', 'en-tête'],
  ),
  ErrorGuide(
    id: 'err5',
    message: '\'W-NOME\' is not defined',
    translation:
        'W-NOME n’est pas défini : le nom de donnée utilisé n’existe pas '
        'dans le programme.',
    cause:
        'Une instruction utilise une variable jamais déclarée dans la '
        'DATA DIVISION, ou mal orthographiée. Un texte sans guillemets '
        'dans un DISPLAY provoque la même erreur.',
    badCode:
        'IDENTIFICATION DIVISION.\n'
        'PROGRAM-ID. EXEMPLE.\n'
        '\n'
        'DATA DIVISION.\n'
        'WORKING-STORAGE SECTION.\n'
        '77 W-NOM PIC X(20).\n'
        '\n'
        'PROCEDURE DIVISION.\n'
        '    MOVE "Julie" TO W-NOME.\n'
        '    DISPLAY W-NOM.\n'
        '    STOP RUN.',
    fixedCode:
        'IDENTIFICATION DIVISION.\n'
        'PROGRAM-ID. EXEMPLE.\n'
        '\n'
        'DATA DIVISION.\n'
        'WORKING-STORAGE SECTION.\n'
        '77 W-NOM PIC X(20).\n'
        '\n'
        'PROCEDURE DIVISION.\n'
        '    MOVE "Julie" TO W-NOM.\n'
        '    DISPLAY W-NOM.\n'
        '    STOP RUN.',
    explanation:
        'Chaque donnée doit être déclarée avant usage. Vérifiez '
        'l’orthographe exacte : pour COBOL, W-NOM et W-NOME sont deux '
        'choses différentes.',
    keywords: <String>['non défini', 'undefined', 'variable', 'donnée', 'Working-Storage', 'orthographe'],
  ),
  ErrorGuide(
    id: 'err6',
    message: 'PICTURE clause required for \'W-SOLDE\'',
    translation:
        'La clause PICTURE (PIC) est obligatoire : la variable n’a pas '
        'de forme définie.',
    cause:
        'Une donnée élémentaire, c’est-à-dire sans sous-champ, doit être '
        'décrite par une clause PIC. Sinon, le compilateur ne connaît ni '
        'son type ni sa taille.',
    badCode:
        'IDENTIFICATION DIVISION.\n'
        'PROGRAM-ID. EXEMPLE.\n'
        '\n'
        'DATA DIVISION.\n'
        'WORKING-STORAGE SECTION.\n'
        '77 W-SOLDE.\n'
        '\n'
        'PROCEDURE DIVISION.\n'
        '    STOP RUN.',
    fixedCode:
        'IDENTIFICATION DIVISION.\n'
        'PROGRAM-ID. EXEMPLE.\n'
        '\n'
        'DATA DIVISION.\n'
        'WORKING-STORAGE SECTION.\n'
        '77 W-SOLDE PIC 9(6)V99.\n'
        '\n'
        'PROCEDURE DIVISION.\n'
        '    STOP RUN.',
    explanation:
        'Le PIC décrit la nature et la taille : X pour le texte, 9 pour '
        'les chiffres, V pour la virgule décimale implicite, S pour le '
        'signe.',
    keywords: <String>['PIC', 'PICTURE', 'clause', 'variable', 'type', 'taille'],
  ),
  ErrorGuide(
    id: 'err7',
    message: 'missing terminating " character',
    translation:
        'Guillemet fermant manquant : une chaîne de caractères n’est pas '
        'fermée.',
    cause:
        'Un texte entre guillemets doit être fermé par le même caractère '
        'qui l’a ouvert, avant la fin de la ligne.',
    badCode:
        'IDENTIFICATION DIVISION.\n'
        'PROGRAM-ID. EXEMPLE.\n'
        '\n'
        'PROCEDURE DIVISION.\n'
        '    DISPLAY "Bonjour tout le monde.\n'
        '    STOP RUN.',
    fixedCode:
        'IDENTIFICATION DIVISION.\n'
        'PROGRAM-ID. EXEMPLE.\n'
        '\n'
        'PROCEDURE DIVISION.\n'
        '    DISPLAY "Bonjour tout le monde".\n'
        '    STOP RUN.',
    explanation:
        'Refermez un littéral avec le même guillemet que celui '
        'd’ouverture. N’utilisez pas les guillemets « courbes » d’un '
        'traitement de texte.',
    keywords: <String>['guillemet', 'littéral', 'literal', 'chaîne', 'quote', 'non fermé'],
  ),
  ErrorGuide(
    id: 'err8',
    message: 'syntax error, unexpected END-IF',
    translation:
        'END-IF inattendu : le IF était déjà terminé.',
    cause:
        'Un point a été placé à l’intérieur du IF. Ce point ferme '
        'immédiatement la condition : le END-IF qui suit ne correspond '
        'plus à aucun IF.',
    badCode:
        'IDENTIFICATION DIVISION.\n'
        'PROGRAM-ID. EXEMPLE.\n'
        '\n'
        'DATA DIVISION.\n'
        'WORKING-STORAGE SECTION.\n'
        '77 W-AGE PIC 99 VALUE 20.\n'
        '\n'
        'PROCEDURE DIVISION.\n'
        '    IF W-AGE >= 18\n'
        '        DISPLAY "Majeur".\n'
        '    END-IF.\n'
        '    STOP RUN.',
    fixedCode:
        'IDENTIFICATION DIVISION.\n'
        'PROGRAM-ID. EXEMPLE.\n'
        '\n'
        'DATA DIVISION.\n'
        'WORKING-STORAGE SECTION.\n'
        '77 W-AGE PIC 99 VALUE 20.\n'
        '\n'
        'PROCEDURE DIVISION.\n'
        '    IF W-AGE >= 18\n'
        '        DISPLAY "Majeur"\n'
        '    END-IF.\n'
        '    STOP RUN.',
    explanation:
        'À l’intérieur d’un IF, d’un PERFORM en ligne ou d’un EVALUATE, '
        'n’écrivez aucun point. Le seul point se place après END-IF, '
        'END-PERFORM ou END-EVALUATE.',
    keywords: <String>['IF', 'END-IF', 'point', 'terminateur', 'portée'],
  ),
  ErrorGuide(
    id: 'err9',
    message: 'PERFORM statement not terminated by END-PERFORM',
    translation:
        'Une boucle PERFORM n’est pas refermée par END-PERFORM.',
    cause:
        'Une boucle PERFORM en ligne contient ses instructions '
        'directement. Sans END-PERFORM, le compilateur ne sait pas où '
        'elle s’arrête.',
    badCode:
        'IDENTIFICATION DIVISION.\n'
        'PROGRAM-ID. EXEMPLE.\n'
        '\n'
        'DATA DIVISION.\n'
        'WORKING-STORAGE SECTION.\n'
        '77 I PIC 99.\n'
        '\n'
        'PROCEDURE DIVISION.\n'
        '    PERFORM VARYING I FROM 1 BY 1 UNTIL I > 5\n'
        '        DISPLAY I\n'
        '    STOP RUN.',
    fixedCode:
        'IDENTIFICATION DIVISION.\n'
        'PROGRAM-ID. EXEMPLE.\n'
        '\n'
        'DATA DIVISION.\n'
        'WORKING-STORAGE SECTION.\n'
        '77 I PIC 99.\n'
        '\n'
        'PROCEDURE DIVISION.\n'
        '    PERFORM VARYING I FROM 1 BY 1 UNTIL I > 5\n'
        '        DISPLAY I\n'
        '    END-PERFORM.\n'
        '    STOP RUN.',
    explanation:
        'Le PERFORM en ligne s’écrit PERFORM … END-PERFORM. En revanche, '
        'un PERFORM qui appelle un paragraphe (PERFORM AFFICHER) ne '
        'prend pas de END-PERFORM.',
    keywords: <String>['PERFORM', 'END-PERFORM', 'boucle', 'terminateur', 'varying'],
  ),
  ErrorGuide(
    id: 'err10',
    message: '\'WS-ELEMENT\' requires one subscript',
    translation:
        'WS-ELEMENT demande un indice : c’est un tableau, il faut '
        'préciser quelle case utiliser.',
    cause:
        'La donnée est déclarée avec OCCURS. On ne peut pas l’utiliser '
        'seule : il faut indiquer le numéro de la case entre parenthèses.',
    badCode:
        'IDENTIFICATION DIVISION.\n'
        'PROGRAM-ID. EXEMPLE.\n'
        '\n'
        'DATA DIVISION.\n'
        'WORKING-STORAGE SECTION.\n'
        '01 WS-TAB.\n'
        '   05 WS-ELEMENT PIC X(20) OCCURS 10 TIMES.\n'
        '\n'
        'PROCEDURE DIVISION.\n'
        '    MOVE "Julie" TO WS-ELEMENT.\n'
        '    STOP RUN.',
    fixedCode:
        'IDENTIFICATION DIVISION.\n'
        'PROGRAM-ID. EXEMPLE.\n'
        '\n'
        'DATA DIVISION.\n'
        'WORKING-STORAGE SECTION.\n'
        '01 WS-TAB.\n'
        '   05 WS-ELEMENT PIC X(20) OCCURS 10 TIMES.\n'
        '\n'
        'PROCEDURE DIVISION.\n'
        '    MOVE "Julie" TO WS-ELEMENT(1).\n'
        '    STOP RUN.',
    explanation:
        'La première case porte le numéro 1, pas 0. L’indice peut être '
        'un nombre, WS-ELEMENT(1), ou une variable numérique, '
        'WS-ELEMENT(I).',
    keywords: <String>['OCCURS', 'tableau', 'array', 'indice', 'subscript'],
  ),
  ErrorGuide(
    id: 'err11',
    message: '\'F-CLIENT\' is not a file name',
    translation:
        'F-CLIENT n’est pas reconnu comme un fichier : sa déclaration '
        'SELECT est absente.',
    cause:
        'Pour utiliser un fichier, il faut le déclarer dans la '
        'ENVIRONMENT DIVISION (SELECT) et le décrire dans la DATA '
        'DIVISION (FD). Ici, le SELECT manque.',
    badCode:
        'IDENTIFICATION DIVISION.\n'
        'PROGRAM-ID. EXEMPLE.\n'
        '\n'
        'DATA DIVISION.\n'
        'FILE SECTION.\n'
        'FD F-CLIENT.\n'
        '01 ENREG-CLIENT PIC X(80).\n'
        '\n'
        'PROCEDURE DIVISION.\n'
        '    OPEN INPUT F-CLIENT.\n'
        '    CLOSE F-CLIENT.\n'
        '    STOP RUN.',
    fixedCode:
        'IDENTIFICATION DIVISION.\n'
        'PROGRAM-ID. EXEMPLE.\n'
        '\n'
        'ENVIRONMENT DIVISION.\n'
        'INPUT-OUTPUT SECTION.\n'
        'FILE-CONTROL.\n'
        '    SELECT F-CLIENT ASSIGN TO "clients.txt"\n'
        '        ORGANIZATION IS LINE SEQUENTIAL.\n'
        '\n'
        'DATA DIVISION.\n'
        'FILE SECTION.\n'
        'FD F-CLIENT.\n'
        '01 ENREG-CLIENT PIC X(80).\n'
        '\n'
        'PROCEDURE DIVISION.\n'
        '    OPEN INPUT F-CLIENT.\n'
        '    CLOSE F-CLIENT.\n'
        '    STOP RUN.',
    explanation:
        'L’ordre est : SELECT dans la ENVIRONMENT DIVISION, FD dans la '
        'DATA DIVISION, puis OPEN dans la PROCEDURE DIVISION. Le SELECT '
        'associe le nom logique (F-CLIENT) au fichier physique '
        '(clients.txt).',
    keywords: <String>['SELECT', 'OPEN', 'fichier', 'ENVIRONMENT', 'FILE-CONTROL', 'FD'],
  ),
  ErrorGuide(
    id: 'err12',
    message: '\'FS-STATUT\' is not defined',
    translation:
        'FS-STATUT n’est pas défini : la variable du statut du fichier '
        'n’existe pas.',
    cause:
        'La clause FILE STATUS désigne une variable qui n’a pas été '
        'déclarée dans la WORKING-STORAGE.',
    badCode:
        'IDENTIFICATION DIVISION.\n'
        'PROGRAM-ID. EXEMPLE.\n'
        '\n'
        'ENVIRONMENT DIVISION.\n'
        'INPUT-OUTPUT SECTION.\n'
        'FILE-CONTROL.\n'
        '    SELECT F-CLIENT ASSIGN TO "clients.txt"\n'
        '        ORGANIZATION IS LINE SEQUENTIAL\n'
        '        FILE STATUS IS FS-STATUT.\n'
        '\n'
        'DATA DIVISION.\n'
        'FILE SECTION.\n'
        'FD F-CLIENT.\n'
        '01 ENREG-CLIENT PIC X(80).\n'
        '\n'
        'PROCEDURE DIVISION.\n'
        '    OPEN INPUT F-CLIENT.\n'
        '    CLOSE F-CLIENT.\n'
        '    STOP RUN.',
    fixedCode:
        'IDENTIFICATION DIVISION.\n'
        'PROGRAM-ID. EXEMPLE.\n'
        '\n'
        'ENVIRONMENT DIVISION.\n'
        'INPUT-OUTPUT SECTION.\n'
        'FILE-CONTROL.\n'
        '    SELECT F-CLIENT ASSIGN TO "clients.txt"\n'
        '        ORGANIZATION IS LINE SEQUENTIAL\n'
        '        FILE STATUS IS FS-STATUT.\n'
        '\n'
        'DATA DIVISION.\n'
        'FILE SECTION.\n'
        'FD F-CLIENT.\n'
        '01 ENREG-CLIENT PIC X(80).\n'
        'WORKING-STORAGE SECTION.\n'
        '77 FS-STATUT PIC XX.\n'
        '\n'
        'PROCEDURE DIVISION.\n'
        '    OPEN INPUT F-CLIENT.\n'
        '    CLOSE F-CLIENT.\n'
        '    STOP RUN.',
    explanation:
        'Le FILE STATUS est un code à deux caractères renvoyé par chaque '
        'opération (00 = succès, 10 = fin de fichier, 35 = fichier '
        'absent). Déclarez la variable en PIC XX, après la FILE SECTION.',
    keywords: <String>['FILE STATUS', 'statut', 'fichier', 'SELECT', 'variable', 'code retour'],
  ),
  ErrorGuide(
    id: 'err13',
    message: '\'W-AGE\' (Type: NUMERIC DISPLAY) not numeric: \'AB\'',
    translation:
        'Erreur à l’exécution : W-AGE contient AB, qui n’est pas un '
        'nombre.',
    cause:
        'Un calcul utilise un champ numérique qui contient autre chose '
        'que des chiffres. Le programme se compile sans erreur ; le '
        'contrôle n’a lieu qu’à l’exécution, si vous compilez avec '
        'l’option `-debug`. Sans elle, le résultat est simplement faux.',
    badCode:
        'IDENTIFICATION DIVISION.\n'
        'PROGRAM-ID. EXEMPLE.\n'
        '\n'
        'DATA DIVISION.\n'
        'WORKING-STORAGE SECTION.\n'
        '01 W-SAISIE PIC XX VALUE "AB".\n'
        '01 W-AGE REDEFINES W-SAISIE PIC 99.\n'
        '\n'
        'PROCEDURE DIVISION.\n'
        '    ADD 1 TO W-AGE.\n'
        '    DISPLAY W-AGE.\n'
        '    STOP RUN.',
    fixedCode:
        'IDENTIFICATION DIVISION.\n'
        'PROGRAM-ID. EXEMPLE.\n'
        '\n'
        'DATA DIVISION.\n'
        'WORKING-STORAGE SECTION.\n'
        '01 W-SAISIE PIC XX VALUE "AB".\n'
        '01 W-AGE REDEFINES W-SAISIE PIC 99.\n'
        '\n'
        'PROCEDURE DIVISION.\n'
        '    IF W-AGE IS NUMERIC\n'
        '        ADD 1 TO W-AGE\n'
        '        DISPLAY W-AGE\n'
        '    ELSE\n'
        '        DISPLAY "Saisie invalide"\n'
        '    END-IF.\n'
        '    STOP RUN.',
    explanation:
        'Testez toujours une saisie avec IS NUMERIC avant de calculer. '
        'Pendant l’apprentissage, compilez avec `cobc -x -free -debug '
        'programme.cob` pour que ces erreurs soient signalées.',
    keywords: <String>['numérique', 'numeric', 'calcul', 'saisie', 'PIC 9', 'exécution', 'debug'],
  ),
  ErrorGuide(
    id: 'err14',
    message: '\'P-AFFICHAGE\' is not defined',
    translation:
        'Paragraphe introuvable : un PERFORM appelle un paragraphe qui '
        'n’existe pas.',
    cause:
        'Le PERFORM (ou GO TO) désigne un paragraphe jamais écrit dans '
        'la PROCEDURE DIVISION, ou mal orthographié.',
    badCode:
        'IDENTIFICATION DIVISION.\n'
        'PROGRAM-ID. EXEMPLE.\n'
        '\n'
        'PROCEDURE DIVISION.\n'
        'MAIN-P.\n'
        '    PERFORM P-AFFICHAGE.\n'
        '    STOP RUN.',
    fixedCode:
        'IDENTIFICATION DIVISION.\n'
        'PROGRAM-ID. EXEMPLE.\n'
        '\n'
        'PROCEDURE DIVISION.\n'
        'MAIN-P.\n'
        '    PERFORM P-AFFICHAGE.\n'
        '    STOP RUN.\n'
        '\n'
        'P-AFFICHAGE.\n'
        '    DISPLAY "Bonjour".',
    explanation:
        'Un paragraphe se déclare en écrivant son nom seul sur une '
        'ligne, suivi d’un point. Le message est le même que pour une '
        'variable inconnue : regardez si le nom suit PERFORM.',
    keywords: <String>['PERFORM', 'paragraphe', 'paragraph', 'GO TO', 'introuvable'],
  ),
];

/// Glossaire des termes COBOL et de son écosystème.
const List<GlossaryEntry> kGlossary = <GlossaryEntry>[
  GlossaryEntry(
    term: 'COBOL',
    definition:
        'Sigle de Common Business Oriented Language (langage orienté vers '
        'la gestion d\u2019entreprise). Créé en 1959-1960 par le comité '
        'CODASYL, il est conçu pour être lisible, proche de l\u2019anglais '
        'et adapté aux applications commerciales. Encore utilisé '
        'aujourd\u2019hui dans les banques, les assurances et les '
        'administrations.',
    category: 'Langage',
    related: 'GnuCOBOL',
  ),
  GlossaryEntry(
    term: 'GnuCOBOL',
    definition:
        'Implémentation libre et gratuite du langage COBOL, anciennement '
        'appelée OpenCOBOL. Sa commande principale est cobc, qui compile '
        'et exécute les programmes. C\u2019est l\u2019outil recommandé par '
        'COBOL Retro Academy pour apprendre sur un ordinateur personnel.',
    category: 'Outils',
    related: 'compilateur',
  ),
  GlossaryEntry(
    term: 'compilateur',
    definition:
        'Programme qui traduit un code source (fichier texte .cob ou .cbl) '
        'en code exécutable par la machine. Il détecte aussi les erreurs '
        'de syntaxe et les signale avec le numéro de ligne. cobc est le '
        'compilateur de GnuCOBOL.',
    category: 'Outils',
    related: 'GnuCOBOL',
  ),
  GlossaryEntry(
    term: 'mainframe',
    definition:
        'Gros ordinateur central, très puissant et extrêmement fiable, '
        'utilisé par les grandes entreprises pour le traitement massif des '
        'données. Les mainframes exécutent encore la majorité du COBOL '
        'mondial. IBM est le principal constructeur avec la gamme IBM Z.',
    category: 'Écosystème',
    related: 'IBM Z',
  ),
  GlossaryEntry(
    term: 'batch',
    definition:
        'Mode de traitement par lots : les travaux sont enchaînés et '
        'exécutés automatiquement, sans intervention humaine, souvent la '
        'nuit. La plupart des anciennes applications COBOL de gestion '
        'fonctionnent en mode batch, déclenchées par JCL.',
    category: 'Concepts',
    related: 'JCL',
  ),
  GlossaryEntry(
    term: 'JCL',
    definition:
        'Job Control Language : le langage de contrôle des travaux des '
        'mainframes IBM. Il décrit les étapes d\u2019un batch (programme à '
        'lancer, fichiers utilisés, priorités). Sans JCL, un programme '
        'COBOL ne peut pas être exécuté sur un mainframe traditionnel.',
    category: 'Écosystème',
    related: 'batch',
  ),
  GlossaryEntry(
    term: 'CICS',
    definition:
        'Customer Information Control System : logiciel d\u2019IBM '
        'permettant des transactions en ligne sur mainframe (écrans, '
        'saisie en temps réel). C\u2019est l\u2019environnement « temps '
        'réel » qui complète le mode batch du COBOL.',
    category: 'Écosystème',
    related: 'DB2',
  ),
  GlossaryEntry(
    term: 'DB2',
    definition:
        'Système de gestion de base de données relationnelle d\u2019IBM, '
        'très répandu sur mainframe (z/OS). Les programmes COBOL s\u2019y '
        'connectent via des instructions SQL incorporées (EXEC SQL).',
    category: 'Écosystème',
    related: 'CICS',
  ),
  GlossaryEntry(
    term: 'VSAM',
    definition:
        'Virtual Storage Access Method : méthode d\u2019accès aux fichiers '
        'd\u2019IBM pour les mainframes. Elle offre plusieurs organisations '
        '(séquentielle, indexée, relative) et est massivement utilisée par '
        'les programmes COBOL d\u2019entreprise.',
    category: 'Écosystème',
    related: 'dataset',
  ),
  GlossaryEntry(
    term: 'dataset',
    definition:
        'En terminologie mainframe, un fichier stocké sur disque ou bande. '
        'Un dataset peut être séquentiel, indexé ou partitionné (PDS), et '
        'est souvent désigné par un nom comme TOTO.PROJ.COBOL.',
    category: 'Écosystème',
    related: 'VSAM',
  ),
  GlossaryEntry(
    term: 'copybook',
    definition:
        'Fichier de définitions COBOL réutilisables (structures de données, '
        'descriptions d\u2019enregistrements), inséré dans un programme avec '
        'l\u2019instruction COPY. Il permet de partager les mêmes '
        'définitions entre plusieurs programmes sans les recopier.',
    category: 'Langage',
    related: 'PDS',
  ),
  GlossaryEntry(
    term: 'division',
    definition:
        'Découpage principal d\u2019un programme COBOL. Tout programme '
        'comporte au maximum quatre divisions, dans l\u2019ordre : '
        'IDENTIFICATION, ENVIRONMENT, DATA et PROCEDURE. Chaque division '
        'commence par son nom suivi d\u2019un point.',
    category: 'Langage',
    related: 'section',
  ),
  GlossaryEntry(
    term: 'section',
    definition:
        'Subdivision d\u2019une division COBOL, marquée par un nom suivi de '
        'SECTION. Exemples : WORKING-STORAGE SECTION (dans la DATA '
        'DIVISION) ou les sections de la PROCEDURE DIVISION.',
    category: 'Langage',
    related: 'paragraph',
  ),
  GlossaryEntry(
    term: 'paragraph',
    definition:
        'Plus petite unité nommée d\u2019un programme COBOL, dans la '
        'PROCEDURE DIVISION. Un paragraphe commence par son nom en zone A '
        'suivi d\u2019un point, puis contient des instructions. Il '
        's\u2019exécute via PERFORM ou séquentiellement.',
    category: 'Langage',
    related: 'section',
  ),
  GlossaryEntry(
    term: 'PIC',
    definition:
        'Abréviation de PICTURE : clause qui décrit la forme d\u2019une '
        'donnée (type et taille). X pour l\u2019alphanumérique, 9 pour les '
        'chiffres, V pour la virgule décimale implicite, S pour le signe. '
        'Exemple : PIC 9(4)V99.',
    category: 'Langage',
    related: 'Working-Storage',
  ),
  GlossaryEntry(
    term: 'Working-Storage',
    definition:
        'WORKING-STORAGE SECTION : la zone de la DATA DIVISION où l\u2019on '
        'déclare les variables internes du programme, leurs valeurs '
        'initiales et les zones de travail. C\u2019est « la mémoire » du '
        'programme.',
    category: 'Langage',
    related: 'Linkage',
  ),
  GlossaryEntry(
    term: 'Linkage',
    definition:
        'LINKAGE SECTION : zone de la DATA DIVISION qui décrit les données '
        'reçues d\u2019un programme appelant. Utilisée dans les '
        'sous-programmes avec CALL et PROCEDURE DIVISION USING.',
    category: 'Langage',
    related: 'Working-Storage',
  ),
  GlossaryEntry(
    term: 'spool',
    definition:
        'Dispositif qui met en file les sorties imprimées d\u2019un batch '
        'pour les imprimer ou les consulter plus tard, sans ralentir les '
        'programmes. Sur mainframe, le spool est géré par le système (ex. '
        'JES).',
    category: 'Écosystème',
    related: 'batch',
  ),
  GlossaryEntry(
    term: 'COBOL Doctor',
    definition:
        'Outil de COBOL Retro Academy qui aide à comprendre les messages '
        'd\u2019erreur du compilateur. Il propose pour chaque erreur une '
        'traduction, la cause, un exemple faux, le code corrigé et une '
        'explication.',
    category: 'Outils',
    related: 'compilateur',
  ),
  GlossaryEntry(
    term: 'terminal',
    definition:
        'Fenêtre dans laquelle on tape des commandes textuelles : '
        'PowerShell sous Windows, Terminal sous Linux et macOS. '
        'C\u2019est l\u2019endroit où l\u2019on compile et exécute les '
        'programmes COBOL avec cobc.',
    category: 'Outils',
    related: 'PATH',
  ),
  GlossaryEntry(
    term: 'PATH',
    definition:
        'Liste des dossiers que le système d\u2019exploitation parcourt '
        'pour trouver un programme tapé dans le terminal. Si le dossier de '
        'GnuCOBOL n\u2019est pas dans le PATH, la commande cobc est '
        '« introuvable » même si elle est installée.',
    category: 'Outils',
    related: 'terminal',
  ),
  GlossaryEntry(
    term: 'WSL',
    definition:
        'Windows Subsystem for Linux : fonctionnalité de Windows qui permet '
        'd\u2019exécuter un vrai système Linux à côté de Windows. '
        'C\u2019est la solution recommandée pour installer GnuCOBOL sur un '
        'PC Windows récent.',
    category: 'Outils',
    related: 'terminal',
  ),
  GlossaryEntry(
    term: 'IBM Z',
    definition:
        'Gamme de mainframes du constructeur IBM, successeurs des '
        'célèbres System/360 et System/390. Les IBM Z exécutent la grande '
        'majorité des applications COBOL critiques des banques et '
        'administrations.',
    category: 'Écosystème',
    related: 'mainframe',
  ),
  GlossaryEntry(
    term: 'z/OS',
    definition:
        'Système d\u2019exploitation des mainframes IBM Z. C\u2019est sur '
        'z/OS que tournent la plupart des programmes COBOL d\u2019entreprise, '
        'souvent avec JCL, CICS et DB2.',
    category: 'Écosystème',
    related: 'IBM Z',
  ),
  GlossaryEntry(
    term: 'TSO/ISPF',
    definition:
        'TSO (Time Sharing Option) et ISPF sont les outils interactifs de '
        'z/OS pour travailler sur mainframe. On y édite les programmes, on '
        'soumet des batch JCL et on gère les datasets, souvent via des '
        'écrans.',
    category: 'Écosystème',
    related: 'z/OS',
  ),
  GlossaryEntry(
    term: 'PDS',
    definition:
        'Partitioned Data Set : dataset mainframe composé de membres '
        '(petits fichiers). Les sources COBOL, les JCL et les copybooks '
        'sont typiquement rangés dans des PDS.',
    category: 'Écosystème',
    related: 'dataset',
  ),
  GlossaryEntry(
    term: 'MOVE',
    definition:
        'Instruction qui recopie une valeur dans une variable : MOVE valeur '
        'TO variable. Elle peut convertir la valeur vers le type de la '
        'variable cible (texte, nombre, longueur).',
    category: 'Langage',
    related: 'PIC',
  ),
  GlossaryEntry(
    term: 'PERFORM',
    definition:
        'Instruction d\u2019exécution répétée ou de saut structuré : '
        'PERFORM paragraphe ou PERFORM VARYING ... END-PERFORM. C\u2019est '
        'la brique de base des boucles et de la modularité en COBOL.',
    category: 'Langage',
    related: 'paragraph',
  ),
  GlossaryEntry(
    term: 'ACCEPT',
    definition:
        'Instruction qui lit une entrée fournie par l\u2019utilisateur au '
        'clavier (ou une valeur du système) : ACCEPT variable. Elle '
        'complète DISPLAY pour créer des interactions simples.',
    category: 'Langage',
    related: 'DISPLAY',
  ),
  GlossaryEntry(
    term: 'DISPLAY',
    definition:
        'Instruction qui affiche une valeur ou un texte à l\u2019écran : '
        'DISPLAY "Bonjour". C\u2019est l\u2019équivalent COBOL de '
        'l\u2019impression et l\u2019outil d\u2019observation le plus simple '
        'des programmes.',
    category: 'Langage',
    related: 'ACCEPT',
  ),
];

/// Aide-mémoire : syntaxes essentielles, classées par thème.
const List<CheatItem> kCheatItems = <CheatItem>[
  CheatItem(
    category: 'Structure',
    title: 'IDENTIFICATION DIVISION',
    syntax: "IDENTIFICATION DIVISION.\n    PROGRAM-ID. NOM-PROGRAMME.",
    example: "IDENTIFICATION DIVISION.\n    PROGRAM-ID. BONJOUR.",
    description:
        'Première division obligatoire : elle identifie le programme et '
        'ses métadonnées (auteur, date).',
  ),
  CheatItem(
    category: 'Structure',
    title: 'ENVIRONMENT DIVISION',
    syntax: "ENVIRONMENT DIVISION.\nCONFIGURATION SECTION.\n    SOURCE-COMPUTER. MACHINE.\n    OBJECT-COMPUTER. MACHINE.",
    example: "ENVIRONMENT DIVISION.\nCONFIGURATION SECTION.\n    SOURCE-COMPUTER. PC.\n    OBJECT-COMPUTER. PC.",
    description:
        'Décrit le matériel et, dans la INPUT-OUTPUT SECTION, les fichiers '
        'utilisés par le programme.',
  ),
  CheatItem(
    category: 'Structure',
    title: 'DATA DIVISION',
    syntax: "DATA DIVISION.\nWORKING-STORAGE SECTION.\n77 W-NOM PIC X(20).\n\nFILE SECTION.\nFD F-NOM.\n01 ENREG PIC X(80).",
    example: "DATA DIVISION.\nWORKING-STORAGE SECTION.\n77 W-NOM PIC X(30).",
    description:
        'Déclare toutes les données : variables internes (WORKING-STORAGE) '
        'et structures des fichiers (FILE SECTION).',
  ),
  CheatItem(
    category: 'Structure',
    title: 'PROCEDURE DIVISION',
    syntax:
        "PROCEDURE DIVISION.\nPARAGRAPHE-1.\n    instruction.\n    STOP RUN.",
    example: "PROCEDURE DIVISION.\n    DISPLAY \"Bonjour\".\n    STOP RUN.",
    description:
        'Contient les instructions exécutables, organisées en sections, '
        'paragraphes et phrases.',
  ),
  CheatItem(
    category: 'Structure',
    title: 'Ordre des divisions',
    syntax: "IDENTIFICATION DIVISION.\nENVIRONMENT DIVISION.\nDATA DIVISION.\nPROCEDURE DIVISION.",
    example: "IDENTIFICATION DIVISION.\n    PROGRAM-ID. DEMO.\n\nDATA DIVISION.\n\nPROCEDURE DIVISION.\n    DISPLAY \"OK\".\n    STOP RUN.",
    description:
        'Un programme COBOL suit toujours cet ordre strict ; chaque '
        'division commence par son nom suivi d\u2019un point.',
  ),
  CheatItem(
    category: 'Variables',
    title: 'Niveau 77',
    syntax: "77 NOM-VARIABLE PIC forme.",
    example: "77 W-AGE PIC 99.",
    description:
        'Déclare une variable simple, indépendante, en zone B de la '
        'WORKING-STORAGE.',
  ),
  CheatItem(
    category: 'Variables',
    title: 'Groupes (01, 05...)',
    syntax:
        "01 NOM-GROUPE.\n   05 NOM-ITEM PIC X(10).\n   05 NOM-ITEM PIC 9(4).",
    example: "01 W-CLIENT.\n   05 W-NOM PIC X(20).\n   05 W-AGE PIC 99.",
    description:
        'Les niveaux imbriqués structurent les données : un groupe 01 '
        'contient des items élémentaires ou d\u2019autres groupes.',
  ),
  CheatItem(
    category: 'Variables',
    title: 'MOVE',
    syntax: "MOVE valeur TO variable.",
    example: "MOVE \"Marie\" TO W-NOM.\nMOVE 25 TO W-AGE.",
    description:
        'Recopie une valeur dans une variable ; la valeur est convertie si '
        'nécessaire vers la forme de la cible.',
  ),
  CheatItem(
    category: 'Variables',
    title: 'VALUE',
    syntax: "77 NOM-VARIABLE PIC forme VALUE valeur.",
    example: "77 W-TITRE PIC X(15) VALUE \"Bonjour\".",
    description:
        'Initialise une variable au lancement du programme, avant toute '
        'exécution.',
  ),
  CheatItem(
    category: 'Variables',
    title: 'INITIALIZE',
    syntax: "INITIALIZE variable [REPLACING NUMERIC BY 0\n    ALPHANUMERIC BY SPACE].",
    example:
        "INITIALIZE W-ENREG.\nINITIALIZE W-COMPTEUR REPLACING NUMERIC BY 0.",
    description:
        'Remet une variable à sa valeur de base : zéro pour les '
        'numériques, espaces pour les textes.',
  ),
  CheatItem(
    category: 'PIC',
    title: 'PIC X',
    syntax: "77 NOM PIC X(n).",
    example: "77 W-NOM PIC X(30).",
    description:
        'Alphanumérique : lettres, chiffres et symboles. Le type standard '
        'du texte en COBOL.',
  ),
  CheatItem(
    category: 'PIC',
    title: 'PIC 9',
    syntax: "77 NOM PIC 9(n).",
    example: "77 W-QUANTITE PIC 9(3).",
    description: 'Numérique : uniquement des chiffres, sans signe ni décimale.',
  ),
  CheatItem(
    category: 'PIC',
    title: 'PIC 9(n)V99',
    syntax: "77 NOM PIC 9(n)V99.",
    example: "77 W-PRIX PIC 9(5)V99.",
    description:
        'Numérique avec décimales implicites : le V marque la position de '
        'la virgule, qui n\u2019est pas stockée.',
  ),
  CheatItem(
    category: 'PIC',
    title: 'PIC S9',
    syntax: "77 NOM PIC S9(n).",
    example: "77 W-SOLDE PIC S9(6).",
    description:
        'Le S autorise le signe (+ ou -) : utile pour les soldes, '
        'différences et températures.',
  ),
  CheatItem(
    category: 'PIC',
    title: 'PIC Z et *',
    syntax: "77 NOM PIC Z(n)9.99.",
    example: "77 W-AFF PIC Z(4)9.\nMOVE 42 TO W-AFF.\nDISPLAY W-AFF.",
    description:
        'Les Z remplacent les zéros de tête par des espaces à '
        'l\u2019affichage ; les * les remplacent par des astérisques '
        '(chèques).',
  ),
  CheatItem(
    category: 'Calculs',
    title: 'COMPUTE',
    syntax: "COMPUTE variable = expression.",
    example: "COMPUTE W-TOTAL = W-PRIX * W-QUANTITE.",
    description:
        'Calcule une expression avec les opérateurs +, -, *, / et les '
        'parenthèses, puis range le résultat.',
  ),
  CheatItem(
    category: 'Calculs',
    title: 'ADD',
    syntax: "ADD valeur [valeur...] TO variable [GIVING variable].",
    example: "ADD 1 TO W-COMPTEUR.\nADD W-A, W-B GIVING W-SOMME.",
    description:
        'Additionne des valeurs. Sans GIVING, le résultat s\u2019ajoute à '
        'la variable cible ; avec GIVING, il va dans une autre variable.',
  ),
  CheatItem(
    category: 'Calculs',
    title: 'SUBTRACT',
    syntax: "SUBTRACT valeur [valeur...] FROM variable [GIVING variable].",
    example: "SUBTRACT W-RABAIS FROM W-PRIX.",
    description: 'Soustrait une ou plusieurs valeurs à une variable de départ.',
  ),
  CheatItem(
    category: 'Calculs',
    title: 'MULTIPLY',
    syntax: "MULTIPLY valeur BY valeur [GIVING variable].",
    example: "MULTIPLY W-TAUX BY W-BASE GIVING W-CALCUL.",
    description:
        'Multiplie deux valeurs ; l\u2019ordre des opérandes a son '
        'importance pour le type de la cible.',
  ),
  CheatItem(
    category: 'Calculs',
    title: 'DIVIDE',
    syntax: "DIVIDE valeur INTO valeur [GIVING variable]\n    [REMAINDER variable].",
    example: "DIVIDE W-TOTAL BY W-NB GIVING W-MOYENNE\n    REMAINDER W-RESTE.",
    description:
        'Divise deux valeurs ; REMAINDER récupère le reste de la division '
        'entière.',
  ),
  CheatItem(
    category: 'Conditions',
    title: 'IF / ELSE',
    syntax: "IF condition\n    instruction\nELSE\n    instruction\nEND-IF.",
    example: "IF W-AGE >= 18\n    DISPLAY \"Majeur\"\nELSE\n    DISPLAY \"Mineur\"\nEND-IF.",
    description:
        'Exécute un bloc de phrases selon qu\u2019une condition est vraie '
        'ou fausse. La branche ELSE est facultative.',
  ),
  CheatItem(
    category: 'Conditions',
    title: 'EVALUATE',
    syntax: "EVALUATE variable\n    WHEN valeur-1\n        instruction\n    WHEN OTHER\n        instruction\nEND-EVALUATE.",
    example: "EVALUATE W-MOIS\n    WHEN 1\n        DISPLAY \"Janvier\"\n    WHEN 2\n        DISPLAY \"Février\"\n    WHEN OTHER\n        DISPLAY \"Autre mois\"\nEND-EVALUATE.",
    description:
        'L\u2019équivalent du « switch » : compare une valeur à plusieurs '
        'cas et exécute le premier qui correspond.',
  ),
  CheatItem(
    category: 'Conditions',
    title: 'AND / OR / NOT',
    syntax: "IF cond-1 AND cond-2 OR NOT cond-3\n    instruction\nEND-IF.",
    example: "IF W-AGE >= 18 AND W-AUTORISATION = \"OUI\"\n    DISPLAY \"Admis\"\nEND-IF.",
    description:
        'Combine plusieurs conditions : AND (et), OR (ou), NOT (négation). '
        'L\u2019ordre de priorité se pilote par la grammaire du langage.',
  ),
  CheatItem(
    category: 'Conditions',
    title: 'Comparateurs',
    syntax: "IF a > b ...\nIF a = b ...\nIF a NOT < b ...",
    example: "IF W-PRIX > 100\n    DISPLAY \"Cher\"\nEND-IF.",
    description:
        'Compare des valeurs : >, <, =, >=, <= et NOT. La comparaison '
        'fonctionne aussi sur les textes (ordre alphabétique).',
  ),
  CheatItem(
    category: 'Conditions',
    title: 'Class conditions',
    syntax: "IF variable IS NUMERIC\nIF variable IS ALPHABETIC\nIF variable IS NOT SPACE",
    example: "IF W-SAISIE IS NUMERIC\n    COMPUTE W-VALEUR = W-SAISIE\nELSE\n    DISPLAY \"Erreur de saisie\"\nEND-IF.",
    description:
        'Teste la nature d\u2019une donnée avant de l\u2019utiliser : '
        'numérique, alphabétique, alphanumérique ou composée d\u2019espaces.',
  ),
  CheatItem(
    category: 'Boucles',
    title: 'PERFORM VARYING',
    syntax: "PERFORM VARYING i FROM 1 BY 1 UNTIL i > n\n    instruction\nEND-PERFORM.",
    example: "PERFORM VARYING I FROM 1 BY 1 UNTIL I > 5\n    DISPLAY I\nEND-PERFORM.",
    description:
        'Boucle avec un compteur : initialisation, pas (BY) et condition '
        'd\u2019arrêt (UNTIL).',
  ),
  CheatItem(
    category: 'Boucles',
    title: 'PERFORM UNTIL',
    syntax: "PERFORM UNTIL condition\n    instruction\nEND-PERFORM.",
    example: "PERFORM UNTIL W-REPONSE = \"O\"\n    DISPLAY \"Encore ?\"\n    ACCEPT W-REPONSE\nEND-PERFORM.",
    description:
        'Répète un bloc tant que la condition de fin n\u2019est pas '
        'vérifiée ; la condition est testée avant chaque tour.',
  ),
  CheatItem(
    category: 'Boucles',
    title: 'PERFORM TIMES',
    syntax: "PERFORM n TIMES\n    instruction\nEND-PERFORM.",
    example: "PERFORM 3 TIMES\n    DISPLAY \"COBOL !\"\nEND-PERFORM.",
    description:
        'Répète un bloc un nombre de fois fixe, connu à l\u2019avance.',
  ),
  CheatItem(
    category: 'Boucles',
    title: 'PERFORM ... THRU',
    syntax: "PERFORM paragraphe-1 THRU paragraphe-2.",
    example: "PERFORM P-INIT THRU P-CONTROLE.",
    description:
        'Exécute une suite de paragraphes consécutifs. Style ancien mais '
        'encore très répandu dans les programmes d\u2019entreprise.',
  ),
  CheatItem(
    category: 'Boucles',
    title: 'PERFORM inline',
    syntax: "PERFORM ...\n    instruction\nEND-PERFORM.",
    example: "PERFORM VARYING I FROM 1 BY 1 UNTIL I > 3\n    DISPLAY I\nEND-PERFORM.",
    description:
        'Le corps de la boucle est écrit entre PERFORM et END-PERFORM, '
        'sans paragraphe séparé : plus lisible pour les petites boucles.',
  ),
  CheatItem(
    category: 'Chaînes',
    title: 'MOVE texte',
    syntax: "MOVE \"texte\" TO variable-PIC-X.",
    example: "MOVE \"COBOL Retro Academy\" TO W-TITRE.",
    description:
        'Recopie un texte dans une variable alphanumérique ; le texte est '
        'complété d\u2019espaces si la variable est plus grande.',
  ),
  CheatItem(
    category: 'Chaînes',
    title: 'STRING',
    syntax: "STRING valeur [DELIMITED BY SIZE] ...\n    INTO variable.",
    example: "STRING \"Nom : \" DELIMITED BY SIZE\n       W-NOM DELIMITED BY SPACE\n  INTO W-COMPLET.",
    description:
        'Concatène plusieurs valeurs dans une seule variable, avec un '
        'délimiteur pour couper chaque source.',
  ),
  CheatItem(
    category: 'Chaînes',
    title: 'UNSTRING',
    syntax: "UNSTRING variable [DELIMITED BY d]\n    INTO cible-1, cible-2 ...",
    example:
        "UNSTRING W-PHRASE DELIMITED BY SPACE\n  INTO W-PREMIER, W-SECOND.",
    description:
        'Découpe une chaîne en plusieurs morceaux selon un délimiteur '
        '(espace, virgule\u2026).',
  ),
  CheatItem(
    category: 'Chaînes',
    title: 'INSPECT',
    syntax: "INSPECT variable REPLACING ALL a BY b.\nINSPECT variable TALLYING compteur FOR ALL a.",
    example: "INSPECT W-TEXTE REPLACING ALL \"a\" BY \"e\".",
    description:
        'Compte ou remplace des occurrences de caractères dans une '
        'chaîne, sans écrire de boucle.',
  ),
  CheatItem(
    category: 'Chaînes',
    title: 'Fonctions de chaînes',
    syntax: "FUNCTION UPPER-CASE(chaîne)\nFUNCTION LENGTH(chaîne)\nFUNCTION TRIM(chaîne)",
    example: "MOVE FUNCTION UPPER-CASE(W-NOM) TO W-MAJUSCULE.\nDISPLAY FUNCTION LENGTH(W-NOM).",
    description:
        'GnuCOBOL offre des fonctions intrinsèques : majuscules, longueur, '
        'suppression des espaces aux extrémités\u2026',
  ),
  CheatItem(
    category: 'Tableaux',
    title: 'OCCURS',
    syntax: "05 NOM OCCURS n TIMES PIC forme.",
    example: "01 W-LISTE.\n   05 W-ARTICLE OCCURS 10 TIMES PIC X(30).",
    description:
        'Déclare un tableau de n éléments identiques ; n doit être connu '
        'à la compilation.',
  ),
  CheatItem(
    category: 'Tableaux',
    title: 'OCCURS 2D',
    syntax: "05 LIGNE OCCURS n TIMES.\n   10 COLONNE OCCURS m TIMES PIC 9(x).",
    example: "01 W-GRILLE.\n   05 W-LIGNE OCCURS 3 TIMES.\n      10 W-CELLULE OCCURS 3 TIMES PIC 9.",
    description:
        'Deux OCCURS imbriqués construisent une matrice à deux dimensions '
        '(lignes, colonnes).',
  ),
  CheatItem(
    category: 'Tableaux',
    title: 'Indices',
    syntax: "nom-tableau(indice-1 [, indice-2])",
    example: "MOVE \"A\" TO W-ARTICLE(1).\nDISPLAY W-CELLULE(2, 3).",
    description:
        'On accède à un élément par son indice entre parenthèses ; le '
        'premier élément porte l\u2019indice 1.',
  ),
  CheatItem(
    category: 'Tableaux',
    title: 'Parcours de tableau',
    syntax: "PERFORM VARYING i FROM 1 BY 1 UNTIL i > n\n    traitement(tab(i))\nEND-PERFORM.",
    example: "PERFORM VARYING I FROM 1 BY 1 UNTIL I > 10\n    DISPLAY W-ARTICLE(I)\nEND-PERFORM.",
    description:
        'La boucle classique pour lire ou modifier tous les éléments '
        'd\u2019un tableau, un par un.',
  ),
  CheatItem(
    category: 'Tableaux',
    title: 'INDEXED BY',
    syntax: "05 NOM OCCURS n TIMES\n    INDEXED BY nom-index PIC forme.",
    example: "01 W-LISTE.\n   05 W-ITEM OCCURS 5 TIMES\n      INDEXED BY W-IX PIC X(10).",
    description:
        'INDEXED BY crée un index manipulable avec SET et SEARCH, adapté '
        'aux grandes tables et à la recherche dichotomique.',
  ),
  CheatItem(
    category: 'Fichiers',
    title: 'SELECT ... ASSIGN',
    syntax: "SELECT nom-logique ASSIGN TO \"nom-physique\"\n    ORGANIZATION IS LINE SEQUENTIAL.",
    example: "SELECT F-CLIENT ASSIGN TO \"clients.dat\"\n    ORGANIZATION IS LINE SEQUENTIAL.",
    description:
        'Relie le nom logique du fichier (utilisé dans le programme) au '
        'fichier physique présent sur le disque.',
  ),
  CheatItem(
    category: 'Fichiers',
    title: 'FD',
    syntax: "FD nom-logique.\n01 ENREGISTREMENT PIC forme.",
    example: "FD F-CLIENT.\n01 ENREG-CLIENT PIC X(80).",
    description:
        'Décrit la structure des enregistrements du fichier, dans la FILE '
        'SECTION de la DATA DIVISION.',
  ),
  CheatItem(
    category: 'Fichiers',
    title: 'OPEN',
    syntax: "OPEN INPUT fichier.   (lecture)\nOPEN OUTPUT fichier.  (création)\nOPEN I-O fichier.     (mise à jour)",
    example: "OPEN INPUT F-CLIENT.\nOPEN OUTPUT F-RESULTAT.",
    description:
        'Ouvre un fichier en lecture (INPUT), en écriture (OUTPUT) ou en '
        'lecture-écriture (I-O).',
  ),
  CheatItem(
    category: 'Fichiers',
    title: 'READ',
    syntax: "READ fichier\n    AT END\n        instruction\n    NOT AT END\n        instruction\nEND-READ.",
    example: "READ F-CLIENT\n    AT END\n        MOVE \"O\" TO W-FIN\n    NOT AT END\n        DISPLAY ENREG-CLIENT\nEND-READ.",
    description:
        'Lit l\u2019enregistrement suivant ; AT END se déclenche quand le '
        'fichier est épuisé.',
  ),
  CheatItem(
    category: 'Fichiers',
    title: 'WRITE / REWRITE',
    syntax: "WRITE enregistrement.\nREWRITE enregistrement.",
    example: "WRITE ENREG-CLIENT.\nREWRITE ENREG-CLIENT.",
    description:
        'WRITE ajoute un enregistrement (fichier en OUTPUT) ; REWRITE '
        'remplace l\u2019enregistrement courant (fichier en I-O).',
  ),
  CheatItem(
    category: 'Sous-programmes',
    title: 'CALL',
    syntax: "CALL \"NOM-PROGRAMME\" USING param-1, param-2.",
    example: "CALL \"CALCUL\" USING W-A, W-B, W-RESULTAT.",
    description:
        'Appelle un sous-programme en lui passant les données à partager '
        'entre parenthèses du USING.',
  ),
  CheatItem(
    category: 'Sous-programmes',
    title: 'PROCEDURE DIVISION USING',
    syntax: "PROCEDURE DIVISION USING param-1, param-2.",
    example: "PROCEDURE DIVISION USING W-A, W-B, W-RESULTAT.",
    description:
        'Dans le sous-programme, déclare les paramètres reçus ; ils '
        'correspondent aux arguments du CALL.',
  ),
  CheatItem(
    category: 'Sous-programmes',
    title: 'LINKAGE SECTION',
    syntax: "LINKAGE SECTION.\n77 PARAMETRE PIC forme.",
    example: "LINKAGE SECTION.\n77 L-A PIC 9(4).\n77 L-B PIC 9(4).",
    description:
        'Décrit les données partagées avec le programme appelant : ce '
        'sont les paramètres du CALL, sans valeur propre.',
  ),
  CheatItem(
    category: 'Sous-programmes',
    title: 'COPY',
    syntax: "COPY nom-copybook.",
    example: "COPY CLIENTS.",
    description:
        'Insère un fichier de définitions (copybook) : mêmes structures '
        'pour tous les programmes qui les utilisent.',
  ),
  CheatItem(
    category: 'Sous-programmes',
    title: 'RETURNING',
    syntax: "CALL \"NOM\" USING param RETURNING resultat.\nPROCEDURE DIVISION USING param RETURNING resultat.",
    example: "CALL \"VALIDE\" USING W-SAI RETURNING W-CODE.",
    description:
        'Permet au sous-programme de renvoyer une valeur unique au '
        'programme appelant, en plus des paramètres.',
  ),
];

/// Frise historique interactive : grandes dates du COBOL et de ses origines.
const List<HistoryEvent> kHistoryEvents = <HistoryEvent>[
  HistoryEvent(
    year: '1944-1945',
    title: 'Les premiers calculateurs électromécaniques',
    description:
        'En 1944, le Harvard Mark I, calculateur électromécanique piloté '
        'par cartes perforées, est mis en service pour des calculs '
        'automatiques. Grace Hopper y programme des tables de tir et '
        'documente minutieusement la machine. En 1945, sur le Mark II, '
        'elle découvre le premier « bug » : un insecte coincé dans un '
        'relais.',
    category: 'Origines',
  ),
  HistoryEvent(
    year: '1951',
    title: 'Le premier compilateur : l\u2019A-0 de Grace Hopper',
    description:
        'Grace Hopper conçoit le système A-0 : le premier compilateur, '
        'qui traduit des instructions symboliques en code machine. Pour la '
        'première fois, programmer ne signifie plus écrire en binaire. '
        'Ce travail fondera plus tard le langage COBOL.',
    category: 'Origines',
  ),
  HistoryEvent(
    year: '1952',
    title: 'UNIVAC I livré à une entreprise',
    description:
        'Le premier UNIVAC I est livré au Bureau du recensement américain, '
        'puis un second à General Electric en 1954. C\u2019est la naissance '
        'de l\u2019informatique commerciale : les entreprises découvrent le '
        'traitement automatisé des données de gestion.',
    category: 'Origines',
  ),
  HistoryEvent(
    year: '1957',
    title: 'FORTRAN, le premier langage de haut niveau diffusé',
    description:
        'IBM diffuse FORTRAN, le premier langage de haut niveau '
        'largement adopté, destiné aux calculs scientifiques. Son succès '
        'prouve qu\u2019un langage proche de l\u2019humain peut produire un '
        'code aussi rapide que le code machine. L\u2019idée inspirera '
        'directement la création de COBOL.',
    category: 'Origines',
  ),
  HistoryEvent(
    year: '1959',
    title: 'Création du CODASYL',
    description:
        'Le CODASYL (Conference on Data Systems Languages) est fondé, '
        'avec Grace Hopper et Mary Hawes parmi ses figures clés. Son but : '
        'créer un langage commun pour les applications commerciales, '
        'lisible et indépendant des constructeurs.',
    category: 'Origines',
  ),
  HistoryEvent(
    year: '1960',
    title: 'Les premières spécifications COBOL',
    description:
        'Le comité CODASYL publie les premières spécifications du '
        'langage, connues sous le nom de COBOL-60. Le sigle signifie '
        'Common Business Oriented Language : un langage conçu pour la '
        'gestion d\u2019entreprise et proche de l\u2019anglais.',
    category: 'Langage',
  ),
  HistoryEvent(
    year: '1961',
    title: 'Les premiers compilateurs COBOL',
    description:
        'Les premiers compilateurs COBOL apparaissent chez plusieurs '
        'constructeurs, dont IBM et UNIVAC. Le langage se diffuse '
        'rapidement dans les banques, les assurances et les '
        'administrations, qui y voient enfin un outil commun.',
    category: 'Langage',
  ),
  HistoryEvent(
    year: '1968',
    title: 'Première normalisation ANSI du COBOL',
    description:
        'L\u2019ANSI (American National Standards Institute) publie la '
        'première norme officielle du langage, le COBOL-68. Grâce à la '
        'standardisation, les programmes écrits chez un constructeur '
        'deviennent plus faciles à porter vers un autre.',
    category: 'Normes',
  ),
  HistoryEvent(
    year: '1974',
    title: 'ANSI COBOL-74',
    description:
        'La norme ANSI COBOL-74 modernise et clarifie le langage. '
        'C\u2019est la version qui s\u2019impose massivement dans les '
        'grandes entreprises et qui équipe encore une partie des '
        'mainframes aujourd\u2019hui.',
    category: 'Normes',
  ),
  HistoryEvent(
    year: '1985',
    title: 'ANSI COBOL-85',
    description:
        'La norme COBOL-85 introduit le COBOL structuré : END-IF, '
        'END-PERFORM, END-READ et l\u2019instruction EVALUATE. Le langage '
        'devient plus lisible et mieux adapté à la maintenance de '
        'programmes de plusieurs milliers de lignes.',
    category: 'Normes',
  ),
  HistoryEvent(
    year: '2002',
    title: 'COBOL 2002 : la version objet',
    description:
        'La norme COBOL 2002 ajoute la programmation orientée objet, les '
        'fonctions intrinsèques, le support XML et des types définis par '
        'l\u2019utilisateur. Le langage évolue tout en restant '
        'rétrocompatible avec les anciennes applications.',
    category: 'Langage',
  ),
  HistoryEvent(
    year: '2014',
    title: 'COBOL 2014',
    description:
        'La norme COBOL 2014 poursuit la modernisation : améliorations '
        'sur les données, la communication interprogrammes et '
        'l\u2019interopérabilité. Le compilateur libre GnuCOBOL, utilisé '
        'dans cette application, suit ces évolutions.',
    category: 'Normes',
  ),
  HistoryEvent(
    year: '2023-2024',
    title: 'COBOL, toujours critique dans les banques',
    description:
        'Des centaines de milliards de lignes de COBOL tournent encore '
        'dans les banques, les assurances et les administrations. Les '
        'mainframes sont modernisés et les banques recrutent des '
        'développeurs COBOL, tandis qu\u2019un projet de norme COBOL 2023 '
        'est à l\u2019étude.',
    category: 'Aujourd\u2019hui',
  ),
  HistoryEvent(
    year: 'Aujourd\u2019hui',
    title: 'Modernisation des systèmes hérités',
    description:
        'La modernisation des systèmes hérités bat son plein : ponts vers '
        'le cloud, refontes progressives, formation de nouvelles équipes. '
        'Savoir lire et maintenir du COBOL reste un atout très recherché '
        'sur le marché de l\u2019emploi.',
    category: 'Aujourd\u2019hui',
  ),
];
