import '../../core/models/models.dart';

/// Exercices de COBOL Retro Academy.
///
/// Cinquante exercices répartis sur dix niveaux (cinq exercices par niveau),
/// rédigés entièrement en français. Chaque exercice contient un objectif,
/// une consigne, des indices, une solution COBOL complète et vérifiée, ainsi
/// qu'une explication pédagogique.
const List<Exercise> kExercises = <Exercise>[
  // -------------------------------------------------------------------------
  // NIVEAU 1 : premiers pas (DISPLAY, variables, ACCEPT)
  // -------------------------------------------------------------------------
  Exercise(
    id: 'ex1',
    level: 1,
    title: 'Bonjour le monde',
    difficulty: 1,
    category: 'Affichage',
    objective: 'Écrire son tout premier programme COBOL et afficher un message à l\'écran avec DISPLAY.',
    instructions: 'Écris un programme COBOL complet nommé BONJOUR qui affiche le message « Bonjour le monde ! » à l\'écran, puis se termine proprement.',
    hints: [
      'Tout programme COBOL commence par la division IDENTIFICATION DIVISION.',
      'La partie exécutable s\'appelle PROCEDURE DIVISION.',
      'L\'instruction d\'affichage est DISPLAY ; l\'instruction de fin est STOP RUN.',
    ],
    solution:
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. BONJOUR.\n"
        "       PROCEDURE DIVISION.\n"
        "           DISPLAY \"Bonjour le monde !\".\n"
        "           STOP RUN.\n",
    explanation: 'Ce programme est minimal : IDENTIFICATION DIVISION identifie le programme grâce à PROGRAM-ID, puis PROCEDURE DIVISION contient les ordres exécutés dans l\'ordre. DISPLAY écrit le texte à l\'écran et STOP RUN termine le programme. C\'est la structure minimale de tout programme COBOL.',
  ),
  Exercise(
    id: 'ex2',
    level: 1,
    title: 'Afficher son prénom',
    difficulty: 1,
    category: 'Variables',
    objective: 'Déclarer une variable alphanumérique dans la DATA DIVISION et afficher sa valeur.',
    instructions: 'Écris un programme PRENOM qui déclare une variable WS-PRENOM de type X(20) contenant ton prénom, puis affiche « Bonjour, je m\'appelle <prénom> ! ».',
    hints: [
      'Les variables se déclarent dans WORKING-STORAGE SECTION.',
      'Un texte se déclare avec PIC X(n), où n est le nombre de caractères.',
      'VALUE permet de donner une valeur initiale à la variable dans sa déclaration.',
    ],
    solution:
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. PRENOM.\n"
        "       DATA DIVISION.\n"
        "       WORKING-STORAGE SECTION.\n"
        "       77 WS-PRENOM PIC X(20) VALUE \"Camille\".\n"
        "       PROCEDURE DIVISION.\n"
        "           DISPLAY \"Bonjour, je m\u2019appelle \" WS-PRENOM.\n"
        "           STOP RUN.\n",
    explanation: 'PIC X(20) réserve 20 caractères alphanumériques et VALUE initialise la variable au démarrage. DISPLAY juxtapose un littéral entre guillemets et une variable en les séparant par un espace : le COBOL concatène automatiquement les éléments affichés.',
  ),
  Exercise(
    id: 'ex3',
    level: 1,
    title: 'Afficher plusieurs lignes',
    difficulty: 1,
    category: 'Affichage',
    objective: 'Enchaîner plusieurs instructions DISPLAY pour afficher plusieurs lignes de texte.',
    instructions: 'Écris un programme TROISLIGNES qui affiche trois messages différents, chacun sur sa propre ligne de sortie.',
    hints: [
      'Chaque instruction DISPLAY produit une ligne de sortie.',
      'Les instructions s\'exécutent les unes après les autres dans PROCEDURE DIVISION.',
      'Pense à terminer le programme par STOP RUN.',
    ],
    solution:
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. TROISLIGNES.\n"
        "       PROCEDURE DIVISION.\n"
        "           DISPLAY \"Premiere ligne : bonjour !\".\n"
        "           DISPLAY \"Deuxieme ligne : le COBOL vit encore !\".\n"
        "           DISPLAY \"Troisieme ligne : STOP RUN termine le programme.\".\n"
        "           STOP RUN.\n",
    explanation: 'Le programme s\'exécute de haut en bas : chaque DISPLAY écrit une ligne indépendante. C\'est le principe de séquence : les ordres sont traités dans l\'ordre où ils sont écrits, du premier au dernier.',
  ),
  Exercise(
    id: 'ex4',
    level: 1,
    title: 'Demander un âge',
    difficulty: 2,
    category: 'Saisie',
    objective: 'Saisir une valeur au clavier avec ACCEPT puis l\'afficher avec DISPLAY.',
    instructions: 'Écris un programme AGE qui demande l\'âge de l\'utilisateur, lit la valeur dans une variable numérique, puis affiche « Vous avez <âge> ans. »',
    hints: [
      'Une variable numérique entière se déclare avec PIC 9(n).',
      'ACCEPT lit une valeur tapée au clavier dans la variable.',
      'DISPLAY peut afficher un texte et une variable sur la même ligne.',
    ],
    solution:
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. AGE.\n"
        "       DATA DIVISION.\n"
        "       WORKING-STORAGE SECTION.\n"
        "       77 WS-AGE PIC 9(3).\n"
        "       PROCEDURE DIVISION.\n"
        "           DISPLAY \"Quel est votre age ? \".\n"
        "           ACCEPT WS-AGE.\n"
        "           DISPLAY \"Vous avez \" WS-AGE \" ans.\".\n"
        "           STOP RUN.\n",
    explanation: 'ACCEPT transfère la valeur saisie au clavier dans la variable WS-AGE. PIC 9(3) accepte des entiers jusqu\'à 999. DISPLAY assemble un littéral, une variable et un autre littéral pour composer la phrase complète.',
  ),
  Exercise(
    id: 'ex5',
    level: 1,
    title: 'Afficher la date du jour',
    difficulty: 2,
    category: 'Variables',
    objective: 'Utiliser la fonction intrinsèque CURRENT-DATE pour récupérer et afficher la date du jour.',
    instructions: 'Écris un programme DATEJOUR qui récupère la date du jour grâce à FUNCTION CURRENT-DATE et l\'affiche au format AAAAMMJJ (par exemple 20260816).',
    hints: [
      'FUNCTION CURRENT-DATE renvoie une chaîne de 21 caractères : date et heure.',
      'La référence de position (1:8) extrait les 8 premiers caractères, soit l\'année, le mois et le jour.',
      'MOVE transfère le résultat dans une variable PIC 9(8).',
    ],
    solution:
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. DATEJOUR.\n"
        "       DATA DIVISION.\n"
        "       WORKING-STORAGE SECTION.\n"
        "       77 WS-DATE PIC 9(8).\n"
        "       PROCEDURE DIVISION.\n"
        "           MOVE FUNCTION CURRENT-DATE(1:8) TO WS-DATE.\n"
        "           DISPLAY \"Date du jour : \" WS-DATE.\n"
        "           STOP RUN.\n",
    explanation: 'FUNCTION CURRENT-DATE est une fonction intrinsèque qui renvoie la date et l\'heure système. La notation (1:8) est une référence de position : on prend 8 caractères à partir du premier, soit AAAAMMJJ. MOVE range ce résultat dans WS-DATE, que l\'on affiche ensuite.',
  ),

  // -------------------------------------------------------------------------
  // NIVEAU 2 : variables, addition, premières boucles
  // -------------------------------------------------------------------------
  Exercise(
    id: 'ex6',
    level: 2,
    title: 'Additionner deux nombres',
    difficulty: 2,
    category: 'Arithmétique',
    objective:
        'Lire deux nombres au clavier et calculer leur somme avec COMPUTE.',
    instructions: 'Écris un programme ADDITION qui demande deux nombres, les lit, calcule leur somme et affiche « La somme est : <résultat> ». Complète le code fourni.',
    starterCode:
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. ADDITION.\n"
        "       DATA DIVISION.\n"
        "       WORKING-STORAGE SECTION.\n"
        "       77 WS-N1 PIC 9(3).\n"
        "       77 WS-N2 PIC 9(3).\n"
        "       77 WS-SOMME PIC 9(4).\n"
        "       PROCEDURE DIVISION.\n"
        "           DISPLAY \"Premier nombre : \".\n"
        "           ACCEPT WS-N1.\n"
        "           DISPLAY \"Deuxieme nombre : \".\n"
        "           ACCEPT WS-N2.\n"
        "      *>    A COMPLETER : calculer WS-SOMME\n"
        "           DISPLAY \"La somme est : \" WS-SOMME.\n"
        "           STOP RUN.\n",
    hints: [
      'COMPUTE permet d\'évaluer une expression arithmétique.',
      'La syntaxe est COMPUTE variable = expression.',
      'PIC 9(4) pour WS-SOMME suffit pour additionner deux nombres de trois chiffres.',
    ],
    solution:
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. ADDITION.\n"
        "       DATA DIVISION.\n"
        "       WORKING-STORAGE SECTION.\n"
        "       77 WS-N1 PIC 9(3).\n"
        "       77 WS-N2 PIC 9(3).\n"
        "       77 WS-SOMME PIC 9(4).\n"
        "       PROCEDURE DIVISION.\n"
        "           DISPLAY \"Premier nombre : \".\n"
        "           ACCEPT WS-N1.\n"
        "           DISPLAY \"Deuxieme nombre : \".\n"
        "           ACCEPT WS-N2.\n"
        "           COMPUTE WS-SOMME = WS-N1 + WS-N2.\n"
        "           DISPLAY \"La somme est : \" WS-SOMME.\n"
        "           STOP RUN.\n",
    explanation: 'COMPUTE évalue l\'expression WS-N1 + WS-N2 et range le résultat dans WS-SOMME. La taille des variables est importante : avec des nombres jusqu\'à 999, la somme peut atteindre 1998, d\'où PIC 9(4). Sans une taille suffisante, le COBOL tronquerait le résultat (trop-plein).',
  ),
  Exercise(
    id: 'ex7',
    level: 2,
    title: 'Saisir son nom et son prénom',
    difficulty: 1,
    category: 'Saisie',
    objective: 'Combiner deux saisies ACCEPT et construire une phrase d\'accueil avec DISPLAY.',
    instructions: 'Écris un programme IDENTITE qui demande le nom puis le prénom de l\'utilisateur et affiche « Bonjour <prénom> <nom> ! ».',
    hints: [
      'Il faut deux variables PIC X(20) : WS-NOM et WS-PRENOM.',
      'On fait deux saisies ACCEPT, une par variable.',
      'DISPLAY juxtapose littéraux et variables dans l\'ordre voulu.',
    ],
    solution:
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. IDENTITE.\n"
        "       DATA DIVISION.\n"
        "       WORKING-STORAGE SECTION.\n"
        "       77 WS-NOM PIC X(20).\n"
        "       77 WS-PRENOM PIC X(20).\n"
        "       PROCEDURE DIVISION.\n"
        "           DISPLAY \"Votre nom : \".\n"
        "           ACCEPT WS-NOM.\n"
        "           DISPLAY \"Votre prenom : \".\n"
        "           ACCEPT WS-PRENOM.\n"
        "           DISPLAY \"Bonjour \" WS-PRENOM \" \" WS-NOM \" !\".\n"
        "           STOP RUN.\n",
    explanation: 'Chaque ACCEPT remplit une variable distincte. PIC X(20) laisse jusqu\'à 20 caractères par saisie. Lors de l\'affichage, le COBOL aligne les littéraux et les variables les uns après les autres : « Bonjour », le prénom, un espace, le nom, puis « ! ».',
  ),
  Exercise(
    id: 'ex8',
    level: 2,
    title: 'Compter de 1 à 5',
    difficulty: 2,
    category: 'Boucles',
    objective: 'Répéter une instruction avec une boucle PERFORM VARYING.',
    instructions: 'Écris un programme COMPTEUR qui affiche les nombres de 1 à 5, chacun sur sa ligne, en utilisant une boucle PERFORM VARYING.',
    hints: [
      'Une variable compteur WS-I sert de compteur de boucle.',
      'La syntaxe est PERFORM VARYING compteur FROM 1 BY 1 UNTIL condition.',
      'Le corps de la boucle se termine par END-PERFORM.',
    ],
    solution:
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. COMPTEUR.\n"
        "       DATA DIVISION.\n"
        "       WORKING-STORAGE SECTION.\n"
        "       77 WS-I PIC 9(2).\n"
        "       PROCEDURE DIVISION.\n"
        "           PERFORM VARYING WS-I FROM 1 BY 1 UNTIL WS-I > 5\n"
        "               DISPLAY \"Nombre : \" WS-I\n"
        "           END-PERFORM\n"
        "           STOP RUN.\n",
    explanation: 'PERFORM VARYING WS-I FROM 1 BY 1 UNTIL WS-I > 5 fait démarrer WS-I à 1 et l\'incrémente de 1 à chaque passage, tant que la condition n\'est pas vraie. Le bloc entre PERFORM et END-PERFORM est donc exécuté pour WS-I = 1, 2, 3, 4 puis 5.',
  ),
  Exercise(
    id: 'ex9',
    level: 2,
    title: 'Un salut personnalisé',
    difficulty: 1,
    category: 'Saisie',
    objective: 'Créer un petit programme interactif combinant question, saisie et réponse.',
    instructions: 'Écris un programme SALUT qui demande le nom de l\'utilisateur puis affiche « Salut <nom>, bienvenue au COBOL ! ».',
    hints: [
      'Une seule variable alphanumérique suffit : WS-NOM PIC X(20).',
      'Le message de question précède l\'instruction ACCEPT.',
      'DISPLAY utilise la variable saisie pour composer la réponse.',
    ],
    solution:
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. SALUT.\n"
        "       DATA DIVISION.\n"
        "       WORKING-STORAGE SECTION.\n"
        "       77 WS-NOM PIC X(20).\n"
        "       PROCEDURE DIVISION.\n"
        "           DISPLAY \"Comment t\u2019appelles-tu ? \".\n"
        "           ACCEPT WS-NOM.\n"
        "           DISPLAY \"Salut \" WS-NOM \", bienvenue au COBOL !\".\n"
        "           STOP RUN.\n",
    explanation: 'Ce programme montre le cycle complet d\'un dialogue : on affiche une question (DISPLAY), on attend une réponse (ACCEPT), puis on l\'utilise dans un message de bienvenue. WS-NOM reçoit ce que tape l\'utilisateur, espaces compris.',
  ),
  Exercise(
    id: 'ex10',
    level: 2,
    title: 'Compte en banque : dépôt et retrait',
    difficulty: 2,
    category: 'Arithmétique',
    objective: 'Utiliser les instructions ADD et SUBTRACT pour mettre à jour une variable.',
    instructions: 'Écris un programme COMPTE qui part d\'un solde initial nul. Il demande un montant de dépôt, l\'ajoute au solde avec ADD, puis demande un montant de retrait et le soustrait avec SUBTRACT. Enfin, il affiche le nouveau solde.',
    hints: [
      'Le solde se déclare avec une valeur initiale : PIC 9(6)V99 VALUE 0.',
      'ADD montant TO solde additionne un montant à une variable.',
      'SUBTRACT montant FROM solde soustrait un montant d\'une variable.',
    ],
    solution:
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. COMPTE.\n"
        "       DATA DIVISION.\n"
        "       WORKING-STORAGE SECTION.\n"
        "       77 WS-SOLDE PIC 9(6)V99 VALUE 0.\n"
        "       77 WS-MONTANT PIC 9(5)V99.\n"
        "       PROCEDURE DIVISION.\n"
        "           DISPLAY \"Montant du depot : \".\n"
        "           ACCEPT WS-MONTANT.\n"
        "           ADD WS-MONTANT TO WS-SOLDE.\n"
        "           DISPLAY \"Montant du retrait : \".\n"
        "           ACCEPT WS-MONTANT.\n"
        "           SUBTRACT WS-MONTANT FROM WS-SOLDE.\n"
        "           DISPLAY \"Nouveau solde : \" WS-SOLDE.\n"
        "           STOP RUN.\n",
    explanation: 'PIC 9(6)V99 permet des montants jusqu\'à 999999 avec deux décimales. ADD WS-MONTANT TO WS-SOLDE ajoute le dépôt au solde, et SUBTRACT WS-MONTANT FROM WS-SOLDE en retire le montant. La même variable WS-MONTANT est réutilisée pour la seconde saisie.',
  ),

  // -------------------------------------------------------------------------
  // NIVEAU 3 : calculs du quotidien (TVA, remise, moyenne, conversions)
  // -------------------------------------------------------------------------
  Exercise(
    id: 'ex11',
    level: 3,
    title: 'Calcul de TVA',
    difficulty: 2,
    category: 'Arithmétique',
    objective: 'Calculer la TVA et le prix TTC d\'un article à partir de son prix hors taxes.',
    instructions: 'Écris un programme TVA qui lit un prix hors taxes (PIC 9(4)V99), applique un taux de TVA de 20 %, puis affiche le montant de la TVA et le prix TTC. Complète le code fourni.',
    starterCode:
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. TVA.\n"
        "       DATA DIVISION.\n"
        "       WORKING-STORAGE SECTION.\n"
        "       77 WS-PRIX PIC 9(4)V99.\n"
        "       77 WS-TAUX-TVA PIC 9V99 VALUE 0.20.\n"
        "       77 WS-MONTANT-TVA PIC 9(4)V99.\n"
        "       77 WS-PRIX-TTC PIC 9(4)V99.\n"
        "       PROCEDURE DIVISION.\n"
        "           DISPLAY \"Prix hors taxes : \".\n"
        "           ACCEPT WS-PRIX.\n"
        "      *>    A COMPLETER : TVA, puis prix TTC\n"
        "           DISPLAY \"Montant de la TVA : \" WS-MONTANT-TVA.\n"
        "           DISPLAY \"Prix TTC : \" WS-PRIX-TTC.\n"
        "           STOP RUN.\n",
    hints: [
      'La TVA se calcule en multipliant le prix par le taux : WS-PRIX * WS-TAUX-TVA.',
      'Le prix TTC est la somme du prix HT et de la TVA.',
      'Dans PIC 9(4)V99, le V marque la position de la virgule : on tape les décimales comme deux chiffres.',
    ],
    solution:
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. TVA.\n"
        "       DATA DIVISION.\n"
        "       WORKING-STORAGE SECTION.\n"
        "       77 WS-PRIX PIC 9(4)V99.\n"
        "       77 WS-TAUX-TVA PIC 9V99 VALUE 0.20.\n"
        "       77 WS-MONTANT-TVA PIC 9(4)V99.\n"
        "       77 WS-PRIX-TTC PIC 9(4)V99.\n"
        "       PROCEDURE DIVISION.\n"
        "           DISPLAY \"Prix hors taxes : \".\n"
        "           ACCEPT WS-PRIX.\n"
        "           COMPUTE WS-MONTANT-TVA = WS-PRIX * WS-TAUX-TVA.\n"
        "           COMPUTE WS-PRIX-TTC = WS-PRIX + WS-MONTANT-TVA.\n"
        "           DISPLAY \"Montant de la TVA : \" WS-MONTANT-TVA.\n"
        "           DISPLAY \"Prix TTC : \" WS-PRIX-TTC.\n"
        "           STOP RUN.\n",
    explanation: 'Le V dans PIC 9(4)V99 est une virgule implicite : elle n\'occupe pas de caractère mais positionne la décimale. Le taux de TVA est stocké comme 0.20. Le premier COMPUTE isole la TVA, le second l\'ajoute au prix HT pour obtenir le prix TTC.',
  ),
  Exercise(
    id: 'ex12',
    level: 3,
    title: 'Calcul de remise',
    difficulty: 2,
    category: 'Arithmétique',
    objective: 'Calculer le montant d\'une remise en pourcentage et le prix final d\'un article.',
    instructions: 'Écris un programme REMISE qui lit un prix initial, applique une remise de 15 %, puis affiche le montant de la remise et le prix final après remise.',
    hints: [
      'Le pourcentage de remise est une variable PIC 9V99 VALUE 0.15.',
      'Le montant de la remise = prix × pourcentage.',
      'Le prix final = prix − remise.',
    ],
    solution:
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. REMISE.\n"
        "       DATA DIVISION.\n"
        "       WORKING-STORAGE SECTION.\n"
        "       77 WS-PRIX PIC 9(4)V99.\n"
        "       77 WS-REMISE-PCT PIC 9V99 VALUE 0.15.\n"
        "       77 WS-REMISE PIC 9(4)V99.\n"
        "       77 WS-PRIX-FINAL PIC 9(4)V99.\n"
        "       PROCEDURE DIVISION.\n"
        "           DISPLAY \"Prix initial : \".\n"
        "           ACCEPT WS-PRIX.\n"
        "           COMPUTE WS-REMISE = WS-PRIX * WS-REMISE-PCT.\n"
        "           COMPUTE WS-PRIX-FINAL = WS-PRIX - WS-REMISE.\n"
        "           DISPLAY \"Montant de la remise : \" WS-REMISE.\n"
        "           DISPLAY \"Prix final : \" WS-PRIX-FINAL.\n"
        "           STOP RUN.\n",
    explanation: 'Un pourcentage s\'écrit sous forme de fraction : 15 % devient 0.15. Le premier COMPUTE obtient le montant de la remise, le second le soustrait du prix initial. Les trois variables monétaires utilisent PIC 9(4)V99 pour deux décimales.',
  ),
  Exercise(
    id: 'ex13',
    level: 3,
    title: 'Calcul de moyenne',
    difficulty: 2,
    category: 'Arithmétique',
    objective: 'Calculer la moyenne de trois notes saisies au clavier.',
    instructions: 'Écris un programme MOYENNE qui lit trois notes sur 20, calcule leur moyenne et l\'affiche.',
    hints: [
      'Trois variables WS-N1, WS-N2, WS-N3 reçoivent les notes.',
      'La moyenne se calcule avec COMPUTE et des parenthèses : (N1 + N2 + N3) / 3.',
      'La variable de moyenne utilise PIC 9(3)V99 pour garder deux décimales.',
    ],
    solution:
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. MOYENNE.\n"
        "       DATA DIVISION.\n"
        "       WORKING-STORAGE SECTION.\n"
        "       77 WS-N1 PIC 9(3).\n"
        "       77 WS-N2 PIC 9(3).\n"
        "       77 WS-N3 PIC 9(3).\n"
        "       77 WS-MOYENNE PIC 9(3)V99.\n"
        "       PROCEDURE DIVISION.\n"
        "           DISPLAY \"Note 1 : \".\n"
        "           ACCEPT WS-N1.\n"
        "           DISPLAY \"Note 2 : \".\n"
        "           ACCEPT WS-N2.\n"
        "           DISPLAY \"Note 3 : \".\n"
        "           ACCEPT WS-N3.\n"
        "           COMPUTE WS-MOYENNE = (WS-N1 + WS-N2 + WS-N3) / 3.\n"
        "           DISPLAY \"Moyenne : \" WS-MOYENNE.\n"
        "           STOP RUN.\n",
    explanation: 'Les parenthèses imposent d\'additionner les trois notes avant la division par 3. Sans elles, le COBOL suivrait la priorité des opérateurs (* et / avant + et -) et le résultat serait faux. Sans arrondi, les décimales sont tronquées à la taille de la variable de réception.',
  ),
  Exercise(
    id: 'ex14',
    level: 3,
    title: 'Conversion euros vers dollars',
    difficulty: 2,
    category: 'Arithmétique',
    objective: 'Convertir un montant en euros vers des dollars grâce à un taux de change.',
    instructions: 'Écris un programme CONVERSION qui lit un montant en euros, le multiplie par un taux de change de 1,10 et affiche le résultat en dollars.',
    hints: [
      'Stocke le taux dans une variable PIC 9V99 VALUE 1.10.',
      'Le résultat est le produit du montant en euros et du taux.',
      'Utilise PIC 9(5)V99 pour le montant et le résultat.',
    ],
    solution:
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. CONVERSION.\n"
        "       DATA DIVISION.\n"
        "       WORKING-STORAGE SECTION.\n"
        "       77 WS-EUROS PIC 9(5)V99.\n"
        "       77 WS-TAUX PIC 9V99 VALUE 1.10.\n"
        "       77 WS-DOLLARS PIC 9(5)V99.\n"
        "       PROCEDURE DIVISION.\n"
        "           DISPLAY \"Montant en euros : \".\n"
        "           ACCEPT WS-EUROS.\n"
        "           COMPUTE WS-DOLLARS = WS-EUROS * WS-TAUX.\n"
        "           DISPLAY WS-EUROS \" euros = \" WS-DOLLARS \" dollars.\".\n"
        "           STOP RUN.\n",
    explanation: 'La conversion est une simple multiplication par un taux de change stocké en mémoire. Le DISPLAY assemble deux variables et des littéraux pour présenter la phrase complète. Avec la virgule implicite, on tape 10000 pour représenter 100,00 euros.',
  ),
  Exercise(
    id: 'ex15',
    level: 3,
    title: 'Conversion degrés Celsius en Fahrenheit',
    difficulty: 3,
    category: 'Arithmétique',
    objective: 'Appliquer une formule de conversion scientifique : F = C × 9 / 5 + 32.',
    instructions: 'Écris un programme CELSIUS qui lit une température en degrés Celsius (PIC S99V9 pour accepter les négatifs) et affiche sa conversion en degrés Fahrenheit avec la formule F = C × 9 / 5 + 32.',
    hints: [
      'PIC S99V9 permet les valeurs négatives : le S autorise le signe.',
      'La formule s\'écrit : COMPUTE WS-FAHRENHEIT = WS-CELSIUS * 9 / 5 + 32.',
      'La multiplication et la division sont prioritaires sur l\'addition.',
    ],
    solution:
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. CELSIUS.\n"
        "       DATA DIVISION.\n"
        "       WORKING-STORAGE SECTION.\n"
        "       77 WS-CELSIUS PIC S99V9.\n"
        "       77 WS-FAHRENHEIT PIC S999V9.\n"
        "       PROCEDURE DIVISION.\n"
        "           DISPLAY \"Temperature en degres Celsius : \".\n"
        "           ACCEPT WS-CELSIUS.\n"
        "           COMPUTE WS-FAHRENHEIT = WS-CELSIUS * 9 / 5 + 32.\n"
        "           DISPLAY WS-CELSIUS \" degres C = \" WS-FAHRENHEIT\n"
        "               \" degres F.\".\n"
        "           STOP RUN.\n",
    explanation: 'La formule F = C × 9 / 5 + 32 est traduite telle quelle : le COBOL évalue d\'abord C × 9 / 5 (multiplication et division, même priorité, de gauche à droite), puis ajoute 32. Le S dans PIC S99V9 conserve un éventuel signe négatif, indispensable pour les températures sous zéro.',
  ),

  // -------------------------------------------------------------------------
  // NIVEAU 4 : conditions (parité, majorité), salaire, facture
  // -------------------------------------------------------------------------
  Exercise(
    id: 'ex16',
    level: 4,
    title: 'Calcul de salaire',
    difficulty: 3,
    category: 'Arithmétique',
    objective: 'Calculer un salaire brut puis un salaire net en retirant les cotisations sociales.',
    instructions: 'Écris un programme SALAIRE qui lit un taux horaire et un nombre d\'heures travaillées, calcule le salaire brut (taux × heures), applique 22 % de cotisations sociales, puis affiche le brut et le net.',
    hints: [
      'Le salaire brut = taux horaire × nombre d\'heures.',
      'Les cotisations représentent 22 % du brut : PIC 9V99 VALUE 0.22.',
      'Le net = brut × (1 − cotisations).',
    ],
    solution:
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. SALAIRE.\n"
        "       DATA DIVISION.\n"
        "       WORKING-STORAGE SECTION.\n"
        "       77 WS-TAUX-HORAIRE PIC 9(4)V99.\n"
        "       77 WS-HEURES PIC 9(3).\n"
        "       77 WS-BRUT PIC 9(6)V99.\n"
        "       77 WS-COTISATIONS PIC 9V99 VALUE 0.22.\n"
        "       77 WS-NET PIC 9(6)V99.\n"
        "       PROCEDURE DIVISION.\n"
        "           DISPLAY \"Taux horaire : \".\n"
        "           ACCEPT WS-TAUX-HORAIRE.\n"
        "           DISPLAY \"Nombre d\u2019heures : \".\n"
        "           ACCEPT WS-HEURES.\n"
        "           COMPUTE WS-BRUT = WS-TAUX-HORAIRE * WS-HEURES.\n"
        "           COMPUTE WS-NET = WS-BRUT * (1 - WS-COTISATIONS).\n"
        "           DISPLAY \"Salaire brut : \" WS-BRUT.\n"
        "           DISPLAY \"Salaire net : \" WS-NET.\n"
        "           STOP RUN.\n",
    explanation: 'Le brut est le produit du taux horaire par le nombre d\'heures. Le net se calcule en multipliant le brut par (1 − cotisations), soit 78 % du brut : les parenthèses sont essentielles pour soustraire d\'abord le taux à 1.',
  ),
  Exercise(
    id: 'ex17',
    level: 4,
    title: 'Un nombre est-il pair ou impair ?',
    difficulty: 2,
    category: 'Conditions',
    objective: 'Tester la parité d\'un nombre avec FUNCTION MOD et une condition IF/ELSE.',
    instructions: 'Écris un programme PARITE qui lit un nombre entier, calcule son reste de division par 2 avec FUNCTION MOD et affiche « Le nombre est pair. » ou « Le nombre est impair. ».',
    hints: [
      'FUNCTION MOD(nombre, 2) renvoie le reste de la division entière par 2.',
      'Si le reste vaut 0, le nombre est pair ; sinon il est impair.',
      'La structure est IF condition ... ELSE ... END-IF.',
    ],
    solution:
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. PARITE.\n"
        "       DATA DIVISION.\n"
        "       WORKING-STORAGE SECTION.\n"
        "       77 WS-NOMBRE PIC 9(3).\n"
        "       77 WS-RESTE PIC 9.\n"
        "       PROCEDURE DIVISION.\n"
        "           DISPLAY \"Entrez un nombre entier : \".\n"
        "           ACCEPT WS-NOMBRE.\n"
        "           COMPUTE WS-RESTE = FUNCTION MOD(WS-NOMBRE, 2).\n"
        "           IF WS-RESTE = 0\n"
        "               DISPLAY \"Le nombre est pair.\"\n"
        "           ELSE\n"
        "               DISPLAY \"Le nombre est impair.\"\n"
        "           END-IF\n"
        "           STOP RUN.\n",
    explanation: 'FUNCTION MOD(a, b) renvoie le reste de la division entière de a par b. Ici, le reste de la division par 2 vaut 0 pour les nombres pairs et 1 pour les impairs. IF évalue la condition : si elle est vraie, le premier bloc est exécuté, sinon le bloc ELSE, puis END-IF ferme la structure.',
  ),
  Exercise(
    id: 'ex18',
    level: 4,
    title: 'Test de majorité',
    difficulty: 2,
    category: 'Conditions',
    objective: 'Utiliser une comparaison numérique dans une condition IF/ELSE.',
    instructions: 'Écris un programme MAJORITE qui lit l\'âge de l\'utilisateur et affiche « Vous êtes majeur. » s\'il a 18 ans ou plus, sinon « Vous êtes mineur. ».',
    hints: [
      'L\'âge est lu dans une variable PIC 9(3).',
      'La condition de majorité est WS-AGE >= 18.',
      'L\'opérateur de comparaison est >=, sans espace.',
    ],
    solution:
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. MAJORITE.\n"
        "       DATA DIVISION.\n"
        "       WORKING-STORAGE SECTION.\n"
        "       77 WS-AGE PIC 9(3).\n"
        "       PROCEDURE DIVISION.\n"
        "           DISPLAY \"Quel est votre age ? \".\n"
        "           ACCEPT WS-AGE.\n"
        "           IF WS-AGE >= 18\n"
        "               DISPLAY \"Vous etes majeur.\"\n"
        "           ELSE\n"
        "               DISPLAY \"Vous etes mineur.\"\n"
        "           END-IF\n"
        "           STOP RUN.\n",
    explanation: 'La condition WS-AGE >= 18 est un test numérique : si la valeur stockée est supérieure ou égale à 18, le premier bloc s\'exécute, sinon le second. END-IF marque la fin de la structure conditionnelle.',
  ),
  Exercise(
    id: 'ex19',
    level: 4,
    title: 'Facture simple',
    difficulty: 3,
    category: 'Arithmétique',
    objective: 'Créer un mini-éditeur de facture : total HT, TVA et total TTC.',
    instructions: 'Écris un programme FACTURE qui lit un prix unitaire et une quantité, calcule le total HT (prix × quantité), applique 20 % de TVA et affiche le total HT, le montant de la TVA et le total TTC.',
    hints: [
      'Le total HT = prix unitaire × quantité.',
      'La TVA = total HT × taux de 0.20.',
      'Le total TTC = total HT + TVA.',
    ],
    solution:
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. FACTURE.\n"
        "       DATA DIVISION.\n"
        "       WORKING-STORAGE SECTION.\n"
        "       77 WS-PRIX-UNITAIRE PIC 9(4)V99.\n"
        "       77 WS-QUANTITE PIC 9(3).\n"
        "       77 WS-TOTAL-HT PIC 9(6)V99.\n"
        "       77 WS-TAUX-TVA PIC 9V99 VALUE 0.20.\n"
        "       77 WS-MONTANT-TVA PIC 9(6)V99.\n"
        "       77 WS-TOTAL-TTC PIC 9(6)V99.\n"
        "       PROCEDURE DIVISION.\n"
        "           DISPLAY \"Prix unitaire : \".\n"
        "           ACCEPT WS-PRIX-UNITAIRE.\n"
        "           DISPLAY \"Quantite : \".\n"
        "           ACCEPT WS-QUANTITE.\n"
        "           COMPUTE WS-TOTAL-HT = WS-PRIX-UNITAIRE * WS-QUANTITE.\n"
        "           COMPUTE WS-MONTANT-TVA = WS-TOTAL-HT * WS-TAUX-TVA.\n"
        "           COMPUTE WS-TOTAL-TTC = WS-TOTAL-HT + WS-MONTANT-TVA.\n"
        "           DISPLAY \"Total HT : \" WS-TOTAL-HT.\n"
        "           DISPLAY \"Montant TVA : \" WS-MONTANT-TVA.\n"
        "           DISPLAY \"Total TTC : \" WS-TOTAL-TTC.\n"
        "           STOP RUN.\n",
    explanation: 'Ce programme enchaîne trois calculs : le montant hors taxes, puis la TVA qui en découle, puis le total TTC. Chaque variable est dimensionnée à PIC 9(6)V99 pour accepter des factures jusqu\'à 999999,99 euros. La quantité est entière, le prix unitaire comporte deux décimales.',
  ),
  Exercise(
    id: 'ex20',
    level: 4,
    title: 'Aire et périmètre d\'un rectangle',
    difficulty: 2,
    category: 'Arithmétique',
    objective: 'Découvrir l\'instruction MULTIPLY et combiner plusieurs calculs géométriques.',
    instructions: 'Écris un programme RECTANGLE qui lit la longueur et la largeur d\'un rectangle, calcule son aire avec MULTIPLY (longueur × largeur) et son périmètre avec COMPUTE (2 × (longueur + largeur)), puis affiche les deux résultats.',
    hints: [
      'L\'aire se calcule avec MULTIPLY longueur BY largeur GIVING aire.',
      'Le périmètre s\'écrit COMPUTE perimetre = 2 * (longueur + largeur).',
      'Les parenthèses assurent l\'addition avant la multiplication.',
    ],
    solution:
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. RECTANGLE.\n"
        "       DATA DIVISION.\n"
        "       WORKING-STORAGE SECTION.\n"
        "       77 WS-LONGUEUR PIC 9(4).\n"
        "       77 WS-LARGEUR PIC 9(4).\n"
        "       77 WS-AIRE PIC 9(8).\n"
        "       77 WS-PERIMETRE PIC 9(8).\n"
        "       PROCEDURE DIVISION.\n"
        "           DISPLAY \"Longueur du rectangle : \".\n"
        "           ACCEPT WS-LONGUEUR.\n"
        "           DISPLAY \"Largeur du rectangle : \".\n"
        "           ACCEPT WS-LARGEUR.\n"
        "           MULTIPLY WS-LONGUEUR BY WS-LARGEUR GIVING WS-AIRE.\n"
        "           COMPUTE WS-PERIMETRE = 2 * (WS-LONGUEUR + WS-LARGEUR).\n"
        "           DISPLAY \"Aire : \" WS-AIRE.\n"
        "           DISPLAY \"Perimetre : \" WS-PERIMETRE.\n"
        "           STOP RUN.\n",
    explanation: 'MULTIPLY A BY B GIVING C multiplie A par B et range le résultat dans C sans modifier A ni B. C\'est la forme explicite de la multiplication. COMPUTE reste plus flexible : l\'expression 2 * (L + l) additionne d\'abord les deux côtés grâce aux parenthèses, puis multiplie par 2.',
  ),

  // -------------------------------------------------------------------------
  // NIVEAU 5 : tableaux (OCCURS) et structures conditionnelles avancées
  // -------------------------------------------------------------------------
  Exercise(
    id: 'ex21',
    level: 5,
    title: 'Somme d\'une liste de nombres',
    difficulty: 3,
    category: 'Tableaux',
    objective: 'Déclarer un tableau avec OCCURS, le remplir en boucle et calculer sa somme.',
    instructions: 'Écris un programme SOMMELISTE qui déclare un tableau de 5 nombres (PIC 9(3) OCCURS 5 TIMES), demande les 5 valeurs à l\'utilisateur dans une boucle, puis affiche leur somme.',
    hints: [
      'Le tableau se déclare sous un niveau 01 avec OCCURS 5 TIMES.',
      'On accède à un élément avec WS-VALEUR(WS-I).',
      'Un compteur WS-SOMME initialisé à 0 reçoit chaque valeur par ADD.',
    ],
    solution:
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. SOMMELISTE.\n"
        "       DATA DIVISION.\n"
        "       WORKING-STORAGE SECTION.\n"
        "       01 WS-TABLEAU.\n"
        "           05 WS-VALEUR PIC 9(3) OCCURS 5 TIMES.\n"
        "       77 WS-I PIC 9(2).\n"
        "       77 WS-SOMME PIC 9(4) VALUE 0.\n"
        "       PROCEDURE DIVISION.\n"
        "           PERFORM VARYING WS-I FROM 1 BY 1 UNTIL WS-I > 5\n"
        "               DISPLAY \"Valeur \" WS-I \" : \"\n"
        "               ACCEPT WS-VALEUR(WS-I)\n"
        "               ADD WS-VALEUR(WS-I) TO WS-SOMME\n"
        "           END-PERFORM\n"
        "           DISPLAY \"La somme est : \" WS-SOMME.\n"
        "           STOP RUN.\n",
    explanation: 'OCCURS 5 TIMES crée 5 occurrences de la variable WS-VALEUR, indexées de 1 à 5. WS-VALEUR(WS-I) désigne l\'élément courant : la boucle remplit le tableau tout en additionnant chaque valeur dans WS-SOMME. On parcourt ainsi le tableau sans écrire cinq fois le même code.',
  ),
  Exercise(
    id: 'ex22',
    level: 5,
    title: 'Maximum d\'une liste',
    difficulty: 3,
    category: 'Tableaux',
    objective: 'Parcourir un tableau pour déterminer sa plus grande valeur.',
    instructions: 'Écris un programme MAXLISTE qui remplit un tableau de 5 valeurs, puis détermine et affiche la valeur maximale du tableau.',
    hints: [
      'Initialise WS-MAX avec le premier élément du tableau.',
      'Parcours les éléments à partir du deuxième avec une boucle.',
      'Si un élément est plus grand que WS-MAX, il devient le nouveau maximum.',
    ],
    solution:
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. MAXLISTE.\n"
        "       DATA DIVISION.\n"
        "       WORKING-STORAGE SECTION.\n"
        "       01 WS-TABLEAU.\n"
        "           05 WS-VALEUR PIC 9(3) OCCURS 5 TIMES.\n"
        "       77 WS-I PIC 9(2).\n"
        "       77 WS-MAX PIC 9(3).\n"
        "       PROCEDURE DIVISION.\n"
        "           PERFORM VARYING WS-I FROM 1 BY 1 UNTIL WS-I > 5\n"
        "               DISPLAY \"Valeur \" WS-I \" : \"\n"
        "               ACCEPT WS-VALEUR(WS-I)\n"
        "           END-PERFORM\n"
        "           MOVE WS-VALEUR(1) TO WS-MAX\n"
        "           PERFORM VARYING WS-I FROM 2 BY 1 UNTIL WS-I > 5\n"
        "               IF WS-VALEUR(WS-I) > WS-MAX\n"
        "                   MOVE WS-VALEUR(WS-I) TO WS-MAX\n"
        "               END-IF\n"
        "           END-PERFORM\n"
        "           DISPLAY \"La valeur maximale est : \" WS-MAX.\n"
        "           STOP RUN.\n",
    explanation: 'La recherche du maximum est un algorithme classique : on suppose d\'abord que le premier élément est le plus grand, puis on parcourt les suivants. Chaque élément plus grand que le maximum courant le remplace. À la fin, WS-MAX contient la plus grande valeur du tableau.',
  ),
  Exercise(
    id: 'ex23',
    level: 5,
    title: 'Moyenne arrondie de quatre notes',
    difficulty: 2,
    category: 'Arithmétique',
    objective: 'Utiliser DIVIDE ... GIVING avec la clause ROUNDED pour arrondir une moyenne.',
    instructions: 'Écris un programme MOYARRONDIE qui lit 4 notes dans un tableau, additionne les notes, puis calcule et affiche la moyenne arrondie à deux décimales grâce à DIVIDE ... GIVING ... ROUNDED.',
    hints: [
      'Un tableau OCCURS 4 TIMES stocke les notes.',
      'La somme s\'accumule dans WS-TOTAL avec ADD.',
      'La syntaxe est DIVIDE WS-TOTAL BY 4 GIVING WS-MOYENNE ROUNDED.',
    ],
    solution:
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. MOYARRONDIE.\n"
        "       DATA DIVISION.\n"
        "       WORKING-STORAGE SECTION.\n"
        "       01 WS-NOTES.\n"
        "           05 WS-NOTE PIC 9(3) OCCURS 4 TIMES.\n"
        "       77 WS-I PIC 9(2).\n"
        "       77 WS-TOTAL PIC 9(4) VALUE 0.\n"
        "       77 WS-MOYENNE PIC 9(3)V99.\n"
        "       PROCEDURE DIVISION.\n"
        "           PERFORM VARYING WS-I FROM 1 BY 1 UNTIL WS-I > 4\n"
        "               DISPLAY \"Note \" WS-I \" : \"\n"
        "               ACCEPT WS-NOTE(WS-I)\n"
        "               ADD WS-NOTE(WS-I) TO WS-TOTAL\n"
        "           END-PERFORM\n"
        "           DIVIDE WS-TOTAL BY 4 GIVING WS-MOYENNE ROUNDED.\n"
        "           DISPLAY \"Moyenne arrondie : \" WS-MOYENNE.\n"
        "           STOP RUN.\n",
    explanation: 'DIVIDE WS-TOTAL BY 4 GIVING WS-MOYENNE effectue une division et place le quotient dans WS-MOYENNE. La clause ROUNDED arrondit le quotient à la précision de la variable de réception au lieu de tronquer : 12,335 devient 12,34 et non 12,33. C\'est indispensable pour les notes et les montants.',
  ),
  Exercise(
    id: 'ex24',
    level: 5,
    title: 'Somme des entiers de 1 à N',
    difficulty: 2,
    category: 'Boucles',
    objective: 'Accumuler des valeurs dans une boucle dont la borne dépend de la saisie.',
    instructions: 'Écris un programme SOMMEN qui lit un entier N, additionne tous les entiers de 1 à N et affiche « La somme de 1 a <N> est : <somme>. »',
    hints: [
      'La boucle PERFORM VARYING parcourt de 1 jusqu\'à WS-N.',
      'Chaque itération additionne WS-I dans un accumulateur WS-SOMME.',
      'L\'accumulateur doit être initialisé à 0.',
    ],
    solution:
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. SOMMEN.\n"
        "       DATA DIVISION.\n"
        "       WORKING-STORAGE SECTION.\n"
        "       77 WS-N PIC 9(3).\n"
        "       77 WS-I PIC 9(3).\n"
        "       77 WS-SOMME PIC 9(6) VALUE 0.\n"
        "       PROCEDURE DIVISION.\n"
        "           DISPLAY \"Entrez un entier N : \".\n"
        "           ACCEPT WS-N.\n"
        "           PERFORM VARYING WS-I FROM 1 BY 1 UNTIL WS-I > WS-N\n"
        "               ADD WS-I TO WS-SOMME\n"
        "           END-PERFORM\n"
        "           DISPLAY \"La somme de 1 a \" WS-N \" est : \" WS-SOMME.\n"
        "           STOP RUN.\n",
    explanation: 'La borne de la boucle dépend de la saisie : WS-I démarre à 1 et la boucle s\'arrête dès que WS-I dépasse WS-N. L\'accumulateur WS-SOMME doit être initialisé à 0 avant la boucle, sinon il contiendrait des valeurs résiduelles. PIC 9(6) suffit pour N jusqu\'à 999 (somme maximale 499500).',
  ),
  Exercise(
    id: 'ex25',
    level: 5,
    title: 'Mini calculatrice',
    difficulty: 3,
    category: 'Conditions',
    objective: 'Créer une calculatrice avec EVALUATE pour choisir l\'opération selon le caractère saisi.',
    instructions: 'Écris un programme CALCULATRICE qui lit deux nombres et un opérateur parmi +, -, * et /, puis affiche le résultat. Utilise EVALUATE pour sélectionner l\'opération et affiche un message d\'erreur si l\'opérateur est inconnu.',
    hints: [
      'L\'opérateur est une variable PIC X lue avec ACCEPT.',
      'EVALUATE WS-OPERATEUR compare la variable à des littéraux entre guillemets.',
      'La branche WHEN OTHER traite les cas non prévus.',
    ],
    solution:
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. CALCULATRICE.\n"
        "       DATA DIVISION.\n"
        "       WORKING-STORAGE SECTION.\n"
        "       77 WS-A PIC S9(4).\n"
        "       77 WS-B PIC S9(4).\n"
        "       77 WS-OPERATEUR PIC X.\n"
        "       77 WS-RESULTAT PIC S9(8).\n"
        "       PROCEDURE DIVISION.\n"
        "           DISPLAY \"Premier nombre : \".\n"
        "           ACCEPT WS-A.\n"
        "           DISPLAY \"Operateur (+ - * /) : \".\n"
        "           ACCEPT WS-OPERATEUR.\n"
        "           DISPLAY \"Deuxieme nombre : \".\n"
        "           ACCEPT WS-B.\n"
        "           EVALUATE WS-OPERATEUR\n"
        "               WHEN \"+\"\n"
        "                   COMPUTE WS-RESULTAT = WS-A + WS-B\n"
        "               WHEN \"-\"\n"
        "                   COMPUTE WS-RESULTAT = WS-A - WS-B\n"
        "               WHEN \"*\"\n"
        "                   COMPUTE WS-RESULTAT = WS-A * WS-B\n"
        "               WHEN \"/\"\n"
        "                   COMPUTE WS-RESULTAT = WS-A / WS-B\n"
        "               WHEN OTHER\n"
        "                   DISPLAY \"Operateur inconnu.\"\n"
        "           END-EVALUATE\n"
        "           IF WS-OPERATEUR = \"+\" OR \"-\" OR \"*\" OR \"/\"\n"
        "               DISPLAY WS-A \" \" WS-OPERATEUR \" \" WS-B\n"
        "                   \" = \" WS-RESULTAT\n"
        "           END-IF\n"
        "           STOP RUN.\n",
    explanation: 'EVALUATE agit comme un interrupteur : il compare WS-OPERATEUR à chaque WHEN et exécute la première branche qui correspond. WHEN OTHER est la branche par défaut. Le IF final n\'affiche le résultat que si l\'opérateur était reconnu. La division d\'entiers tronque le reste : PIC S9(8) pour le résultat, S pour autoriser les négatifs.',
  ),

  // -------------------------------------------------------------------------
  // NIVEAU 6 : boucles avancées, chaînes (STRING, UNSTRING, INSPECT)
  // -------------------------------------------------------------------------
  Exercise(
    id: 'ex26',
    level: 6,
    title: 'Table de multiplication',
    difficulty: 3,
    category: 'Boucles',
    objective: 'Générer la table de multiplication d\'un nombre saisi avec une boucle.',
    instructions: 'Écris un programme TABLEMULTI qui lit un nombre entre 1 et 12 et affiche sa table de multiplication de 1 à 12, ligne par ligne.',
    hints: [
      'Une boucle PERFORM VARYING de 1 à 12 parcourt les multiplicateurs.',
      'Chaque ligne calcule WS-N * WS-I puis l\'affiche.',
      'WS-PRODUIT PIC 9(3) contient le produit.',
    ],
    solution:
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. TABLEMULTI.\n"
        "       DATA DIVISION.\n"
        "       WORKING-STORAGE SECTION.\n"
        "       77 WS-N PIC 9(2).\n"
        "       77 WS-I PIC 9(2).\n"
        "       77 WS-PRODUIT PIC 9(3).\n"
        "       PROCEDURE DIVISION.\n"
        "           DISPLAY \"Nombre entre 1 et 12 : \".\n"
        "           ACCEPT WS-N.\n"
        "           PERFORM VARYING WS-I FROM 1 BY 1 UNTIL WS-I > 12\n"
        "               COMPUTE WS-PRODUIT = WS-N * WS-I\n"
        "               DISPLAY WS-N \" x \" WS-I \" = \" WS-PRODUIT\n"
        "           END-PERFORM\n"
        "           STOP RUN.\n",
    explanation: 'La boucle fait varier le multiplicateur de 1 à 12. À chaque itération, on calcule le produit puis on affiche la ligne « N x I = produit ». Le plus grand produit possible est 12 × 12 = 144, d\'où PIC 9(3) pour WS-PRODUIT.',
  ),
  Exercise(
    id: 'ex27',
    level: 6,
    title: 'Compter les mots d\'une phrase',
    difficulty: 3,
    category: 'Chaînes',
    objective: 'Utiliser INSPECT TALLYING pour compter les espaces d\'une chaîne et en déduire le nombre de mots.',
    instructions: 'Écris un programme NBREMOIS qui lit une phrase, compte ses espaces avec INSPECT TALLYING et affiche le nombre de mots estimé (espaces + 1).',
    hints: [
      'La phrase se lit dans WS-PHRASE PIC X(80).',
      'INSPECT WS-PHRASE TALLYING WS-NB-ESPACES FOR ALL " " compte les espaces.',
      'Le nombre de mots approximatif est le nombre d\'espaces plus un.',
    ],
    solution:
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. NBREMOIS.\n"
        "       DATA DIVISION.\n"
        "       WORKING-STORAGE SECTION.\n"
        "       77 WS-PHRASE PIC X(80).\n"
        "       77 WS-NB-ESPACES PIC 9(2) VALUE 0.\n"
        "       77 WS-NB-MOTS PIC 9(2).\n"
        "       PROCEDURE DIVISION.\n"
        "           DISPLAY \"Saisissez une phrase : \".\n"
        "           ACCEPT WS-PHRASE.\n"
        "           INSPECT WS-PHRASE TALLYING WS-NB-ESPACES\n"
        "               FOR ALL \" \".\n"
        "           COMPUTE WS-NB-MOTS = WS-NB-ESPACES + 1.\n"
        "           DISPLAY \"La phrase contient \" WS-NB-MOTS \" mots.\".\n"
        "           STOP RUN.\n",
    explanation: 'INSPECT ... TALLYING parcourt la chaîne et compte les occurrences du caractère espace dans WS-NB-ESPACES. Le nombre de mots est alors approximativement le nombre d\'espaces plus un. Cette méthode est simple mais imparfaite : deux espaces consécutifs faussent le résultat, d\'où la mention estimé.',
  ),
  Exercise(
    id: 'ex28',
    level: 6,
    title: 'Construire un message avec STRING',
    difficulty: 3,
    category: 'Chaînes',
    objective: 'Assembler plusieurs morceaux de texte dans une variable avec l\'instruction STRING.',
    instructions: 'Écris un programme CONCATENE qui lit un nom et une année de naissance, puis construit avec STRING un message de la forme « Bonjour <nom>, ne(e) en <année> » stocké dans WS-MESSAGE, avant de l\'afficher.',
    hints: [
      'WS-MESSAGE PIC X(50) reçoit le message construit.',
      'STRING juxtapose des littéraux et des variables INTO la variable cible.',
      'La structure se termine par END-STRING.',
    ],
    solution:
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. CONCATENE.\n"
        "       DATA DIVISION.\n"
        "       WORKING-STORAGE SECTION.\n"
        "       77 WS-NOM PIC X(15).\n"
        "       77 WS-ANNEE PIC 9(4).\n"
        "       01 WS-MESSAGE PIC X(50).\n"
        "       PROCEDURE DIVISION.\n"
        "           DISPLAY \"Votre nom : \".\n"
        "           ACCEPT WS-NOM.\n"
        "           DISPLAY \"Votre annee de naissance : \".\n"
        "           ACCEPT WS-ANNEE.\n"
        "           STRING \"Bonjour \" WS-NOM \", ne(e) en \" WS-ANNEE\n"
        "               INTO WS-MESSAGE\n"
        "           END-STRING\n"
        "           DISPLAY WS-MESSAGE.\n"
        "           STOP RUN.\n",
    explanation: 'STRING assemble les sources les unes après les autres dans la variable cible, de gauche à droite. La valeur numérique WS-ANNEE est traitée comme sa représentation en caractères. WS-MESSAGE est préalablement rempli d\'espaces : STRING écrase le début et le reste reste à blanc.',
  ),
  Exercise(
    id: 'ex29',
    level: 6,
    title: 'Découper une date avec UNSTRING',
    difficulty: 4,
    category: 'Chaînes',
    objective: 'Décomposer une chaîne en plusieurs champs grâce à UNSTRING et à un délimiteur.',
    instructions: 'Écris un programme DECOUPE qui lit une date au format JJ/MM/AAAA, la découpe avec UNSTRING DELIMITED BY "/" en trois champs jour, mois et année, puis affiche chacun d\'eux.',
    hints: [
      'UNSTRING décompose une chaîne selon le délimiteur donné.',
      'WS-JOUR, WS-MOIS et WS-ANNEE reçoivent les trois morceaux.',
      'Le délimiteur "/" n\'apparaît pas dans les résultats.',
    ],
    solution:
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. DECOUPE.\n"
        "       DATA DIVISION.\n"
        "       WORKING-STORAGE SECTION.\n"
        "       77 WS-DATE-TEXTE PIC X(10).\n"
        "       77 WS-JOUR PIC XX.\n"
        "       77 WS-MOIS PIC XX.\n"
        "       77 WS-ANNEE PIC X(4).\n"
        "       PROCEDURE DIVISION.\n"
        "           DISPLAY \"Date au format JJ/MM/AAAA : \".\n"
        "           ACCEPT WS-DATE-TEXTE.\n"
        "           UNSTRING WS-DATE-TEXTE DELIMITED BY \"/\"\n"
        "               INTO WS-JOUR WS-MOIS WS-ANNEE\n"
        "           END-UNSTRING\n"
        "           DISPLAY \"Jour : \" WS-JOUR.\n"
        "           DISPLAY \"Mois : \" WS-MOIS.\n"
        "           DISPLAY \"Annee : \" WS-ANNEE.\n"
        "           STOP RUN.\n",
    explanation: 'UNSTRING est l\'inverse de STRING : il parcourt la source et coupe à chaque occurrence du délimiteur, en plaçant chaque morceau dans les variables de la liste INTO. Avec « 15/08/2026 », on obtient jour=15, mois=08, année=2026. Les délimiteurs ne sont pas recopiés dans les champs de destination.',
  ),
  Exercise(
    id: 'ex30',
    level: 6,
    title: 'Compter les pairs et les impairs de 1 à 20',
    difficulty: 3,
    category: 'Conditions',
    objective:
        'Combiner boucle, fonction MOD et conditions pour classer des nombres.',
    instructions: 'Écris un programme PAIRIMPAIR qui parcourt les entiers de 1 à 20 avec une boucle, teste la parité de chacun avec FUNCTION MOD et compte séparément les pairs et les impairs. Affiche les deux compteurs.',
    hints: [
      'Un compteur pour les pairs, un autre pour les impairs, tous deux initialisés à 0.',
      'FUNCTION MOD(WS-I, 2) vaut 0 pour les pairs.',
      'ADD 1 TO compteur incrémente le bon compteur dans chaque branche.',
    ],
    solution:
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. PAIRIMPAIR.\n"
        "       DATA DIVISION.\n"
        "       WORKING-STORAGE SECTION.\n"
        "       77 WS-I PIC 9(2).\n"
        "       77 WS-RESTE PIC 9.\n"
        "       77 WS-NB-PAIRS PIC 9(2) VALUE 0.\n"
        "       77 WS-NB-IMPAIRS PIC 9(2) VALUE 0.\n"
        "       PROCEDURE DIVISION.\n"
        "           PERFORM VARYING WS-I FROM 1 BY 1 UNTIL WS-I > 20\n"
        "               COMPUTE WS-RESTE = FUNCTION MOD(WS-I, 2)\n"
        "               IF WS-RESTE = 0\n"
        "                   ADD 1 TO WS-NB-PAIRS\n"
        "               ELSE\n"
        "                   ADD 1 TO WS-NB-IMPAIRS\n"
        "               END-IF\n"
        "           END-PERFORM\n"
        "           DISPLAY \"Nombres pairs : \" WS-NB-PAIRS.\n"
        "           DISPLAY \"Nombres impairs : \" WS-NB-IMPAIRS.\n"
        "           STOP RUN.\n",
    explanation: 'La boucle parcourt les entiers de 1 à 20. Pour chacun, FUNCTION MOD(WS-I, 2) renvoie 0 ou 1 : la condition oriente l\'incrément vers le bon compteur. Au final, WS-NB-PAIRS vaut 10 et WS-NB-IMPAIRS vaut 10, ce qui permet de vérifier le résultat.',
  ),

  // -------------------------------------------------------------------------
  // NIVEAU 7 : algorithmes (tri, recherche) et manipulation de chaînes
  // -------------------------------------------------------------------------
  Exercise(
    id: 'ex31',
    level: 7,
    title: 'Trier un tableau (tri à bulles)',
    difficulty: 4,
    category: 'Tableaux',
    objective:
        'Implémenter l\'algorithme du tri à bulles sur un tableau COBOL.',
    instructions: 'Écris un programme TRI qui lit le nombre de valeurs à trier (au plus 10), remplit un tableau, le trie en ordre croissant avec l\'algorithme du tri à bulles, puis affiche le tableau trié.',
    hints: [
      'Deux boucles imbriquées comparent des éléments adjacents.',
      'La permutation utilise une variable temporaire WS-TEMP.',
      'La boucle interne s\'arrête avant la zone déjà triée : UNTIL WS-J > WS-NB - WS-I.',
    ],
    solution:
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. TRI.\n"
        "       DATA DIVISION.\n"
        "       WORKING-STORAGE SECTION.\n"
        "       01 WS-TABLEAU.\n"
        "           05 WS-VALEUR PIC 9(3) OCCURS 10 TIMES.\n"
        "       77 WS-I PIC 99.\n"
        "       77 WS-J PIC 99.\n"
        "       77 WS-TEMP PIC 9(3).\n"
        "       77 WS-NB PIC 99.\n"
        "       PROCEDURE DIVISION.\n"
        "           DISPLAY \"Combien de valeurs (max 10) ? \".\n"
        "           ACCEPT WS-NB.\n"
        "           PERFORM VARYING WS-I FROM 1 BY 1 UNTIL WS-I > WS-NB\n"
        "               DISPLAY \"Valeur \" WS-I \" : \"\n"
        "               ACCEPT WS-VALEUR(WS-I)\n"
        "           END-PERFORM\n"
        "           PERFORM VARYING WS-I FROM 1 BY 1 UNTIL WS-I >= WS-NB\n"
        "               PERFORM VARYING WS-J FROM 1 BY 1\n"
        "                       UNTIL WS-J > WS-NB - WS-I\n"
        "                   IF WS-VALEUR(WS-J) > WS-VALEUR(WS-J + 1)\n"
        "                       MOVE WS-VALEUR(WS-J) TO WS-TEMP\n"
        "                       MOVE WS-VALEUR(WS-J + 1) TO WS-VALEUR(WS-J)\n"
        "                       MOVE WS-TEMP TO WS-VALEUR(WS-J + 1)\n"
        "                   END-IF\n"
        "               END-PERFORM\n"
        "           END-PERFORM\n"
        "           DISPLAY \"Tableau trie : \".\n"
        "           PERFORM VARYING WS-I FROM 1 BY 1 UNTIL WS-I > WS-NB\n"
        "               DISPLAY WS-VALEUR(WS-I)\n"
        "           END-PERFORM\n"
        "           STOP RUN.\n",
    explanation: 'Le tri à bulles fait remonter les grandes valeurs vers la fin du tableau : à chaque passage, chaque élément est comparé à son voisin de droite et permuté si nécessaire. La permutation se fait par l\'intermédiaire de WS-TEMP pour ne rien perdre. Après NB-1 passages, le tableau est trié.',
  ),
  Exercise(
    id: 'ex32',
    level: 7,
    title: 'Rechercher une valeur dans un tableau',
    difficulty: 3,
    category: 'Tableaux',
    objective:
        'Parcourir un tableau pour retrouver la position d\'une valeur cible.',
    instructions: 'Écris un programme RECHERCHE qui remplit un tableau de 8 valeurs, demande une valeur cible, parcourt le tableau et affiche la position de la première occurrence trouvée. Si elle est absente, affiche « Valeur absente du tableau. ».',
    hints: [
      'Un drapeau WS-TROUVE initialisé à "N" mémorise si la valeur a été trouvée.',
      'La condition WS-VALEUR(WS-I) = WS-CIBLE teste chaque élément.',
      'On affiche WS-I, la position, quand la cible est trouvée.',
    ],
    solution:
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. RECHERCHE.\n"
        "       DATA DIVISION.\n"
        "       WORKING-STORAGE SECTION.\n"
        "       01 WS-TABLEAU.\n"
        "           05 WS-VALEUR PIC 9(3) OCCURS 8 TIMES.\n"
        "       77 WS-I PIC 99.\n"
        "       77 WS-CIBLE PIC 9(3).\n"
        "       77 WS-TROUVE PIC X VALUE \"N\".\n"
        "       PROCEDURE DIVISION.\n"
        "           PERFORM VARYING WS-I FROM 1 BY 1 UNTIL WS-I > 8\n"
        "               DISPLAY \"Valeur \" WS-I \" : \"\n"
        "               ACCEPT WS-VALEUR(WS-I)\n"
        "           END-PERFORM\n"
        "           DISPLAY \"Valeur a rechercher : \".\n"
        "           ACCEPT WS-CIBLE.\n"
        "           PERFORM VARYING WS-I FROM 1 BY 1 UNTIL WS-I > 8\n"
        "               IF WS-VALEUR(WS-I) = WS-CIBLE\n"
        "                   DISPLAY \"Trouvee en position \" WS-I\n"
        "                   MOVE \"O\" TO WS-TROUVE\n"
        "               END-IF\n"
        "           END-PERFORM\n"
        "           IF WS-TROUVE = \"N\"\n"
        "               DISPLAY \"Valeur absente du tableau.\"\n"
        "           END-IF\n"
        "           STOP RUN.\n",
    explanation: 'La boucle compare chaque élément du tableau à la cible. Le drapeau WS-TROUVE passe de "N" à "O" dès qu\'une correspondance apparaît, ce qui permet d\'afficher le message d\'absence après la boucle. Ici on peut signaler plusieurs occurrences : une variante courante consiste à arrêter la boucle dès la première trouvée.',
  ),
  Exercise(
    id: 'ex33',
    level: 7,
    title: 'Compter les occurrences d\'une lettre',
    difficulty: 3,
    category: 'Chaînes',
    objective: 'Compter les occurrences d\'un caractère dans un texte avec INSPECT TALLYING.',
    instructions: 'Écris un programme COMPTELE qui lit un texte, compte combien de fois la lettre « e » y apparaît avec INSPECT TALLYING, puis affiche le résultat.',
    hints: [
      'Le texte se lit dans WS-TEXTE PIC X(80).',
      'INSPECT WS-TEXTE TALLYING WS-NB FOR ALL "e" compte les e.',
      'WS-NB doit être initialisé à 0.',
    ],
    solution:
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. COMPTELE.\n"
        "       DATA DIVISION.\n"
        "       WORKING-STORAGE SECTION.\n"
        "       77 WS-TEXTE PIC X(80).\n"
        "       77 WS-NB PIC 9(3) VALUE 0.\n"
        "       PROCEDURE DIVISION.\n"
        "           DISPLAY \"Saisissez un texte : \".\n"
        "           ACCEPT WS-TEXTE.\n"
        "           INSPECT WS-TEXTE TALLYING WS-NB FOR ALL \"e\".\n"
        "           DISPLAY \"La lettre e apparait \" WS-NB \" fois.\".\n"
        "           STOP RUN.\n",
    explanation: 'INSPECT ... TALLYING WS-NB FOR ALL "e" compte toutes les occurrences exactes de la lettre « e » dans WS-TEXTE. Le compteur reçoit le nombre total de correspondances, majuscules non comprises : il faudrait compter « E » séparément pour les inclure.',
  ),
  Exercise(
    id: 'ex34',
    level: 7,
    title: 'Inverser un nombre de trois chiffres',
    difficulty: 4,
    category: 'Arithmétique',
    objective: 'Décomposer un nombre en unités, dizaines et centaines par des calculs entiers.',
    instructions: 'Écris un programme INVERSE qui lit un nombre à trois chiffres (par exemple 123) et affiche son inverse (321) en recomposant unités, dizaines et centaines.',
    hints: [
      'La centaine s\'obtient par division entière : nombre / 100.',
      'L\'unité s\'obtient avec FUNCTION MOD(nombre, 10).',
      'La dizaine est (nombre / 10) − centaine × 10.',
    ],
    solution:
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. INVERSE.\n"
        "       DATA DIVISION.\n"
        "       WORKING-STORAGE SECTION.\n"
        "       77 WS-NOMBRE PIC 9(3).\n"
        "       77 WS-CENTAINE PIC 9.\n"
        "       77 WS-DIZAINE PIC 9.\n"
        "       77 WS-UNITE PIC 9.\n"
        "       77 WS-INVERSE PIC 9(3).\n"
        "       PROCEDURE DIVISION.\n"
        "           DISPLAY \"Nombre a 3 chiffres : \".\n"
        "           ACCEPT WS-NOMBRE.\n"
        "           COMPUTE WS-CENTAINE = WS-NOMBRE / 100.\n"
        "           COMPUTE WS-UNITE = FUNCTION MOD(WS-NOMBRE, 10).\n"
        "           COMPUTE WS-DIZAINE = (WS-NOMBRE / 10)\n"
        "               - (WS-CENTAINE * 10).\n"
        "           COMPUTE WS-INVERSE = WS-UNITE * 100\n"
        "               + WS-DIZAINE * 10 + WS-CENTAINE.\n"
        "           DISPLAY \"Nombre inverse : \" WS-INVERSE.\n"
        "           STOP RUN.\n",
    explanation: 'La division entière et le reste (MOD) permettent d\'isoler chaque chiffre : pour 123, centaine = 1, dizaine = 2, unité = 3. On recompose ensuite l\'inverse en replaçant unité, dizaine et centaine : 3×100 + 2×10 + 1 = 321. Les parenthèses garantissent l\'ordre des opérations.',
  ),
  Exercise(
    id: 'ex35',
    level: 7,
    title: 'Jeu de devinette',
    difficulty: 3,
    category: 'Boucles',
    objective: 'Créer une boucle PERFORM UNTIL interactive avec des messages de guidage.',
    instructions: 'Écris un programme DEVINETTE qui cache un nombre mystère (par exemple 42). Le joueur propose des nombres : s\'il est trop grand ou trop petit, un message le dit, et la boucle continue jusqu\'à la bonne réponse. Affiche le nombre d\'essais.',
    hints: [
      'PERFORM UNTIL WS-ESSAI = WS-MYSTERE répète la saisie tant que la réponse est fausse.',
      'Un compteur WS-TENTATIVES s\'incrémente à chaque proposition.',
      'IF/ELSE imbriqués distinguent « trop grand » et « trop petit ».',
    ],
    solution:
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. DEVINETTE.\n"
        "       DATA DIVISION.\n"
        "       WORKING-STORAGE SECTION.\n"
        "       77 WS-MYSTERE PIC 9(2) VALUE 42.\n"
        "       77 WS-ESSAI PIC 9(2).\n"
        "       77 WS-TENTATIVES PIC 9(2) VALUE 0.\n"
        "       PROCEDURE DIVISION.\n"
        "           DISPLAY \"Devinez le nombre mystere entre 1 et 100 !\".\n"
        "           PERFORM UNTIL WS-ESSAI = WS-MYSTERE\n"
        "               DISPLAY \"Votre proposition : \"\n"
        "               ACCEPT WS-ESSAI\n"
        "               ADD 1 TO WS-TENTATIVES\n"
        "               IF WS-ESSAI > WS-MYSTERE\n"
        "                   DISPLAY \"Trop grand !\"\n"
        "               ELSE\n"
        "                   IF WS-ESSAI < WS-MYSTERE\n"
        "                       DISPLAY \"Trop petit !\"\n"
        "                   END-IF\n"
        "               END-IF\n"
        "           END-PERFORM\n"
        "           DISPLAY \"Bravo ! Trouve en \" WS-TENTATIVES \" essais.\".\n"
        "           STOP RUN.\n",
    explanation: 'PERFORM UNTIL teste la condition avant chaque passage : la boucle se répète tant que la proposition diffère du nombre mystère. À chaque essai, le compteur augmente. Quand la bonne valeur est saisie, aucune des deux branches ne s\'affiche et la condition devient vraie, ce qui sort de la boucle.',
  ),

  // -------------------------------------------------------------------------
  // NIVEAU 8 : algorithmes numériques et tableaux de notes
  // -------------------------------------------------------------------------
  Exercise(
    id: 'ex36',
    level: 8,
    title: 'PGCD de deux nombres (algorithme d\'Euclide)',
    difficulty: 4,
    category: 'Arithmétique',
    objective: 'Implémenter l\'algorithme d\'Euclide pour calculer le plus grand commun diviseur.',
    instructions: 'Écris un programme PGCD qui lit deux nombres entiers et calcule leur plus grand commun diviseur grâce à l\'algorithme d\'Euclide : tant que le second nombre n\'est pas nul, on le remplace par le reste de la division du premier par le second.',
    hints: [
      'FUNCTION MOD(WS-A, WS-B) donne le reste de la division.',
      'La boucle PERFORM UNTIL WS-B = 0 répète le calcul du reste.',
      'À chaque passage, WS-B devient WS-A et WS-RESTE devient WS-B.',
    ],
    solution:
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. PGCD.\n"
        "       DATA DIVISION.\n"
        "       WORKING-STORAGE SECTION.\n"
        "       77 WS-A PIC 9(3).\n"
        "       77 WS-B PIC 9(3).\n"
        "       77 WS-RESTE PIC 9(3).\n"
        "       PROCEDURE DIVISION.\n"
        "           DISPLAY \"Premier nombre : \".\n"
        "           ACCEPT WS-A.\n"
        "           DISPLAY \"Deuxieme nombre : \".\n"
        "           ACCEPT WS-B.\n"
        "           PERFORM UNTIL WS-B = 0\n"
        "               COMPUTE WS-RESTE = FUNCTION MOD(WS-A, WS-B)\n"
        "               MOVE WS-B TO WS-A\n"
        "               MOVE WS-RESTE TO WS-B\n"
        "           END-PERFORM\n"
        "           DISPLAY \"Le PGCD est : \" WS-A.\n"
        "           STOP RUN.\n",
    explanation: 'L\'algorithme d\'Euclide remplace progressivement le couple (a, b) par (b, a mod b) jusqu\'à ce que b soit nul ; le PGCD est alors le dernier a non nul. Exemple : (48, 18) → (18, 12) → (12, 6) → (6, 0), le PGCD vaut 6. Les variables étant positives, le reste est toujours valide.',
  ),
  Exercise(
    id: 'ex37',
    level: 8,
    title: 'Calculer une puissance',
    difficulty: 3,
    category: 'Boucles',
    objective:
        'Calculer base exposant par multiplications répétées dans une boucle.',
    instructions: 'Écris un programme PUISSANCE qui lit une base et un exposant, calcule base puissance exposant par des multiplications répétées, puis affiche le résultat.',
    hints: [
      'WS-RESULTAT démarre à 1 (identité de la multiplication).',
      'La boucle s\'exécute autant de fois que l\'exposant.',
      'Chaque passage multiplie WS-RESULTAT par WS-BASE.',
    ],
    solution:
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. PUISSANCE.\n"
        "       DATA DIVISION.\n"
        "       WORKING-STORAGE SECTION.\n"
        "       77 WS-BASE PIC 9(2).\n"
        "       77 WS-EXPOSANT PIC 9(2).\n"
        "       77 WS-RESULTAT PIC 9(6) VALUE 1.\n"
        "       77 WS-I PIC 9(2).\n"
        "       PROCEDURE DIVISION.\n"
        "           DISPLAY \"Base : \".\n"
        "           ACCEPT WS-BASE.\n"
        "           DISPLAY \"Exposant : \".\n"
        "           ACCEPT WS-EXPOSANT.\n"
        "           PERFORM VARYING WS-I FROM 1 BY 1 UNTIL WS-I > WS-EXPOSANT\n"
        "               COMPUTE WS-RESULTAT = WS-RESULTAT * WS-BASE\n"
        "           END-PERFORM\n"
        "           DISPLAY WS-BASE \" puissance \" WS-EXPOSANT\n"
        "               \" = \" WS-RESULTAT.\n"
        "           STOP RUN.\n",
    explanation: 'La puissance par multiplication répétée exige que WS-RESULTAT parte de 1 : multiplier par la base autant de fois que l\'exposant donne base exposant. Exemple : 2 puissance 3 donne 1×2×2×2 = 8. Attention au dimensionnement : PIC 9(6) limite le résultat ; un exposant trop grand provoquerait un trop-plein.',
  ),
  Exercise(
    id: 'ex38',
    level: 8,
    title: 'Facture détaillée multi-articles',
    difficulty: 4,
    category: 'Arithmétique',
    objective: 'Additionner plusieurs lignes d\'articles dans une boucle et calculer les totaux.',
    instructions: 'Écris un programme FACTURE2 qui demande le nombre d\'articles, puis pour chacun son nom, sa quantité et son prix unitaire. Il accumule le total HT ligne par ligne, applique 20 % de TVA et affiche le total HT et le total TTC.',
    hints: [
      'Le total HT est accumulé à chaque itération avec COMPUTE sur WS-TOTAL-HT.',
      'La TVA se calcule une seule fois après la boucle.',
      'WS-TOTAL-HT doit être initialisé à 0.',
    ],
    solution:
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. FACTURE2.\n"
        "       DATA DIVISION.\n"
        "       WORKING-STORAGE SECTION.\n"
        "       77 WS-NOM-ARTICLE PIC X(20).\n"
        "       77 WS-QUANTITE PIC 9(3).\n"
        "       77 WS-PRIX PIC 9(4)V99.\n"
        "       77 WS-NB-ARTICLES PIC 9(2).\n"
        "       77 WS-I PIC 9(2).\n"
        "       77 WS-TOTAL-HT PIC 9(6)V99 VALUE 0.\n"
        "       77 WS-TAUX-TVA PIC 9V99 VALUE 0.20.\n"
        "       77 WS-TOTAL-TTC PIC 9(7)V99.\n"
        "       PROCEDURE DIVISION.\n"
        "           DISPLAY \"Nombre d\u2019articles : \".\n"
        "           ACCEPT WS-NB-ARTICLES.\n"
        "           PERFORM VARYING WS-I FROM 1 BY 1\n"
        "                   UNTIL WS-I > WS-NB-ARTICLES\n"
        "               DISPLAY \"Article \" WS-I \" : \"\n"
        "               ACCEPT WS-NOM-ARTICLE\n"
        "               DISPLAY \"Quantite : \"\n"
        "               ACCEPT WS-QUANTITE\n"
        "               DISPLAY \"Prix unitaire : \"\n"
        "               ACCEPT WS-PRIX\n"
        "               COMPUTE WS-TOTAL-HT = WS-TOTAL-HT\n"
        "                   + WS-QUANTITE * WS-PRIX\n"
        "           END-PERFORM\n"
        "           COMPUTE WS-TOTAL-TTC = WS-TOTAL-HT\n"
        "               + WS-TOTAL-HT * WS-TAUX-TVA.\n"
        "           DISPLAY \"Total HT : \" WS-TOTAL-HT.\n"
        "           DISPLAY \"Total TTC : \" WS-TOTAL-TTC.\n"
        "           STOP RUN.\n",
    explanation: 'La boucle lit chaque article et enrichit le total HT à chaque passage : WS-TOTAL-HT = WS-TOTAL-HT + quantité × prix. C\'est le principe de l\'accumulateur. La TVA n\'est appliquée qu\'une fois, après la boucle, sur le total final. WS-TOTAL-TTC est dimensionné à PIC 9(7)V99 pour absorber la TVA.',
  ),
  Exercise(
    id: 'ex39',
    level: 8,
    title: 'Notes : minimum, maximum et moyenne',
    difficulty: 4,
    category: 'Tableaux',
    objective: 'Combiner parcours de tableau, accumulateur et calcul d\'arrondi sur des notes.',
    instructions: 'Écris un programme NOTES qui lit un nombre de notes (au plus 10), les stocke dans un tableau, puis affiche la note minimale, la note maximale et la moyenne arrondie de la classe.',
    hints: [
      'Le minimum et le maximum s\'initialisent tous deux avec la première note.',
      'Un parcours à partir de la deuxième note met à jour min et max.',
      'La moyenne s\'arrondit avec COMPUTE ... ROUNDED.',
    ],
    solution:
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. NOTES.\n"
        "       DATA DIVISION.\n"
        "       WORKING-STORAGE SECTION.\n"
        "       01 WS-NOTES.\n"
        "           05 WS-NOTE PIC 9(3) OCCURS 10 TIMES.\n"
        "       77 WS-NB PIC 9(2).\n"
        "       77 WS-I PIC 9(2).\n"
        "       77 WS-MIN PIC 9(3).\n"
        "       77 WS-MAX PIC 9(3).\n"
        "       77 WS-SOMME PIC 9(4) VALUE 0.\n"
        "       77 WS-MOYENNE PIC 9(3)V99.\n"
        "       PROCEDURE DIVISION.\n"
        "           DISPLAY \"Nombre de notes (max 10) : \".\n"
        "           ACCEPT WS-NB.\n"
        "           PERFORM VARYING WS-I FROM 1 BY 1 UNTIL WS-I > WS-NB\n"
        "               DISPLAY \"Note \" WS-I \" : \"\n"
        "               ACCEPT WS-NOTE(WS-I)\n"
        "               ADD WS-NOTE(WS-I) TO WS-SOMME\n"
        "           END-PERFORM\n"
        "           MOVE WS-NOTE(1) TO WS-MIN\n"
        "           MOVE WS-NOTE(1) TO WS-MAX\n"
        "           PERFORM VARYING WS-I FROM 2 BY 1 UNTIL WS-I > WS-NB\n"
        "               IF WS-NOTE(WS-I) < WS-MIN\n"
        "                   MOVE WS-NOTE(WS-I) TO WS-MIN\n"
        "               END-IF\n"
        "               IF WS-NOTE(WS-I) > WS-MAX\n"
        "                   MOVE WS-NOTE(WS-I) TO WS-MAX\n"
        "               END-IF\n"
        "           END-PERFORM\n"
        "           COMPUTE WS-MOYENNE ROUNDED = WS-SOMME / WS-NB.\n"
        "           DISPLAY \"Minimum : \" WS-MIN.\n"
        "           DISPLAY \"Maximum : \" WS-MAX.\n"
        "           DISPLAY \"Moyenne : \" WS-MOYENNE.\n"
        "           STOP RUN.\n",
    explanation: 'Ce programme illustre trois techniques : l\'accumulateur (WS-SOMME) rempli pendant la saisie, le minimum et le maximum (initialisés avec la première note puis mis à jour en parcourant les suivantes), et l\'arrondi avec COMPUTE ... ROUNDED pour la moyenne à deux décimales.',
  ),
  Exercise(
    id: 'ex40',
    level: 8,
    title: 'Évaluation d\'un élève avec mentions',
    difficulty: 3,
    category: 'Conditions',
    objective: 'Utiliser EVALUATE TRUE avec des conditions numériques pour attribuer une mention.',
    instructions: 'Écris un programme EVALUATION qui lit 5 notes dans un tableau, calcule la moyenne, puis affiche la mention correspondante : « tres bien » (≥ 16), « bien » (≥ 14), « assez bien » (≥ 12), « admis » (≥ 10), sinon « refuse ». Utilise EVALUATE TRUE.',
    hints: [
      'EVALUATE TRUE teste des conditions au lieu d\'une seule valeur.',
      'Les branches WHEN s\'évaluent dans l\'ordre : la première vraie gagne.',
      'Répète l\'ordre des seuils du plus haut au plus bas.',
    ],
    solution:
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. EVALUATION.\n"
        "       DATA DIVISION.\n"
        "       WORKING-STORAGE SECTION.\n"
        "       01 WS-NOTES.\n"
        "           05 WS-NOTE PIC 9(3) OCCURS 5 TIMES.\n"
        "       77 WS-I PIC 9(2).\n"
        "       77 WS-SOMME PIC 9(4) VALUE 0.\n"
        "       77 WS-MOYENNE PIC 9(3)V99.\n"
        "       PROCEDURE DIVISION.\n"
        "           PERFORM VARYING WS-I FROM 1 BY 1 UNTIL WS-I > 5\n"
        "               DISPLAY \"Note \" WS-I \" : \"\n"
        "               ACCEPT WS-NOTE(WS-I)\n"
        "               ADD WS-NOTE(WS-I) TO WS-SOMME\n"
        "           END-PERFORM\n"
        "           COMPUTE WS-MOYENNE = WS-SOMME / 5.\n"
        "           DISPLAY \"Moyenne : \" WS-MOYENNE.\n"
        "           EVALUATE TRUE\n"
        "               WHEN WS-MOYENNE >= 16\n"
        "                   DISPLAY \"Mention tres bien.\"\n"
        "               WHEN WS-MOYENNE >= 14\n"
        "                   DISPLAY \"Mention bien.\"\n"
        "               WHEN WS-MOYENNE >= 12\n"
        "                   DISPLAY \"Mention assez bien.\"\n"
        "               WHEN WS-MOYENNE >= 10\n"
        "                   DISPLAY \"Admis(e).\"\n"
        "               WHEN OTHER\n"
        "                   DISPLAY \"Refuse(e).\"\n"
        "           END-EVALUATE\n"
        "           STOP RUN.\n",
    explanation: 'EVALUATE TRUE transforme une cascade de tests en une structure lisible : chaque WHEN est une condition évaluée dans l\'ordre, et la première vraie sélectionne la branche. L\'ordre des seuils est crucial : on teste d\'abord les plus hautes mentions, sinon 17 déclencherait à tort la première branche « plus grand ou égal à 14 ».',
  ),

  // -------------------------------------------------------------------------
  // NIVEAU 9 : fichiers (SELECT, FD, OPEN, READ, WRITE, CLOSE)
  // -------------------------------------------------------------------------
  Exercise(
    id: 'ex41',
    level: 9,
    title: 'Lire un fichier et afficher ses lignes',
    difficulty: 4,
    category: 'Fichiers',
    objective: 'Ouvrir un fichier texte en lecture et afficher chacune de ses lignes à l\'écran.',
    instructions: 'Écris un programme LIREFICHIER qui déclare un fichier texte donnees.txt (SELECT et FD), l\'ouvre en entrée, lit chaque ligne avec READ ... AT END et l\'affiche, puis ferme le fichier. Complète le code fourni.',
    starterCode:
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. LIREFICHIER.\n"
        "       ENVIRONMENT DIVISION.\n"
        "       INPUT-OUTPUT SECTION.\n"
        "       FILE-CONTROL.\n"
        "           SELECT FICHIER-ENTREE ASSIGN TO \"donnees.txt\"\n"
        "               ORGANIZATION IS LINE SEQUENTIAL.\n"
        "       DATA DIVISION.\n"
        "       FILE SECTION.\n"
        "       FD FICHIER-ENTREE.\n"
        "       01 ENREGISTREMENT PIC X(80).\n"
        "       WORKING-STORAGE SECTION.\n"
        "       77 FIN-TRAITEMENT PIC X VALUE \"N\".\n"
        "       PROCEDURE DIVISION.\n"
        "           OPEN INPUT FICHIER-ENTREE.\n"
        "      *>    A COMPLETER : boucle de lecture avec READ / AT END\n"
        "           CLOSE FICHIER-ENTREE.\n"
        "           DISPLAY \"Lecture du fichier terminee.\".\n"
        "           STOP RUN.\n",
    hints: [
      'OPEN INPUT ouvre le fichier en lecture.',
      'READ ... AT END est obligatoire pour détecter la fin du fichier.',
      'Le drapeau FIN-TRAITEMENT, mis à "O" en fin de fichier, arrête la boucle PERFORM UNTIL.',
    ],
    solution:
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. LIREFICHIER.\n"
        "       ENVIRONMENT DIVISION.\n"
        "       INPUT-OUTPUT SECTION.\n"
        "       FILE-CONTROL.\n"
        "           SELECT FICHIER-ENTREE ASSIGN TO \"donnees.txt\"\n"
        "               ORGANIZATION IS LINE SEQUENTIAL.\n"
        "       DATA DIVISION.\n"
        "       FILE SECTION.\n"
        "       FD FICHIER-ENTREE.\n"
        "       01 ENREGISTREMENT PIC X(80).\n"
        "       WORKING-STORAGE SECTION.\n"
        "       77 FIN-TRAITEMENT PIC X VALUE \"N\".\n"
        "       PROCEDURE DIVISION.\n"
        "           OPEN INPUT FICHIER-ENTREE.\n"
        "           PERFORM UNTIL FIN-TRAITEMENT = \"O\"\n"
        "               READ FICHIER-ENTREE\n"
        "                   AT END\n"
        "                       MOVE \"O\" TO FIN-TRAITEMENT\n"
        "                   NOT AT END\n"
        "                       DISPLAY ENREGISTREMENT\n"
        "               END-READ\n"
        "           END-PERFORM.\n"
        "           CLOSE FICHIER-ENTREE.\n"
        "           DISPLAY \"Lecture du fichier terminee.\".\n"
        "           STOP RUN.\n",
    explanation: 'SELECT relie un nom logique (FICHIER-ENTREE) au fichier physique donnees.txt. Le FD décrit l\'enregistrement lu, ici une ligne de 80 caractères. READ remplit l\'enregistrement : AT END se déclenche quand plus aucune ligne n\'existe et lève le drapeau qui arrête la boucle. CLOSE libère le fichier.',
  ),
  Exercise(
    id: 'ex42',
    level: 9,
    title: 'Écrire des lignes dans un fichier',
    difficulty: 4,
    category: 'Fichiers',
    objective:
        'Créer un fichier en écriture et y écrire des lignes avec WRITE.',
    instructions: 'Écris un programme ECRIREFICHIER qui crée le fichier sortie.txt, y écrit trois lignes avec WRITE, ferme le fichier puis confirme la création à l\'écran.',
    hints: [
      'OPEN OUTPUT crée le fichier (et l\'écrase s\'il existait).',
      'Chaque WRITE ajoute le contenu de l\'enregistrement au fichier.',
      'Le fichier doit être fermé avec CLOSE avant de finir.',
    ],
    solution:
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. ECRIREFICHIER.\n"
        "       ENVIRONMENT DIVISION.\n"
        "       INPUT-OUTPUT SECTION.\n"
        "       FILE-CONTROL.\n"
        "           SELECT FICHIER-SORTIE ASSIGN TO \"sortie.txt\"\n"
        "               ORGANIZATION IS LINE SEQUENTIAL.\n"
        "       DATA DIVISION.\n"
        "       FILE SECTION.\n"
        "       FD FICHIER-SORTIE.\n"
        "       01 ENREGISTREMENT PIC X(80).\n"
        "       PROCEDURE DIVISION.\n"
        "           OPEN OUTPUT FICHIER-SORTIE.\n"
        "           MOVE \"Premiere ligne du fichier.\" TO ENREGISTREMENT.\n"
        "           WRITE ENREGISTREMENT.\n"
        "           MOVE \"Deuxieme ligne du fichier.\" TO ENREGISTREMENT.\n"
        "           WRITE ENREGISTREMENT.\n"
        "           MOVE \"Troisieme ligne du fichier.\" TO ENREGISTREMENT.\n"
        "           WRITE ENREGISTREMENT.\n"
        "           CLOSE FICHIER-SORTIE.\n"
        "           DISPLAY \"Fichier sortie.txt cree avec 3 lignes.\".\n"
        "           STOP RUN.\n",
    explanation: 'OPEN OUTPUT prépare le fichier en écriture : il est créé ou écrasé. WRITE ENREGISTREMENT écrit l\'enregistrement courant en une ligne complète. On recharge la zone avant chaque écriture. CLOSE est indispensable pour vider les tampons et finaliser le fichier.',
  ),
  Exercise(
    id: 'ex43',
    level: 9,
    title: 'Copier un fichier dans un autre',
    difficulty: 5,
    category: 'Fichiers',
    objective:
        'Combiner lecture et écriture pour copier un fichier ligne par ligne.',
    instructions: 'Écris un programme COPIEFICHIER qui ouvre source.txt en lecture et copie.txt en écriture, lit chaque ligne de la source et l\'écrit dans la copie, puis ferme les deux fichiers et confirme la fin de la copie.',
    hints: [
      'Deux SELECT déclarent les deux fichiers, chacun avec son FD.',
      'La boucle de lecture utilise READ / AT END.',
      'Pour chaque ligne lue, MOVE la zone de lecture vers la zone d\'écriture puis WRITE.',
    ],
    solution:
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. COPIEFICHIER.\n"
        "       ENVIRONMENT DIVISION.\n"
        "       INPUT-OUTPUT SECTION.\n"
        "       FILE-CONTROL.\n"
        "           SELECT FICHIER-IN ASSIGN TO \"source.txt\"\n"
        "               ORGANIZATION IS LINE SEQUENTIAL.\n"
        "           SELECT FICHIER-OUT ASSIGN TO \"copie.txt\"\n"
        "               ORGANIZATION IS LINE SEQUENTIAL.\n"
        "       DATA DIVISION.\n"
        "       FILE SECTION.\n"
        "       FD FICHIER-IN.\n"
        "       01 ENREG-IN PIC X(80).\n"
        "       FD FICHIER-OUT.\n"
        "       01 ENREG-OUT PIC X(80).\n"
        "       WORKING-STORAGE SECTION.\n"
        "       77 FIN-TRAITEMENT PIC X VALUE \"N\".\n"
        "       PROCEDURE DIVISION.\n"
        "           OPEN INPUT FICHIER-IN.\n"
        "           OPEN OUTPUT FICHIER-OUT.\n"
        "           PERFORM UNTIL FIN-TRAITEMENT = \"O\"\n"
        "               READ FICHIER-IN\n"
        "                   AT END\n"
        "                       MOVE \"O\" TO FIN-TRAITEMENT\n"
        "                   NOT AT END\n"
        "                       MOVE ENREG-IN TO ENREG-OUT\n"
        "                       WRITE ENREG-OUT\n"
        "               END-READ\n"
        "           END-PERFORM.\n"
        "           CLOSE FICHIER-IN.\n"
        "           CLOSE FICHIER-OUT.\n"
        "           DISPLAY \"Copie terminee : source.txt vers copie.txt.\".\n"
        "           STOP RUN.\n",
    explanation: 'Le programme traite un fichier à la fois : chaque ligne lue dans ENREG-IN est recopiée dans ENREG-OUT puis écrite. Un même fichier ne peut pas être ouvert deux fois, d\'où un FD distinct par fichier. La copie respecte l\'ordre et le contenu des lignes, sans modification.',
  ),
  Exercise(
    id: 'ex44',
    level: 9,
    title: 'Compter les lignes d\'un fichier',
    difficulty: 4,
    category: 'Fichiers',
    objective: 'Parcourir un fichier entier pour compter ses enregistrements.',
    instructions: 'Écris un programme COMPTERLIGNES qui ouvre donnees.txt en lecture, compte le nombre de lignes lues dans un compteur incrémenté à chaque enregistrement, puis affiche « Le fichier contient <n> lignes. ».',
    hints: [
      'Le compteur WS-NB-LIGNES démarre à 0.',
      'ADD 1 TO WS-NB-LIGNES s\'exécute dans NOT AT END, pour chaque ligne lue.',
      'Le résultat s\'affiche après la fermeture du fichier.',
    ],
    solution:
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. COMPTERLIGNES.\n"
        "       ENVIRONMENT DIVISION.\n"
        "       INPUT-OUTPUT SECTION.\n"
        "       FILE-CONTROL.\n"
        "           SELECT FICHIER-ENTREE ASSIGN TO \"donnees.txt\"\n"
        "               ORGANIZATION IS LINE SEQUENTIAL.\n"
        "       DATA DIVISION.\n"
        "       FILE SECTION.\n"
        "       FD FICHIER-ENTREE.\n"
        "       01 ENREGISTREMENT PIC X(80).\n"
        "       WORKING-STORAGE SECTION.\n"
        "       77 WS-NB-LIGNES PIC 9(6) VALUE 0.\n"
        "       77 FIN-TRAITEMENT PIC X VALUE \"N\".\n"
        "       PROCEDURE DIVISION.\n"
        "           OPEN INPUT FICHIER-ENTREE.\n"
        "           PERFORM UNTIL FIN-TRAITEMENT = \"O\"\n"
        "               READ FICHIER-ENTREE\n"
        "                   AT END\n"
        "                       MOVE \"O\" TO FIN-TRAITEMENT\n"
        "                   NOT AT END\n"
        "                       ADD 1 TO WS-NB-LIGNES\n"
        "               END-READ\n"
        "           END-PERFORM.\n"
        "           CLOSE FICHIER-ENTREE.\n"
        "           DISPLAY \"Le fichier contient \" WS-NB-LIGNES \" lignes.\".\n"
        "           STOP RUN.\n",
    explanation: 'La boucle parcourt le fichier de la première à la dernière ligne. Le compteur n\'est incrémenté que lorsqu\'un enregistrement est réellement lu (branche NOT AT END), jamais à la fin du fichier. Après CLOSE, le compteur est affiché : c\'est un modèle typique de traitement séquentiel.',
  ),
  Exercise(
    id: 'ex45',
    level: 9,
    title: 'Filtrer les lignes non vides d\'un fichier',
    difficulty: 5,
    category: 'Fichiers',
    objective: 'Recopier dans un fichier de sortie uniquement les lignes qui satisfont une condition.',
    instructions: 'Écris un programme FILTRE qui lit entree.txt, ne conserve que les lignes ne commençant pas par un espace (donc non vides) et les écrit dans valides.txt. Affiche un message de fin.',
    hints: [
      'La référence de position ENREG-IN(1:1) donne le premier caractère de la ligne.',
      'La condition ENREG-IN(1:1) NOT = SPACE écarte les lignes vides.',
      'L\'écriture se fait dans une branche IF à l\'intérieur de NOT AT END.',
    ],
    solution:
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. FILTRE.\n"
        "       ENVIRONMENT DIVISION.\n"
        "       INPUT-OUTPUT SECTION.\n"
        "       FILE-CONTROL.\n"
        "           SELECT FICHIER-IN ASSIGN TO \"entree.txt\"\n"
        "               ORGANIZATION IS LINE SEQUENTIAL.\n"
        "           SELECT FICHIER-OUT ASSIGN TO \"valides.txt\"\n"
        "               ORGANIZATION IS LINE SEQUENTIAL.\n"
        "       DATA DIVISION.\n"
        "       FILE SECTION.\n"
        "       FD FICHIER-IN.\n"
        "       01 ENREG-IN PIC X(80).\n"
        "       FD FICHIER-OUT.\n"
        "       01 ENREG-OUT PIC X(80).\n"
        "       WORKING-STORAGE SECTION.\n"
        "       77 FIN-TRAITEMENT PIC X VALUE \"N\".\n"
        "       PROCEDURE DIVISION.\n"
        "           OPEN INPUT FICHIER-IN.\n"
        "           OPEN OUTPUT FICHIER-OUT.\n"
        "           PERFORM UNTIL FIN-TRAITEMENT = \"O\"\n"
        "               READ FICHIER-IN\n"
        "                   AT END\n"
        "                       MOVE \"O\" TO FIN-TRAITEMENT\n"
        "                   NOT AT END\n"
        "                       IF ENREG-IN(1:1) NOT = SPACE\n"
        "                           MOVE ENREG-IN TO ENREG-OUT\n"
        "                           WRITE ENREG-OUT\n"
        "                       END-IF\n"
        "               END-READ\n"
        "           END-PERFORM.\n"
        "           CLOSE FICHIER-IN.\n"
        "           CLOSE FICHIER-OUT.\n"
        "           DISPLAY \"Filtre termine : lignes non vides conservees.\".\n"
        "           STOP RUN.\n",
    explanation: 'Un filtre séquentiel lit chaque ligne, applique un test, et n\'écrit que les lignes acceptées. ENREG-IN(1:1) est une référence de position qui isole le premier caractère : une ligne vide est remplie d\'espaces et commence donc par un espace. Les lignes conservées sont recopiées telles quelles dans valides.txt.',
  ),

  // -------------------------------------------------------------------------
  // NIVEAU 10 : modularité (CALL, LINKAGE, GOBACK, COPY)
  // -------------------------------------------------------------------------
  Exercise(
    id: 'ex46',
    level: 10,
    title: 'Appeler un sous-programme de calcul',
    difficulty: 5,
    category: 'Modularité',
    objective: 'Découper un programme en deux : un appelant et un sous-programme appelé avec CALL et LINKAGE.',
    instructions: 'Écris deux programmes : APPELANT lit un nombre, appelle le sous-programme CARRE avec CALL ... USING, et affiche le carré reçu. CARRE possède une LINKAGE SECTION, reçoit le nombre et la variable de résultat, calcule le carré puis revient avec GOBACK.',
    hints: [
      'Le sous-programme déclare ses variables d\'échange dans LINKAGE SECTION.',
      'PROCEDURE DIVISION USING liste les variables reçues, dans le même ordre que le CALL.',
      'GOBACK rend la main au programme appelant.',
    ],
    solution:
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. APPELANT.\n"
        "       DATA DIVISION.\n"
        "       WORKING-STORAGE SECTION.\n"
        "       77 WS-NOMBRE PIC 9(3).\n"
        "       77 WS-CARRE PIC 9(6).\n"
        "       PROCEDURE DIVISION.\n"
        "           DISPLAY \"Nombre a elever au carre : \".\n"
        "           ACCEPT WS-NOMBRE.\n"
        "           CALL \"CARRE\" USING WS-NOMBRE WS-CARRE.\n"
        "           DISPLAY \"Le carre de \" WS-NOMBRE \" est \" WS-CARRE.\n"
        "           STOP RUN.\n"
        "       END PROGRAM APPELANT.\n"
        "      *> ------------------------------------------------------------\n"
        "      *> Sous-programme CARRE (ici à la suite, ou dans son propre fichier)\n"
        "      *> ------------------------------------------------------------\n"
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. CARRE.\n"
        "       DATA DIVISION.\n"
        "       LINKAGE SECTION.\n"
        "       77 LS-NOMBRE PIC 9(3).\n"
        "       77 LS-CARRE PIC 9(6).\n"
        "       PROCEDURE DIVISION USING LS-NOMBRE LS-CARRE.\n"
        "           COMPUTE LS-CARRE = LS-NOMBRE * LS-NOMBRE.\n"
        "           GOBACK.\n"
        "       END PROGRAM CARRE.\n",
    explanation: 'CALL "CARRE" USING WS-NOMBRE WS-CARRE suspend l\'appelant et lance le sous-programme. Les variables passées sont partagées par référence : le sous-programme les manipule directement via les noms de sa LINKAGE SECTION. PROCEDURE DIVISION USING liste ces paramètres dans le même ordre que l\'appel. GOBACK remet la main à l\'appelant, qui continue après son CALL. GnuCOBOL compile les deux programmes séparément puis les relie.',
  ),
  Exercise(
    id: 'ex47',
    level: 10,
    title: 'Réutiliser une structure avec COPY',
    difficulty: 4,
    category: 'Modularité',
    objective: 'Factoriser une description d\'enregistrement dans un fichier de copie inclus avec COPY.',
    instructions: 'Crée un fichier de copie ETUDIANT.cpy qui décrit un étudiant (nom X(25), prénom X(25), note PIC 9(3)V99). Écris ensuite le programme LIRECOPY qui lit le fichier etudiants.txt et, dans son FD, incorpore la copie avec COPY ETUDIANT avant d\'afficher chaque enregistrement.',
    hints: [
      'COPY insère le contenu du fichier de copie à l\'endroit où il apparaît.',
      'La copie se place sous le 01 du FD : ses champs deviennent des sous-champs.',
      'Le fichier de copie doit se trouver dans le chemin de recherche du compilateur.',
    ],
    solution:
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. LIRECOPY.\n"
        "       ENVIRONMENT DIVISION.\n"
        "       INPUT-OUTPUT SECTION.\n"
        "       FILE-CONTROL.\n"
        "           SELECT FICHIER-ETUDIANTS ASSIGN TO \"etudiants.txt\"\n"
        "               ORGANIZATION IS LINE SEQUENTIAL.\n"
        "       DATA DIVISION.\n"
        "       FILE SECTION.\n"
        "       FD FICHIER-ETUDIANTS.\n"
        "       01 ENREG-ETUDIANT.\n"
        "           COPY ETUDIANT.\n"
        "       WORKING-STORAGE SECTION.\n"
        "       77 FIN-TRAITEMENT PIC X VALUE \"N\".\n"
        "       PROCEDURE DIVISION.\n"
        "           OPEN INPUT FICHIER-ETUDIANTS.\n"
        "           PERFORM UNTIL FIN-TRAITEMENT = \"O\"\n"
        "               READ FICHIER-ETUDIANTS\n"
        "                   AT END\n"
        "                       MOVE \"O\" TO FIN-TRAITEMENT\n"
        "                   NOT AT END\n"
        "                       DISPLAY ENREG-ETUDIANT\n"
        "               END-READ\n"
        "           END-PERFORM.\n"
        "           CLOSE FICHIER-ETUDIANTS.\n"
        "           STOP RUN.\n"
        "      *> ------------------------------------------------------------\n"
        "      *> ===== Fichier ETUDIANT.cpy (à enregistrer à part) =====\n"
        "      *> ------------------------------------------------------------\n"
        "           05 ETU-NOM PIC X(25).\n"
        "           05 ETU-PRENOM PIC X(25).\n"
        "           05 ETU-NOTE PIC 9(3)V99.\n",
    explanation: 'COPY ETUDIANT remplace la ligne COPY par le contenu du fichier ETUDIANT.cpy à la compilation. La description de l\'étudiant est ainsi écrite une seule fois et réutilisée dans tous les programmes qui en ont besoin : toute modification de la structure se fait dans la copie seule. COPY réduit les fautes de frappe et uniformise les formats entre programmes.',
  ),
  Exercise(
    id: 'ex48',
    level: 10,
    title: 'CALL avec remise : paramètres et résultat',
    difficulty: 5,
    category: 'Modularité',
    objective: 'Concevoir un sous-programme métier réutilisable qui applique une remise de 15 %.',
    instructions: 'Écris deux programmes : COMPTABILITE lit un prix brut et appelle CALCULREMISE USING WS-PRIX WS-PRIX-NET. Le sous-programme, avec LINKAGE SECTION, calcule une remise de 15 % en interne et renvoie le prix net, puis revient avec GOBACK.',
    hints: [
      'Le sous-programme peut utiliser des variables locales en WORKING-STORAGE en plus des paramètres.',
      'COMPUTE WS-REMISE = LS-PRIX * 0.15, puis le net = prix − remise.',
      'L\'appelant récupère le résultat dans WS-PRIX-NET après le CALL.',
    ],
    solution:
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. COMPTABILITE.\n"
        "       DATA DIVISION.\n"
        "       WORKING-STORAGE SECTION.\n"
        "       77 WS-PRIX PIC 9(4)V99.\n"
        "       77 WS-PRIX-NET PIC 9(4)V99.\n"
        "       PROCEDURE DIVISION.\n"
        "           DISPLAY \"Prix brut : \".\n"
        "           ACCEPT WS-PRIX.\n"
        "           CALL \"CALCULREMISE\" USING WS-PRIX WS-PRIX-NET.\n"
        "           DISPLAY \"Prix net apres remise : \" WS-PRIX-NET.\n"
        "           STOP RUN.\n"
        "       END PROGRAM COMPTABILITE.\n"
        "      *> ------------------------------------------------------------\n"
        "      *> Sous-programme CALCULREMISE (ici à la suite, ou dans son propre fichier)\n"
        "      *> ------------------------------------------------------------\n"
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. CALCULREMISE.\n"
        "       DATA DIVISION.\n"
        "       WORKING-STORAGE SECTION.\n"
        "       77 WS-REMISE PIC 9(4)V99.\n"
        "       LINKAGE SECTION.\n"
        "       77 LS-PRIX PIC 9(4)V99.\n"
        "       77 LS-PRIX-NET PIC 9(4)V99.\n"
        "       PROCEDURE DIVISION USING LS-PRIX LS-PRIX-NET.\n"
        "           COMPUTE WS-REMISE = LS-PRIX * 0.15.\n"
        "           COMPUTE LS-PRIX-NET = LS-PRIX - WS-REMISE.\n"
        "           GOBACK.\n"
        "       END PROGRAM CALCULREMISE.\n",
    explanation: 'Le sous-programme distingue ses données internes (WORKING-STORAGE, local à chaque appel) des données échangées (LINKAGE, reliées aux variables de l\'appelant). Après le CALL, la variable WS-PRIX-NET de l\'appelant contient la valeur calculée par le sous-programme : c\'est le mécanisme de passage par référence du COBOL.',
  ),
  Exercise(
    id: 'ex49',
    level: 10,
    title: 'Rapport de classe depuis un fichier',
    difficulty: 5,
    category: 'Fichiers',
    objective: 'Lire un fichier structuré d\'étudiants, juger chaque note et calculer la moyenne de la classe.',
    instructions: 'Écris un programme RAPPORT qui lit etudiants.txt dont chaque ligne contient nom (25 car.), prénom (25 car.) et note sur 20 (PIC 9(3)V99). Pour chaque étudiant, affiche « <nom> <prénom> : admis » si la note est ≥ 10, sinon « : refuse ». Calcule et affiche enfin la moyenne de la classe.',
    hints: [
      'Le FD décrit l\'enregistrement structuré avec ses trois champs.',
      'ADD ETU-NOTE TO WS-SOMME et ADD 1 TO WS-NB s\'accumulent dans la boucle de lecture.',
      'La moyenne se calcule après la boucle : COMPUTE WS-MOYENNE = WS-SOMME / WS-NB.',
    ],
    solution:
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. RAPPORT.\n"
        "       ENVIRONMENT DIVISION.\n"
        "       INPUT-OUTPUT SECTION.\n"
        "       FILE-CONTROL.\n"
        "           SELECT FICHIER-ETUDIANTS ASSIGN TO \"etudiants.txt\"\n"
        "               ORGANIZATION IS LINE SEQUENTIAL.\n"
        "       DATA DIVISION.\n"
        "       FILE SECTION.\n"
        "       FD FICHIER-ETUDIANTS.\n"
        "       01 ENREG-ETUDIANT.\n"
        "           05 ETU-NOM PIC X(25).\n"
        "           05 ETU-PRENOM PIC X(25).\n"
        "           05 ETU-NOTE PIC 9(3)V99.\n"
        "       WORKING-STORAGE SECTION.\n"
        "       77 FIN-TRAITEMENT PIC X VALUE \"N\".\n"
        "       77 WS-SOMME PIC 9(4)V99 VALUE 0.\n"
        "       77 WS-NB PIC 9(4) VALUE 0.\n"
        "       77 WS-MOYENNE PIC 9(4)V99.\n"
        "       PROCEDURE DIVISION.\n"
        "           OPEN INPUT FICHIER-ETUDIANTS.\n"
        "           PERFORM UNTIL FIN-TRAITEMENT = \"O\"\n"
        "               READ FICHIER-ETUDIANTS\n"
        "                   AT END\n"
        "                       MOVE \"O\" TO FIN-TRAITEMENT\n"
        "                   NOT AT END\n"
        "                       ADD ETU-NOTE TO WS-SOMME\n"
        "                       ADD 1 TO WS-NB\n"
        "                       IF ETU-NOTE >= 10\n"
        "                           DISPLAY ETU-NOM \" \" ETU-PRENOM\n"
        "                               \" : admis\"\n"
        "                       ELSE\n"
        "                           DISPLAY ETU-NOM \" \" ETU-PRENOM\n"
        "                               \" : refuse\"\n"
        "                       END-IF\n"
        "               END-READ\n"
        "           END-PERFORM.\n"
        "           CLOSE FICHIER-ETUDIANTS.\n"
        "           COMPUTE WS-MOYENNE = WS-SOMME / WS-NB.\n"
        "           DISPLAY \"Moyenne de la classe : \" WS-MOYENNE.\n"
        "           STOP RUN.\n",
    explanation: 'L\'enregistrement est structuré : le FD découpe chaque ligne en trois champs. La boucle de lecture cumule la somme et le nombre d\'étudiants, et tranche pour chacun admis ou refusé selon sa note. Après la boucle, la moyenne de la classe est calculée. C\'est un traitement de type batch, très représentatif du COBOL d\'entreprise.',
  ),
  Exercise(
    id: 'ex50',
    level: 10,
    title: 'Annuaire téléphonique : fichier et validation',
    difficulty: 5,
    category: 'Modularité',
    objective: 'Réaliser un mini-projet complet : saisie de contacts, validation par sous-programme, écriture dans un fichier.',
    instructions: 'Écris deux programmes. ANNUAIRE demande nom et téléphone (10 chiffres), appelle VALIDER USING WS-TELEPHONE WS-VALIDE, et écrit le contact dans annuaire.txt si le numéro est valide. La saisie se répète tant que l\'utilisateur répond « O ». VALIDER vérifie que chaque caractère est bien un chiffre et renvoie "O" ou "N".',
    hints: [
      'Le fichier s\'ouvre une seule fois en OUTPUT, les WRITE s\'enchaînent dans la boucle.',
      'VALIDER compare chaque caractère : WS-CAR < "0" OR WS-CAR > "9" indique un caractère invalide.',
      'La boucle du programme principal s\'arrête quand WS-REPONSE vaut "N".',
    ],
    solution:
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. ANNUAIRE.\n"
        "       ENVIRONMENT DIVISION.\n"
        "       INPUT-OUTPUT SECTION.\n"
        "       FILE-CONTROL.\n"
        "           SELECT FICHIER-ANNUAIRE ASSIGN TO \"annuaire.txt\"\n"
        "               ORGANIZATION IS LINE SEQUENTIAL.\n"
        "       DATA DIVISION.\n"
        "       FILE SECTION.\n"
        "       FD FICHIER-ANNUAIRE.\n"
        "       01 ENREG-ANNUAIRE.\n"
        "           05 CONTACT-NOM PIC X(20).\n"
        "           05 CONTACT-TELEPHONE PIC X(10).\n"
        "       WORKING-STORAGE SECTION.\n"
        "       77 WS-NOM PIC X(20).\n"
        "       77 WS-TELEPHONE PIC X(10).\n"
        "       77 WS-VALIDE PIC X.\n"
        "       77 WS-REPONSE PIC X VALUE \"O\".\n"
        "       PROCEDURE DIVISION.\n"
        "           OPEN OUTPUT FICHIER-ANNUAIRE.\n"
        "           PERFORM UNTIL WS-REPONSE = \"N\"\n"
        "               DISPLAY \"Nom du contact : \"\n"
        "               ACCEPT WS-NOM\n"
        "               DISPLAY \"Telephone (10 chiffres) : \"\n"
        "               ACCEPT WS-TELEPHONE\n"
        "               MOVE \"N\" TO WS-VALIDE\n"
        "               CALL \"VALIDER\" USING WS-TELEPHONE WS-VALIDE\n"
        "               IF WS-VALIDE = \"O\"\n"
        "                   MOVE WS-NOM TO CONTACT-NOM\n"
        "                   MOVE WS-TELEPHONE TO CONTACT-TELEPHONE\n"
        "                   WRITE ENREG-ANNUAIRE\n"
        "                   DISPLAY \"Contact enregistre dans annuaire.txt.\"\n"
        "               ELSE\n"
        "                   DISPLAY \"Numero invalide : contact ignore.\"\n"
        "               END-IF\n"
        "               DISPLAY \"Ajouter un autre contact ? (O/N) \"\n"
        "               ACCEPT WS-REPONSE\n"
        "           END-PERFORM.\n"
        "           CLOSE FICHIER-ANNUAIRE.\n"
        "           DISPLAY \"Annuaire termine.\".\n"
        "           STOP RUN.\n"
        "       END PROGRAM ANNUAIRE.\n"
        "      *> ------------------------------------------------------------\n"
        "      *> Sous-programme VALIDER (ici à la suite, ou dans son propre fichier)\n"
        "      *> ------------------------------------------------------------\n"
        "       IDENTIFICATION DIVISION.\n"
        "       PROGRAM-ID. VALIDER.\n"
        "       DATA DIVISION.\n"
        "       WORKING-STORAGE SECTION.\n"
        "       77 WS-I PIC 9(2).\n"
        "       77 WS-CAR PIC X.\n"
        "       LINKAGE SECTION.\n"
        "       77 LS-TELEPHONE PIC X(10).\n"
        "       77 LS-VALIDE PIC X.\n"
        "       PROCEDURE DIVISION USING LS-TELEPHONE LS-VALIDE.\n"
        "           MOVE \"O\" TO LS-VALIDE.\n"
        "           PERFORM VARYING WS-I FROM 1 BY 1 UNTIL WS-I > 10\n"
        "               MOVE LS-TELEPHONE(WS-I:1) TO WS-CAR\n"
        "               IF WS-CAR < \"0\" OR WS-CAR > \"9\"\n"
        "                   MOVE \"N\" TO LS-VALIDE\n"
        "               END-IF\n"
        "           END-PERFORM\n"
        "           GOBACK.\n"
        "       END PROGRAM VALIDER.\n",
    explanation: 'Ce mini-projet réunit tous les acquis : fichier séquentiel, boucle interactive, sous-programme et validation. VALIDER parcourt les 10 caractères du téléphone ; le test WS-CAR < "0" OR WS-CAR > "9" détecte tout caractère non numérique (les chiffres sont contigus dans la table des caractères). Le sous-programme renvoie "O" si le numéro est valide, ce qui déclenche l\'écriture dans le fichier.',
  ),
];
