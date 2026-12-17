import '../../core/models/models.dart';

/// Mini-projets COBOL, du plus simple au plus structuré.
///
/// Chaque projet propose un point de départ (starterCode), une solution
/// complète et vérifiable avec GnuCOBOL, et une explication pédagogique.
const List<Project> kProjects = <Project>[
  Project(
    id: 'proj1',
    title: 'Hello COBOL amélioré',
    difficulty: 1,
    description:
        'Un programme d\u2019accueil amélioré : un bandeau de bienvenue, la '
        'saisie du prénom et de l\u2019âge, puis un message personnalisé '
        'affiché à l\u2019écran. C\u2019est le premier programme qui utilise '
        'de vraies variables.',
    skills: <String>[
      'DATA DIVISION',
      'WORKING-STORAGE SECTION',
      'DISPLAY',
      'ACCEPT',
      'PIC X',
      'PIC 99',
      'STOP RUN',
    ],
    steps: <String>[
      'Déclarez la DATA DIVISION et la WORKING-STORAGE SECTION.',
      'Créez les variables WS-PRENOM (PIC X(20)) et WS-AGE (PIC 99).',
      'Affichez un bandeau de bienvenue avec plusieurs DISPLAY.',
      'Demandez le prénom avec ACCEPT WS-PRENOM.',
      'Demandez l\u2019âge avec ACCEPT WS-AGE.',
      'Affichez un message personnalisé qui utilise les variables.',
      'Terminez le programme avec STOP RUN et END PROGRAM.',
    ],
    starterCode: "IDENTIFICATION DIVISION.\nPROGRAM-ID. BIENVENUE2.\n\nDATA DIVISION.\nWORKING-STORAGE SECTION.\n       01 WS-PRENOM PIC X(20).\n\nPROCEDURE DIVISION.\n       DEBUT.\n           DISPLAY \"Bonjour !\".\n           STOP RUN.",
    solution: "       IDENTIFICATION DIVISION.\n       PROGRAM-ID. BIENVENUE2.\n\n       DATA DIVISION.\n       WORKING-STORAGE SECTION.\n       01 WS-PRENOM PIC X(20).\n       01 WS-AGE    PIC 99.\n\n       PROCEDURE DIVISION.\n       DEBUT.\n           DISPLAY \"=====================================\".\n           DISPLAY \"  COBOL RETRO ACADEMY - ACCUEIL\".\n           DISPLAY \"=====================================\".\n           DISPLAY \"Bonjour ! Bienvenue dans le monde du COBOL.\".\n           DISPLAY \"Comment vous appelez-vous ?\".\n           ACCEPT WS-PRENOM.\n           DISPLAY \"Quel est votre âge ?\".\n           ACCEPT WS-AGE.\n           DISPLAY \"Bienvenue, \" WS-PRENOM \" !\".\n           DISPLAY \"Vous avez \" WS-AGE \" ans. C\u2019est parti !\".\n           STOP RUN.\n       END PROGRAM BIENVENUE2.",
    explanation:
        'La DATA DIVISION déclare les variables dans la WORKING-STORAGE '
        'SECTION. WS-PRENOM reçoit une chaîne de 20 caractères (PIC X(20)), '
        'WS-AGE un nombre sur deux chiffres (PIC 99). ACCEPT lit ce que '
        'l\u2019utilisateur tape au clavier et le range dans la variable. '
        'DISPLAY affiche plusieurs éléments à la suite (texte et variables) '
        'pour composer le message final. STOP RUN termine le programme.',
  ),
  Project(
    id: 'proj2',
    title: 'Calculatrice',
    difficulty: 2,
    description:
        'Une calculatrice en ligne de commande : l\u2019utilisateur saisit '
        'deux nombres, choisit une opération dans un menu, et le programme '
        'affiche le résultat. On utilise PERFORM UNTIL pour répéter les '
        'calculs et EVALUATE pour choisir l\u2019opération.',
    skills: <String>[
      'EVALUATE',
      'PERFORM UNTIL',
      'COMPUTE',
      'PIC 9(n)V99',
      'Champs édités (PIC Z)',
      'IF / ELSE',
      'ACCEPT',
    ],
    steps: <String>[
      'Déclarez WS-NB1 et WS-NB2 avec PIC 9(6)V99.',
      'Déclarez WS-RESULTAT (PIC 9(12)V99) et WS-EDITE (PIC Z(11)9.99).',
      'Ajoutez WS-CHOIX (PIC 9) pour le menu et WS-CONTINUER (PIC X) pour la boucle.',
      'Écrivez le paragraphe SAISIE-NOMBRES qui lit les deux nombres.',
      'Affichez le menu des quatre opérations.',
      'Utilisez EVALUATE pour lancer le bon calcul.',
      'Gérez la division par zéro avec un IF.',
      'Enveloppez le tout dans un PERFORM UNTIL WS-CONTINUER = "N".',
      'Terminez avec STOP RUN et END PROGRAM.',
    ],
    starterCode: "IDENTIFICATION DIVISION.\nPROGRAM-ID. CALCULATRICE.\n\nDATA DIVISION.\nWORKING-STORAGE SECTION.\n       01 WS-NB1   PIC 9(6)V99.\n       01 WS-NB2   PIC 9(6)V99.\n\nPROCEDURE DIVISION.\n       DEBUT.\n           STOP RUN.",
    solution: "       IDENTIFICATION DIVISION.\n       PROGRAM-ID. CALCULATRICE.\n\n       DATA DIVISION.\n       WORKING-STORAGE SECTION.\n       01 WS-NB1       PIC 9(6)V99.\n       01 WS-NB2       PIC 9(6)V99.\n       01 WS-RESULTAT  PIC 9(12)V99.\n       01 WS-EDITE     PIC Z(11)9.99.\n       01 WS-CHOIX     PIC 9.\n       01 WS-CONTINUER PIC X VALUE \"O\".\n\n       PROCEDURE DIVISION.\n       DEBUT.\n           DISPLAY \"========= CALCULATRICE COBOL =========\".\n           PERFORM UNTIL WS-CONTINUER = \"N\"\n               PERFORM SAISIE-NOMBRES\n               PERFORM AFFICHER-MENU\n               ACCEPT WS-CHOIX\n               PERFORM FAIRE-CALCUL\n               DISPLAY \"Encore un calcul ? (O/N)\"\n               ACCEPT WS-CONTINUER\n           END-PERFORM.\n           DISPLAY \"Au revoir !\".\n           STOP RUN.\n\n       SAISIE-NOMBRES.\n           DISPLAY \"Premier nombre : \".\n           ACCEPT WS-NB1.\n           DISPLAY \"Deuxième nombre : \".\n           ACCEPT WS-NB2.\n\n       AFFICHER-MENU.\n           DISPLAY \"1) Addition\".\n           DISPLAY \"2) Soustraction\".\n           DISPLAY \"3) Multiplication\".\n           DISPLAY \"4) Division\".\n           DISPLAY \"Votre choix : \".\n\n       FAIRE-CALCUL.\n           EVALUATE WS-CHOIX\n               WHEN 1\n                   COMPUTE WS-RESULTAT = WS-NB1 + WS-NB2\n                   PERFORM AFFICHER-RESULTAT\n               WHEN 2\n                   COMPUTE WS-RESULTAT = WS-NB1 - WS-NB2\n                   PERFORM AFFICHER-RESULTAT\n               WHEN 3\n                   COMPUTE WS-RESULTAT = WS-NB1 * WS-NB2\n                   PERFORM AFFICHER-RESULTAT\n               WHEN 4\n                   IF WS-NB2 = 0\n                       DISPLAY \"Division par zéro impossible !\"\n                   ELSE\n                       COMPUTE WS-RESULTAT = WS-NB1 / WS-NB2\n                       PERFORM AFFICHER-RESULTAT\n                   END-IF\n               WHEN OTHER\n                   DISPLAY \"Choix invalide.\"\n           END-EVALUATE.\n\n       AFFICHER-RESULTAT.\n           MOVE WS-RESULTAT TO WS-EDITE.\n           DISPLAY \"Résultat : \" WS-EDITE.\n       END PROGRAM CALCULATRICE.",
    explanation:
        'PIC 9(6)V99 décrit un nombre de six chiffres avant la virgule '
        'décalée (le V indique la position du point décimal) et deux '
        'décimales. COMPUTE effectue le calcul, EVALUATE joue le rôle d\u2019un '
        'interrupteur (switch) selon le choix saisi, et le IF protège la '
        'division par zéro. Un champ édité PIC Z(11)9.99 permet d\u2019afficher '
        'correctement le résultat avec la virgule, ce que les champs '
        'numériques bruts ne savent pas faire.',
  ),
  Project(
    id: 'proj3',
    title: 'Convertisseur',
    difficulty: 2,
    description:
        'Un convertisseur d\u2019unités : euros vers dollars, dollars vers '
        'euros, Celsius vers Fahrenheit et Fahrenheit vers Celsius. Le menu '
        'est géré par EVALUATE et le programme boucle jusqu\u2019à ce que '
        'l\u2019utilisateur choisisse de quitter.',
    skills: <String>[
      'EVALUATE',
      'COMPUTE',
      'PERFORM UNTIL',
      'PIC S9(n)V99',
      'Champs édités signés',
      'Constantes (VALUE)',
    ],
    steps: <String>[
      'Déclarez WS-VALEUR en PIC S9(6)V99 pour accepter les valeurs négatives.',
      'Déclarez WS-RESULTAT (PIC S9(8)V99) et WS-EDITE (PIC -Z(7)9.99).',
      'Déclarez le taux de change comme constante : PIC 9(3)V99 VALUE 1.17.',
      'Affichez le menu des quatre conversions plus l\u2019option Quitter.',
      'Utilisez EVALUATE pour choisir la conversion à effectuer.',
      'Appliquez les formules de conversion avec COMPUTE.',
      'Rangez le libellé de la conversion dans WS-LIBELLE avant d\u2019afficher.',
      'Répétez le menu avec PERFORM UNTIL WS-FIN = 1.',
    ],
    starterCode: "IDENTIFICATION DIVISION.\nPROGRAM-ID. CONVERTISSEUR.\n\nDATA DIVISION.\nWORKING-STORAGE SECTION.\n       01 WS-VALEUR   PIC S9(6)V99.\n       01 WS-RESULTAT PIC S9(8)V99.\n\nPROCEDURE DIVISION.\n       DEBUT.\n           STOP RUN.",
    solution: "       IDENTIFICATION DIVISION.\n       PROGRAM-ID. CONVERTISSEUR.\n\n       DATA DIVISION.\n       WORKING-STORAGE SECTION.\n       01 WS-VALEUR      PIC S9(6)V99.\n       01 WS-RESULTAT    PIC S9(8)V99.\n       01 WS-EDITE       PIC -Z(7)9.99.\n       01 WS-LIBELLE     PIC X(30).\n       01 WS-TAUX-DOLLAR PIC 9(3)V99 VALUE 1.17.\n       01 WS-CHOIX       PIC 9.\n       01 WS-FIN         PIC 9 VALUE 0.\n\n       PROCEDURE DIVISION.\n       DEBUT.\n           DISPLAY \"========== CONVERTISSEUR ==========\".\n           PERFORM UNTIL WS-FIN = 1\n               PERFORM AFFICHER-MENU\n               ACCEPT WS-CHOIX\n               EVALUATE WS-CHOIX\n                   WHEN 1\n                       PERFORM SAISIE\n                       COMPUTE WS-RESULTAT =\n                           WS-VALEUR * WS-TAUX-DOLLAR\n                       MOVE \"EUR -> USD\" TO WS-LIBELLE\n                       PERFORM AFFICHER\n                   WHEN 2\n                       PERFORM SAISIE\n                       COMPUTE WS-RESULTAT =\n                           WS-VALEUR / WS-TAUX-DOLLAR\n                       MOVE \"USD -> EUR\" TO WS-LIBELLE\n                       PERFORM AFFICHER\n                   WHEN 3\n                       PERFORM SAISIE\n                       COMPUTE WS-RESULTAT =\n                           WS-VALEUR * 9 / 5 + 32\n                       MOVE \"Celsius -> Fahrenheit\" TO WS-LIBELLE\n                       PERFORM AFFICHER\n                   WHEN 4\n                       PERFORM SAISIE\n                       COMPUTE WS-RESULTAT =\n                           (WS-VALEUR - 32) * 5 / 9\n                       MOVE \"Fahrenheit -> Celsius\" TO WS-LIBELLE\n                       PERFORM AFFICHER\n                   WHEN 0\n                       MOVE 1 TO WS-FIN\n                   WHEN OTHER\n                       DISPLAY \"Choix invalide.\"\n               END-EVALUATE\n           END-PERFORM.\n           DISPLAY \"Au revoir !\".\n           STOP RUN.\n\n       AFFICHER-MENU.\n           DISPLAY \"1) Euros -> Dollars\".\n           DISPLAY \"2) Dollars -> Euros\".\n           DISPLAY \"3) Celsius -> Fahrenheit\".\n           DISPLAY \"4) Fahrenheit -> Celsius\".\n           DISPLAY \"0) Quitter\".\n           DISPLAY \"Votre choix : \".\n\n       SAISIE.\n           DISPLAY \"Entrez la valeur à convertir : \".\n           ACCEPT WS-VALEUR.\n\n       AFFICHER.\n           MOVE WS-RESULTAT TO WS-EDITE.\n           DISPLAY WS-EDITE \" \" WS-LIBELLE.\n       END PROGRAM CONVERTISSEUR.",
    explanation:
        'Les champs sont déclarés avec le signe (S) pour que les températures '
        'négatives soient acceptées. Le taux de change est une constante '
        'déclarée avec VALUE : on la modifie au seul endroit de la '
        'déclaration. EVALUATE remplace ici une longue série de IF imbriqués '
        'et rend le code très lisible. Le champ édité -Z(7)9.99 affiche un '
        'moins si le résultat est négatif et ajoute la virgule décimale.',
  ),
  Project(
    id: 'proj4',
    title: 'Calculateur de TVA',
    difficulty: 3,
    description:
        'Un calculateur de TVA complet : l\u2019utilisateur choisit un taux '
        '(20 %, 10 %, 5,5 % ou 2,1 %), indique si le prix saisi est HT ou '
        'TTC, et le programme calcule la TVA, le prix HT et le prix TTC. '
        'On utilise COMPUTE ROUNDED pour des montants propres.',
    skills: <String>[
      'COMPUTE ROUNDED',
      'EVALUATE',
      'IF / ELSE',
      'Pourcentages',
      'PIC 9(n)V99',
      'Champs édités',
      'Boucle PERFORM UNTIL',
    ],
    steps: <String>[
      'Déclarez les montants HT, TTC et TVA avec PIC 9(9)V99.',
      'Écrivez le paragraphe CHOISIR-TAUX qui fixe WS-TAUX selon le choix.',
      'Demandez si le prix saisi est HT ou TTC (variable WS-MODE).',
      'Saisissez le prix dans WS-PRIX.',
      'En mode TTC : TVA = prix x taux / (100 + taux), puis HT = prix - TVA.',
      'En mode HT : TVA = prix x taux / 100, puis TTC = prix + TVA.',
      'Utilisez ROUNDED pour arrondir à deux décimales.',
      'Affichez le récapitulatif avec des champs édités.',
      'Bouclez tant que l\u2019utilisateur ne saisit pas N.',
    ],
    starterCode: "IDENTIFICATION DIVISION.\nPROGRAM-ID. CALCUL_TVA.\n\nDATA DIVISION.\nWORKING-STORAGE SECTION.\n       01 WS-PRIX PIC 9(7)V99.\n       01 WS-TAUX PIC 9(3)V99.\n\nPROCEDURE DIVISION.\n       DEBUT.\n           STOP RUN.",
    solution: "       IDENTIFICATION DIVISION.\n       PROGRAM-ID. CALCUL_TVA.\n\n       DATA DIVISION.\n       WORKING-STORAGE SECTION.\n       01 WS-PRIX      PIC 9(7)V99.\n       01 WS-TAUX      PIC 9(3)V99.\n       01 WS-HT        PIC 9(9)V99.\n       01 WS-TTC       PIC 9(9)V99.\n       01 WS-TVA       PIC 9(9)V99.\n       01 WS-EDITE-HT  PIC Z(8)9.99.\n       01 WS-EDITE-TTC PIC Z(8)9.99.\n       01 WS-EDITE-TVA PIC Z(8)9.99.\n       01 WS-EDITE-TAUX PIC ZZ9.99.\n       01 WS-MODE      PIC X.\n       01 WS-CHOIX     PIC 9.\n       01 WS-CONTINUER PIC X VALUE \"O\".\n\n       PROCEDURE DIVISION.\n       DEBUT.\n           DISPLAY \"========= CALCULATEUR DE TVA =========\".\n           PERFORM UNTIL WS-CONTINUER = \"N\"\n               PERFORM CHOISIR-TAUX\n               PERFORM SAISIR-PRIX\n               PERFORM CHOISIR-MODE\n               PERFORM CALCULER\n               PERFORM AFFICHER\n               DISPLAY \"Un autre calcul ? (O/N)\"\n               ACCEPT WS-CONTINUER\n           END-PERFORM.\n           DISPLAY \"Au revoir !\".\n           STOP RUN.\n\n       CHOISIR-TAUX.\n           DISPLAY \"Choisissez le taux de TVA :\".\n           DISPLAY \"1) 20.00 %\".\n           DISPLAY \"2) 10.00 %\".\n           DISPLAY \"3) 5.50 %\".\n           DISPLAY \"4) 2.10 %\".\n           ACCEPT WS-CHOIX.\n           EVALUATE WS-CHOIX\n               WHEN 1 MOVE 20.00 TO WS-TAUX\n               WHEN 2 MOVE 10.00 TO WS-TAUX\n               WHEN 3 MOVE 5.50 TO WS-TAUX\n               WHEN 4 MOVE 2.10 TO WS-TAUX\n               WHEN OTHER MOVE 20.00 TO WS-TAUX\n           END-EVALUATE.\n\n       SAISIR-PRIX.\n           DISPLAY \"Entrez le prix : \".\n           ACCEPT WS-PRIX.\n\n       CHOISIR-MODE.\n           DISPLAY \"Le prix est-il HT ou TTC ? (H/T)\".\n           ACCEPT WS-MODE.\n\n       CALCULER.\n           IF WS-MODE = \"T\" OR \"t\"\n               COMPUTE WS-TVA ROUNDED =\n                   WS-PRIX * WS-TAUX / (100 + WS-TAUX)\n               COMPUTE WS-HT ROUNDED = WS-PRIX - WS-TVA\n               MOVE WS-PRIX TO WS-TTC\n           ELSE\n               COMPUTE WS-TVA ROUNDED = WS-PRIX * WS-TAUX / 100\n               COMPUTE WS-TTC ROUNDED = WS-PRIX + WS-TVA\n               MOVE WS-PRIX TO WS-HT\n           END-IF.\n\n       AFFICHER.\n           MOVE WS-HT TO WS-EDITE-HT.\n           MOVE WS-TTC TO WS-EDITE-TTC.\n           MOVE WS-TVA TO WS-EDITE-TVA.\n           MOVE WS-TAUX TO WS-EDITE-TAUX.\n           DISPLAY \"----------------------------\".\n           DISPLAY \"Prix HT  : \" WS-EDITE-HT.\n           DISPLAY \"TVA      : \" WS-EDITE-TVA.\n           DISPLAY \"Prix TTC : \" WS-EDITE-TTC.\n           DISPLAY \"Taux     : \" WS-EDITE-TAUX \" %\".\n           DISPLAY \"----------------------------\".\n       END PROGRAM CALCUL_TVA.",
    explanation:
        'Deux formules sont utilisées selon le mode. Si le prix est TTC, la '
        'TVA se calcule avec taux/(100 + taux) puisqu\u2019elle est déjà incluse '
        'dans le prix. Si le prix est HT, la TVA se calcule directement sur '
        'le montant hors taxes. Le mot ROUNDED demande à COBOL d\u2019arrondir '
        'le résultat au centime au lieu de tronquer. EVALUATE sert ici à '
        'traduire le choix du taux en une valeur numérique utilisable.',
  ),
  Project(
    id: 'proj5',
    title: 'Facture',
    difficulty: 3,
    description:
        'Un mini-logiciel de facturation : saisie des articles (nom, '
        'quantité, prix unitaire), calcul du total de chaque ligne, du total '
        'HT, de la TVA et du total TTC, puis édition d\u2019une facture mise en '
        'forme. On découvre les tableaux avec OCCURS et les boucles PERFORM '
        'VARYING.',
    skills: <String>[
      'OCCURS',
      'PERFORM VARYING',
      'Tableaux',
      'COMPUTE',
      'Champs édités',
      'ADD',
      'IF / ELSE',
    ],
    steps: <String>[
      'Déclarez une table WS-TABLE-ARTICLES avec OCCURS 5.',
      'Ajoutez les éléments nom, quantité, prix unitaire et total de ligne.',
      'Demandez le nombre d\u2019articles à facturer (de 1 à 5).',
      'Remplissez la table avec PERFORM VARYING.',
      'Calculez le total de chaque ligne : quantité x prix.',
      'Cumulez le total HT avec ADD dans une boucle.',
      'Calculez la TVA à 20 % et le total TTC.',
      'Affichez la facture ligne par ligne avec des champs édités.',
    ],
    starterCode: "IDENTIFICATION DIVISION.\nPROGRAM-ID. FACTURE.\n\nDATA DIVISION.\nWORKING-STORAGE SECTION.\n       01 WS-NB-ARTICLES PIC 99.\n       01 WS-I           PIC 99.\n\nPROCEDURE DIVISION.\n       DEBUT.\n           STOP RUN.",
    solution: "       IDENTIFICATION DIVISION.\n       PROGRAM-ID. FACTURE.\n\n       DATA DIVISION.\n       WORKING-STORAGE SECTION.\n       01 WS-NB-ARTICLES PIC 99.\n       01 WS-I           PIC 99.\n       01 WS-TOTAL-HT    PIC 9(9)V99 VALUE 0.\n       01 WS-TVA         PIC 9(9)V99.\n       01 WS-TOTAL-TTC   PIC 9(9)V99.\n       01 WS-TAUX-TVA    PIC 9(3)V99 VALUE 20.00.\n       01 WS-EDITE       PIC Z(8)9.99.\n       01 WS-EDITE-PRIX  PIC Z(5)9.99.\n       01 WS-TABLE-ARTICLES.\n           05 WS-ARTICLE OCCURS 5.\n               10 WS-NOM-ARTICLE   PIC X(20).\n               10 WS-QTE-ARTICLE   PIC 99.\n               10 WS-PRIX-ARTICLE  PIC 9(6)V99.\n               10 WS-TOTAL-ARTICLE PIC 9(9)V99.\n\n       PROCEDURE DIVISION.\n       DEBUT.\n           DISPLAY \"=========== FACTURE COBOL ===========\".\n           PERFORM SAISIR-NOMBRE-ARTICLES.\n           PERFORM SAISIR-ARTICLES\n               VARYING WS-I FROM 1 BY 1\n               UNTIL WS-I > WS-NB-ARTICLES.\n           PERFORM CALCULER-TOTAUX.\n           PERFORM AFFICHER-FACTURE.\n           STOP RUN.\n\n       SAISIR-NOMBRE-ARTICLES.\n           DISPLAY \"Nombre d\u2019articles (1 à 5) : \".\n           ACCEPT WS-NB-ARTICLES.\n           IF WS-NB-ARTICLES = 0 OR WS-NB-ARTICLES > 5\n               MOVE 1 TO WS-NB-ARTICLES\n           END-IF.\n\n       SAISIR-ARTICLES.\n           DISPLAY \"Article \" WS-I \" :\".\n           DISPLAY \"  Nom : \".\n           ACCEPT WS-NOM-ARTICLE (WS-I).\n           DISPLAY \"  Quantité : \".\n           ACCEPT WS-QTE-ARTICLE (WS-I).\n           DISPLAY \"  Prix unitaire : \".\n           ACCEPT WS-PRIX-ARTICLE (WS-I).\n           COMPUTE WS-TOTAL-ARTICLE (WS-I) =\n               WS-QTE-ARTICLE (WS-I) * WS-PRIX-ARTICLE (WS-I).\n\n       CALCULER-TOTAUX.\n           MOVE 0 TO WS-TOTAL-HT.\n           PERFORM VARYING WS-I FROM 1 BY 1\n               UNTIL WS-I > WS-NB-ARTICLES\n               ADD WS-TOTAL-ARTICLE (WS-I) TO WS-TOTAL-HT\n           END-PERFORM.\n           COMPUTE WS-TVA ROUNDED = WS-TOTAL-HT * WS-TAUX-TVA / 100.\n           COMPUTE WS-TOTAL-TTC ROUNDED = WS-TOTAL-HT + WS-TVA.\n\n       AFFICHER-FACTURE.\n           DISPLAY \"------------------------------------\".\n           DISPLAY \"  Article            Qt   Prix  Total\".\n           DISPLAY \"------------------------------------\".\n           PERFORM VARYING WS-I FROM 1 BY 1\n               UNTIL WS-I > WS-NB-ARTICLES\n               MOVE WS-TOTAL-ARTICLE (WS-I) TO WS-EDITE\n               MOVE WS-PRIX-ARTICLE (WS-I) TO WS-EDITE-PRIX\n               DISPLAY WS-NOM-ARTICLE (WS-I)\n                       \" x \" WS-QTE-ARTICLE (WS-I)\n                       \" à \" WS-EDITE-PRIX\n                       \" = \" WS-EDITE\n           END-PERFORM.\n           MOVE WS-TOTAL-HT TO WS-EDITE.\n           DISPLAY \"------------------------------------\".\n           DISPLAY \"Total HT  : \" WS-EDITE.\n           MOVE WS-TVA TO WS-EDITE.\n           DISPLAY \"TVA 20 %  : \" WS-EDITE.\n           MOVE WS-TOTAL-TTC TO WS-EDITE.\n           DISPLAY \"Total TTC : \" WS-EDITE.\n           DISPLAY \"------------------------------------\".\n       END PROGRAM FACTURE.",
    explanation:
        'OCCURS transforme un groupe de variables en tableau : WS-ARTICLE '
        'OCCURS 5 crée cinq exemplaires des éléments qui le composent. On '
        'accède à chaque exemplaire grâce à l\u2019indice, par exemple '
        'WS-NOM-ARTICLE (WS-I). PERFORM VARYING fait évoluer WS-I de 1 jusqu\u2019au '
        'nombre d\u2019articles. Chaque ligne est cumulée avec ADD dans '
        'WS-TOTAL-HT, puis la TVA et le total TTC sont calculés. Les champs '
        'édités affichent les montants avec la virgule décimale.',
  ),
  Project(
    id: 'proj6',
    title: 'Gestionnaire de clients',
    difficulty: 3,
    description:
        'Un petit carnet d\u2019adresses en mémoire : ajout de clients, '
        'recherche par code et affichage de la liste complète, le tout dans '
        'un menu piloté par PERFORM UNTIL et EVALUATE. La liste des clients '
        'est un tableau OCCURS.',
    skills: <String>[
      'OCCURS',
      'PERFORM UNTIL',
      'EVALUATE',
      'Recherche dans un tableau',
      'PERFORM VARYING',
      'IF / ELSE',
    ],
    steps: <String>[
      'Déclarez une table de clients avec OCCURS 20 (code, nom, ville).',
      'Ajoutez le compteur WS-NB-CLIENTS avec VALUE 0.',
      'Écrivez le menu : ajouter, rechercher, afficher, quitter.',
      'Pilotez le menu avec PERFORM UNTIL et EVALUATE.',
      'Écrivez AJOUTER : vérifiez la place puis remplissez la prochaine entrée.',
      'Écrivez RECHERCHER : parcourez le tableau et comparez les codes.',
      'Écrivez AFFICHER-TOUS : parcourez tout le tableau et affichez chaque client.',
    ],
    starterCode: "IDENTIFICATION DIVISION.\nPROGRAM-ID. CLIENTS.\n\nDATA DIVISION.\nWORKING-STORAGE SECTION.\n       01 WS-NB-CLIENTS PIC 99 VALUE 0.\n       01 WS-I          PIC 99.\n\nPROCEDURE DIVISION.\n       DEBUT.\n           STOP RUN.",
    solution: "       IDENTIFICATION DIVISION.\n       PROGRAM-ID. CLIENTS.\n\n       DATA DIVISION.\n       WORKING-STORAGE SECTION.\n       01 WS-NB-CLIENTS PIC 99 VALUE 0.\n       01 WS-I          PIC 99.\n       01 WS-CHOIX      PIC 9.\n       01 WS-FIN        PIC 9 VALUE 0.\n       01 WS-CODE-RECHERCHE PIC 9(4).\n       01 WS-INDEX      PIC 99.\n       01 WS-TROUVE     PIC 9 VALUE 0.\n       01 WS-TABLE-CLIENTS.\n           05 WS-CLIENT OCCURS 20.\n               10 WS-CODE-CLIENT  PIC 9(4).\n               10 WS-NOM-CLIENT   PIC X(25).\n               10 WS-VILLE-CLIENT PIC X(20).\n\n       PROCEDURE DIVISION.\n       DEBUT.\n           DISPLAY \"========= GESTIONNAIRE DE CLIENTS =========\".\n           PERFORM UNTIL WS-FIN = 1\n               PERFORM AFFICHER-MENU\n               ACCEPT WS-CHOIX\n               EVALUATE WS-CHOIX\n                   WHEN 1 PERFORM AJOUTER\n                   WHEN 2 PERFORM RECHERCHER\n                   WHEN 3 PERFORM AFFICHER-TOUS\n                   WHEN 0 MOVE 1 TO WS-FIN\n                   WHEN OTHER DISPLAY \"Choix invalide.\"\n               END-EVALUATE\n           END-PERFORM.\n           DISPLAY \"Au revoir !\".\n           STOP RUN.\n\n       AFFICHER-MENU.\n           DISPLAY \"1) Ajouter un client\".\n           DISPLAY \"2) Rechercher un client\".\n           DISPLAY \"3) Afficher tous les clients\".\n           DISPLAY \"0) Quitter\".\n           DISPLAY \"Votre choix : \".\n\n       AJOUTER.\n           IF WS-NB-CLIENTS >= 20\n               DISPLAY \"Table de clients pleine !\"\n           ELSE\n               ADD 1 TO WS-NB-CLIENTS\n               DISPLAY \"Code (4 chiffres) : \"\n               ACCEPT WS-CODE-CLIENT (WS-NB-CLIENTS)\n               DISPLAY \"Nom : \"\n               ACCEPT WS-NOM-CLIENT (WS-NB-CLIENTS)\n               DISPLAY \"Ville : \"\n               ACCEPT WS-VILLE-CLIENT (WS-NB-CLIENTS)\n           END-IF.\n\n       RECHERCHER.\n           DISPLAY \"Code à rechercher : \".\n           ACCEPT WS-CODE-RECHERCHE.\n           MOVE 0 TO WS-TROUVE.\n           PERFORM VARYING WS-I FROM 1 BY 1\n               UNTIL WS-I > WS-NB-CLIENTS\n               IF WS-CODE-CLIENT (WS-I) = WS-CODE-RECHERCHE\n                   MOVE 1 TO WS-TROUVE\n                   DISPLAY \"Client trouvé :\"\n                   DISPLAY \"  Code : \" WS-CODE-CLIENT (WS-I)\n                   DISPLAY \"  Nom  : \" WS-NOM-CLIENT (WS-I)\n                   DISPLAY \"  Ville: \" WS-VILLE-CLIENT (WS-I)\n               END-IF\n           END-PERFORM.\n           IF WS-TROUVE = 0\n               DISPLAY \"Aucun client avec ce code.\"\n           END-IF.\n\n       AFFICHER-TOUS.\n           IF WS-NB-CLIENTS = 0\n               DISPLAY \"Aucun client enregistré.\"\n           ELSE\n               PERFORM VARYING WS-I FROM 1 BY 1\n                   UNTIL WS-I > WS-NB-CLIENTS\n                   DISPLAY WS-CODE-CLIENT (WS-I)\n                           \" \" WS-NOM-CLIENT (WS-I)\n                           \" - \" WS-VILLE-CLIENT (WS-I)\n               END-PERFORM\n           END-IF.\n       END PROGRAM CLIENTS.",
    explanation:
        'Le compteur WS-NB-CLIENTS contient le nombre d\u2019entrées déjà '
        'utilisées : il indique donc aussi l\u2019indice du prochain emplacement '
        'libre. La recherche est une boucle PERFORM VARYING qui compare chaque '
        'code au code demandé et mémorise le client trouvé. Le menu, lui, '
        'repose sur PERFORM UNTIL associé à EVALUATE : à chaque tour, la '
        'bonne action est déclenchée, et le choix 0 met fin à la boucle.',
  ),
  Project(
    id: 'proj7',
    title: 'Gestion de stock',
    difficulty: 4,
    description:
        'Un gestionnaire de stock d\u2019entrepôt : ajout de produits, entrées '
        'et sorties de quantités, affichage du stock et alerte quand une '
        'quantité tombe sous le seuil minimum. On manipule des tableaux, des '
        'recherches par référence et des mouvements ADD/SUBTRACT.',
    skills: <String>[
      'OCCURS',
      'ADD',
      'SUBTRACT',
      'Recherche dans un tableau',
      'PERFORM UNTIL',
      'EVALUATE',
      'Seuils (IF)',
    ],
    steps: <String>[
      'Déclarez la table des produits avec OCCURS 10 (référence, nom, quantité, seuil).',
      'Créez le menu : ajouter, entrée, sortie, afficher, alertes, quitter.',
      'Écrivez AJOUTER-PRODUIT et initialisez la quantité à zéro.',
      'Écrivez CHERCHER-PRODUIT : renvoie l\u2019indice ou 0 si le produit est inconnu.',
      'Écrivez ENTREE-STOCK avec ADD.',
      'Écrivez SORTIE-STOCK avec contrôle du stock puis SUBTRACT.',
      'Affichez tout le stock avec les quantités éditées.',
      'Ajoutez ALERTES-STOCK : comparez quantité et seuil avec IF.',
    ],
    starterCode: "IDENTIFICATION DIVISION.\nPROGRAM-ID. STOCK.\n\nDATA DIVISION.\nWORKING-STORAGE SECTION.\n       01 WS-NB-PRODUITS PIC 99 VALUE 0.\n       01 WS-I           PIC 99.\n\nPROCEDURE DIVISION.\n       DEBUT.\n           STOP RUN.",
    solution: "       IDENTIFICATION DIVISION.\n       PROGRAM-ID. STOCK.\n\n       DATA DIVISION.\n       WORKING-STORAGE SECTION.\n       01 WS-NB-PRODUITS PIC 99 VALUE 0.\n       01 WS-I           PIC 99.\n       01 WS-CHOIX       PIC 9.\n       01 WS-FIN         PIC 9 VALUE 0.\n       01 WS-REF-RECHERCHE PIC X(6).\n       01 WS-INDEX       PIC 99.\n       01 WS-MOUVEMENT   PIC 9(6).\n       01 WS-EDITE-QTE   PIC Z(5)9.\n       01 WS-TABLE-PRODUITS.\n           05 WS-PRODUIT OCCURS 10.\n               10 WS-REF-PRODUIT   PIC X(6).\n               10 WS-NOM-PRODUIT   PIC X(20).\n               10 WS-QTE-PRODUIT   PIC 9(6).\n               10 WS-SEUIL-PRODUIT PIC 9(6).\n\n       PROCEDURE DIVISION.\n       DEBUT.\n           DISPLAY \"========== GESTION DE STOCK ==========\".\n           PERFORM UNTIL WS-FIN = 1\n               PERFORM AFFICHER-MENU\n               ACCEPT WS-CHOIX\n               EVALUATE WS-CHOIX\n                   WHEN 1 PERFORM AJOUTER-PRODUIT\n                   WHEN 2 PERFORM ENTREE-STOCK\n                   WHEN 3 PERFORM SORTIE-STOCK\n                   WHEN 4 PERFORM AFFICHER-STOCK\n                   WHEN 5 PERFORM ALERTES-STOCK\n                   WHEN 0 MOVE 1 TO WS-FIN\n                   WHEN OTHER DISPLAY \"Choix invalide.\"\n               END-EVALUATE\n           END-PERFORM.\n           DISPLAY \"Au revoir !\".\n           STOP RUN.\n\n       AFFICHER-MENU.\n           DISPLAY \"1) Ajouter un produit\".\n           DISPLAY \"2) Entrée de stock\".\n           DISPLAY \"3) Sortie de stock\".\n           DISPLAY \"4) Afficher le stock\".\n           DISPLAY \"5) Produits sous le seuil\".\n           DISPLAY \"0) Quitter\".\n           DISPLAY \"Votre choix : \".\n\n       AJOUTER-PRODUIT.\n           IF WS-NB-PRODUITS >= 10\n               DISPLAY \"Stock plein !\"\n           ELSE\n               ADD 1 TO WS-NB-PRODUITS\n               DISPLAY \"Référence : \"\n               ACCEPT WS-REF-PRODUIT (WS-NB-PRODUITS)\n               DISPLAY \"Nom : \"\n               ACCEPT WS-NOM-PRODUIT (WS-NB-PRODUITS)\n               MOVE 0 TO WS-QTE-PRODUIT (WS-NB-PRODUITS)\n               DISPLAY \"Seuil d\u2019alerte : \"\n               ACCEPT WS-SEUIL-PRODUIT (WS-NB-PRODUITS)\n           END-IF.\n\n       CHERCHER-PRODUIT.\n           MOVE 0 TO WS-INDEX.\n           PERFORM VARYING WS-I FROM 1 BY 1\n               UNTIL WS-I > WS-NB-PRODUITS\n               IF WS-REF-PRODUIT (WS-I) = WS-REF-RECHERCHE\n                   MOVE WS-I TO WS-INDEX\n               END-IF\n           END-PERFORM.\n\n       ENTREE-STOCK.\n           PERFORM SAISIR-REFERENCE.\n           PERFORM CHERCHER-PRODUIT.\n           IF WS-INDEX = 0\n               DISPLAY \"Produit inconnu.\"\n           ELSE\n               DISPLAY \"Quantité à ajouter : \"\n               ACCEPT WS-MOUVEMENT\n               ADD WS-MOUVEMENT TO WS-QTE-PRODUIT (WS-INDEX)\n               DISPLAY \"Stock mis à jour.\"\n           END-IF.\n\n       SAISIR-REFERENCE.\n           DISPLAY \"Référence du produit : \".\n           ACCEPT WS-REF-RECHERCHE.\n\n       SORTIE-STOCK.\n           PERFORM SAISIR-REFERENCE.\n           PERFORM CHERCHER-PRODUIT.\n           IF WS-INDEX = 0\n               DISPLAY \"Produit inconnu.\"\n           ELSE\n               IF WS-QTE-PRODUIT (WS-INDEX) = 0\n                   DISPLAY \"Stock déjà à zéro !\"\n               ELSE\n                   DISPLAY \"Quantité à retirer : \"\n                   ACCEPT WS-MOUVEMENT\n                   IF WS-MOUVEMENT > WS-QTE-PRODUIT (WS-INDEX)\n                       DISPLAY \"Quantité supérieure au stock !\"\n                   ELSE\n                       SUBTRACT WS-MOUVEMENT\n                           FROM WS-QTE-PRODUIT (WS-INDEX)\n                       DISPLAY \"Stock mis à jour.\"\n                   END-IF\n               END-IF\n           END-IF.\n\n       AFFICHER-STOCK.\n           IF WS-NB-PRODUITS = 0\n               DISPLAY \"Aucun produit.\"\n           ELSE\n               PERFORM VARYING WS-I FROM 1 BY 1\n                   UNTIL WS-I > WS-NB-PRODUITS\n                   MOVE WS-QTE-PRODUIT (WS-I) TO WS-EDITE-QTE\n                   DISPLAY WS-REF-PRODUIT (WS-I)\n                           \" \" WS-NOM-PRODUIT (WS-I)\n                           \" : \" WS-EDITE-QTE\n               END-PERFORM\n           END-IF.\n\n       ALERTES-STOCK.\n           PERFORM VARYING WS-I FROM 1 BY 1\n               UNTIL WS-I > WS-NB-PRODUITS\n               IF WS-QTE-PRODUIT (WS-I) <=\n                  WS-SEUIL-PRODUIT (WS-I)\n                   MOVE WS-QTE-PRODUIT (WS-I) TO WS-EDITE-QTE\n                   DISPLAY \"ALERTE : \" WS-NOM-PRODUIT (WS-I)\n                           \" (\" WS-REF-PRODUIT (WS-I)\n                           \") = \" WS-EDITE-QTE\n               END-IF\n           END-PERFORM.\n       END PROGRAM STOCK.",
    explanation:
        'Chaque produit occupe une entrée du tableau, repérée par sa '
        'référence. La recherche est centralisée dans CHERCHER-PRODUIT : '
        'elle remplit WS-INDEX avec la position trouvée, ou 0 si la '
        'référence n\u2019existe pas. Les entrées utilisent ADD, les sorties '
        'SUBTRACT, mais jamais au-delà du stock disponible. Enfin, le '
        'paragraphe ALERTES-STOCK parcourt le tableau et signale les produits '
        'dont la quantité est inférieure ou égale au seuil.',
  ),
  Project(
    id: 'proj8',
    title: 'Lecture et écriture de fichiers',
    difficulty: 4,
    description:
        'On passe aux vrais fichiers : lire un fichier de ventes, traiter '
        'chaque enregistrement, écrire un fichier de résultats et contrôler '
        'chaque opération avec FILE STATUS. C\u2019est le cœur de COBOL, un '
        'langage fait pour les fichiers.',
    skills: <String>[
      'SELECT',
      'FD',
      'ENVIRONMENT DIVISION',
      'OPEN',
      'READ',
      'WRITE',
      'CLOSE',
      'FILE STATUS',
      'AT END',
      'Fichiers séquentiels',
      'STRING',
    ],
    steps: <String>[
      'Créez le fichier ventes.txt : une ligne par vente (code, montant, mois).',
      'Déclarez les deux fichiers dans FILE-CONTROL avec SELECT et FILE STATUS.',
      'Décrivez les enregistrements dans la FILE SECTION avec FD.',
      'Ouvrez le fichier d\u2019entrée en INPUT et vérifiez le FILE STATUS.',
      'Ouvrez le fichier de sortie en OUTPUT et vérifiez le FILE STATUS.',
      'Lisez les enregistrements avec READ ... AT END.',
      'Traitez chaque enregistrement : cumul du total et écriture d\u2019une ligne.',
      'Fermez les fichiers et affichez le total général.',
    ],
    starterCode: "IDENTIFICATION DIVISION.\nPROGRAM-ID. FICHIERS.\n\nENVIRONMENT DIVISION.\nINPUT-OUTPUT SECTION.\nFILE-CONTROL.\n    *> A COMPLETER : ajoutez FILE STATUS\n    SELECT FIC-VENTES ASSIGN TO \"ventes.txt\"\n        ORGANIZATION IS LINE SEQUENTIAL.\n\nDATA DIVISION.\nFILE SECTION.\nFD FIC-VENTES.\n       01 ENR-VENTE PIC X(15).\n\nPROCEDURE DIVISION.\n       DEBUT.\n           STOP RUN.",
    solution: "       IDENTIFICATION DIVISION.\n       PROGRAM-ID. FICHIERS.\n\n       ENVIRONMENT DIVISION.\n       INPUT-OUTPUT SECTION.\n       FILE-CONTROL.\n           SELECT FIC-VENTES ASSIGN TO \"ventes.txt\"\n               ORGANIZATION IS LINE SEQUENTIAL\n               FILE STATUS IS WS-STATUT-ENTREE.\n           SELECT FIC-TOTAUX ASSIGN TO \"totaux.txt\"\n               ORGANIZATION IS LINE SEQUENTIAL\n               FILE STATUS IS WS-STATUT-SORTIE.\n\n       DATA DIVISION.\n       FILE SECTION.\n       FD FIC-VENTES.\n       01 ENR-VENTE.\n           05 ENR-CODE-MAGASIN PIC X(5).\n           05 ENR-MONTANT      PIC 9(6)V99.\n           05 ENR-MOIS         PIC 99.\n       FD FIC-TOTAUX.\n       01 ENR-LIGNE PIC X(80).\n\n       WORKING-STORAGE SECTION.\n       01 WS-STATUT-ENTREE PIC XX.\n       01 WS-STATUT-SORTIE PIC XX.\n       01 WS-TOTAL-GENERAL PIC 9(9)V99 VALUE 0.\n       01 WS-EDITE-TOTAL   PIC Z(8)9.99.\n       01 WS-EDITE-MONTANT PIC Z(5)9.99.\n       01 WS-NB-ENREGISTREMENTS PIC 9(5) VALUE 0.\n\n       PROCEDURE DIVISION.\n       DEBUT.\n           OPEN INPUT FIC-VENTES.\n           IF WS-STATUT-ENTREE NOT = \"00\"\n               DISPLAY \"Erreur d\u2019ouverture de ventes.txt (statut \"\n                       WS-STATUT-ENTREE \")\"\n               STOP RUN\n           END-IF.\n           OPEN OUTPUT FIC-TOTAUX.\n           IF WS-STATUT-SORTIE NOT = \"00\"\n               DISPLAY \"Erreur d\u2019ouverture de totaux.txt (statut \"\n                       WS-STATUT-SORTIE \")\"\n               STOP RUN\n           END-IF.\n           PERFORM LIRE-ET-TRAITER UNTIL WS-STATUT-ENTREE NOT = \"00\".\n           CLOSE FIC-VENTES FIC-TOTAUX.\n           MOVE WS-TOTAL-GENERAL TO WS-EDITE-TOTAL.\n           DISPLAY \"Total général : \" WS-EDITE-TOTAL.\n           DISPLAY WS-NB-ENREGISTREMENTS \" enregistrements lus.\"\n           STOP RUN.\n\n       LIRE-ET-TRAITER.\n           READ FIC-VENTES\n               AT END\n                   CONTINUE\n               NOT AT END\n                   PERFORM TRAITER-ENREGISTREMENT\n           END-READ.\n\n       TRAITER-ENREGISTREMENT.\n           ADD ENR-MONTANT TO WS-TOTAL-GENERAL.\n           ADD 1 TO WS-NB-ENREGISTREMENTS.\n           MOVE ENR-MONTANT TO WS-EDITE-MONTANT.\n           MOVE SPACES TO ENR-LIGNE.\n           STRING ENR-CODE-MAGASIN \" \" WS-EDITE-MONTANT\n                  \" mois \" ENR-MOIS\n               DELIMITED BY SIZE\n               INTO ENR-LIGNE\n           END-STRING.\n           WRITE ENR-LIGNE.\n       END PROGRAM FICHIERS.",
    explanation:
        'Chaque fichier est décrit en deux endroits : la ENVIRONMENT DIVISION '
        'pour sa liaison au système (SELECT ... ASSIGN TO) et la FILE SECTION '
        'pour le format de ses enregistrements (FD et 01). OPEN INPUT lit, '
        'OPEN OUTPUT crée et écrit. READ renvoie la fin du fichier via AT END, '
        'et FILE STATUS reçoit un code à chaque opération : « 00 » signifie '
        'succès, « 10 » la fin du fichier. Le fichier ventes.txt contient une '
        'ligne par vente : 5 caractères de code magasin, 8 chiffres de montant '
        '(deux décimales implicites, ex. 00032500 = 325,00) et 2 chiffres de '
        'mois. Exemple de ligne : ST0010003250005. Le programme cumule le '
        'total et écrit une ligne par vente dans totaux.txt.',
  ),
  Project(
    id: 'proj9',
    title: 'Mini système bancaire',
    difficulty: 4,
    description:
        'Un mini système bancaire en mémoire : créer des comptes, déposer et '
        'retirer de l\u2019argent, consulter le solde. On manipule un tableau de '
        'comptes OCCURS, on recherche un compte par son numéro et on '
        'contrôle que les opérations sont valides.',
    skills: <String>[
      'OCCURS',
      'Recherche dans un tableau',
      'ADD',
      'SUBTRACT',
      'IF / ELSE',
      'PERFORM UNTIL',
      'EVALUATE',
    ],
    steps: <String>[
      'Déclarez la table des comptes avec OCCURS 10 (numéro, titulaire, solde).',
      'Créez le menu : créer, déposer, retirer, consulter, quitter.',
      'Écrivez CREER-COMPTE et refusez un numéro déjà existant.',
      'Écrivez CHERCHER-COMPTE : renvoie l\u2019indice du compte ou 0.',
      'Écrivez DEPOSER avec ADD.',
      'Écrivez RETIRER en refusant si le montant dépasse le solde.',
      'Affichez le solde avec un champ édité.',
    ],
    starterCode: "IDENTIFICATION DIVISION.\nPROGRAM-ID. BANQUE.\n\nDATA DIVISION.\nWORKING-STORAGE SECTION.\n       01 WS-NB-COMPTES PIC 99 VALUE 0.\n       01 WS-I          PIC 99.\n\nPROCEDURE DIVISION.\n       DEBUT.\n           STOP RUN.",
    solution: "       IDENTIFICATION DIVISION.\n       PROGRAM-ID. BANQUE.\n\n       DATA DIVISION.\n       WORKING-STORAGE SECTION.\n       01 WS-NB-COMPTES PIC 99 VALUE 0.\n       01 WS-I          PIC 99.\n       01 WS-CHOIX      PIC 9.\n       01 WS-FIN        PIC 9 VALUE 0.\n       01 WS-NUM-RECHERCHE PIC 9(4).\n       01 WS-INDEX      PIC 99.\n       01 WS-MONTANT    PIC 9(7)V99.\n       01 WS-EDITE-SOLDE PIC Z(6)9.99.\n       01 WS-TABLE-COMPTES.\n           05 WS-COMPTE OCCURS 10.\n               10 WS-NUM-COMPTE    PIC 9(4).\n               10 WS-NOM-TITULAIRE PIC X(25).\n               10 WS-SOLDE-COMPTE  PIC 9(9)V99 VALUE 0.\n\n       PROCEDURE DIVISION.\n       DEBUT.\n           DISPLAY \"========== MINI SYSTEME BANCAIRE ==========\".\n           PERFORM UNTIL WS-FIN = 1\n               PERFORM AFFICHER-MENU\n               ACCEPT WS-CHOIX\n               EVALUATE WS-CHOIX\n                   WHEN 1 PERFORM CREER-COMPTE\n                   WHEN 2 PERFORM DEPOSER\n                   WHEN 3 PERFORM RETIRER\n                   WHEN 4 PERFORM CONSULTER\n                   WHEN 0 MOVE 1 TO WS-FIN\n                   WHEN OTHER DISPLAY \"Choix invalide.\"\n               END-EVALUATE\n           END-PERFORM.\n           DISPLAY \"Au revoir !\".\n           STOP RUN.\n\n       AFFICHER-MENU.\n           DISPLAY \"1) Créer un compte\".\n           DISPLAY \"2) Déposer\".\n           DISPLAY \"3) Retirer\".\n           DISPLAY \"4) Consulter le solde\".\n           DISPLAY \"0) Quitter\".\n           DISPLAY \"Votre choix : \".\n\n       CREER-COMPTE.\n           IF WS-NB-COMPTES >= 10\n               DISPLAY \"Nombre maximal de comptes atteint.\"\n           ELSE\n               DISPLAY \"Numéro de compte (4 chiffres) : \"\n               ACCEPT WS-NUM-RECHERCHE\n               PERFORM CHERCHER-COMPTE\n               IF WS-INDEX > 0\n                   DISPLAY \"Ce numéro existe déjà.\"\n               ELSE\n                   ADD 1 TO WS-NB-COMPTES\n                   MOVE WS-NUM-RECHERCHE\n                       TO WS-NUM-COMPTE (WS-NB-COMPTES)\n                   DISPLAY \"Nom du titulaire : \"\n                   ACCEPT WS-NOM-TITULAIRE (WS-NB-COMPTES)\n                   MOVE 0 TO WS-SOLDE-COMPTE (WS-NB-COMPTES)\n                   DISPLAY \"Compte créé, solde initial 0.\"\n               END-IF\n           END-IF.\n\n       CHERCHER-COMPTE.\n           MOVE 0 TO WS-INDEX.\n           PERFORM VARYING WS-I FROM 1 BY 1\n               UNTIL WS-I > WS-NB-COMPTES\n               IF WS-NUM-COMPTE (WS-I) = WS-NUM-RECHERCHE\n                   MOVE WS-I TO WS-INDEX\n               END-IF\n           END-PERFORM.\n\n       DEPOSER.\n           PERFORM DEMANDER-NUMERO.\n           IF WS-INDEX = 0\n               DISPLAY \"Compte introuvable.\"\n           ELSE\n               DISPLAY \"Montant à déposer : \"\n               ACCEPT WS-MONTANT\n               ADD WS-MONTANT TO WS-SOLDE-COMPTE (WS-INDEX)\n               PERFORM AFFICHER-SOLDE\n           END-IF.\n\n       RETIRER.\n           PERFORM DEMANDER-NUMERO.\n           IF WS-INDEX = 0\n               DISPLAY \"Compte introuvable.\"\n           ELSE\n               DISPLAY \"Montant à retirer : \"\n               ACCEPT WS-MONTANT\n               IF WS-MONTANT > WS-SOLDE-COMPTE (WS-INDEX)\n                   DISPLAY \"Solde insuffisant !\"\n               ELSE\n                   SUBTRACT WS-MONTANT\n                       FROM WS-SOLDE-COMPTE (WS-INDEX)\n                   PERFORM AFFICHER-SOLDE\n               END-IF\n           END-IF.\n\n       CONSULTER.\n           PERFORM DEMANDER-NUMERO.\n           IF WS-INDEX = 0\n               DISPLAY \"Compte introuvable.\"\n           ELSE\n               PERFORM AFFICHER-SOLDE\n           END-IF.\n\n       DEMANDER-NUMERO.\n           DISPLAY \"Numéro du compte : \".\n           ACCEPT WS-NUM-RECHERCHE.\n           PERFORM CHERCHER-COMPTE.\n\n       AFFICHER-SOLDE.\n           MOVE WS-SOLDE-COMPTE (WS-INDEX) TO WS-EDITE-SOLDE.\n           DISPLAY \"Compte \" WS-NUM-COMPTE (WS-INDEX)\n                   \" - \" WS-NOM-TITULAIRE (WS-INDEX)\n                   \" : \" WS-EDITE-SOLDE.\n       END PROGRAM BANQUE.",
    explanation:
        'Le tableau WS-TABLE-COMPTES stocke les comptes en mémoire. À la '
        'création, le programme réutilise la même recherche que le reste du '
        'programme pour refuser les numéros en double. Déposer revient à un '
        'ADD sur le solde du compte trouvé ; retirer exige d\u2019abord de '
        'vérifier que le montant ne dépasse pas le solde, sinon l\u2019opération '
        'est refusée. Le champ édité Z(6)9.99 présente les soldes avec la '
        'virgule décimale.',
  ),
  Project(
    id: 'proj10',
    title: 'Mini système de paie',
    difficulty: 5,
    description:
        'Un système de paie : pour chaque employé, calcul du salaire brut '
        '(heures x taux), des cotisations, de l\u2019impôt et du salaire net, '
        'puis cumul annuel et édition d\u2019un bulletin mis en forme. On '
        'réutilise tableaux, boucles et champs édités dans un scénario de '
        'gestion réaliste.',
    skills: <String>[
      'OCCURS',
      'PERFORM VARYING',
      'COMPUTE ROUNDED',
      'ADD (cumul)',
      'Champs édités',
      'Pourcentages',
    ],
    steps: <String>[
      'Déclarez la table des employés avec OCCURS 5 (nom, heures, taux horaire).',
      'Saisissez le nombre d\u2019employés puis remplissez la table.',
      'Pour chaque employé, calculez le brut : heures x taux.',
      'Calculez les cotisations (22 %) et l\u2019impôt (10 %) avec ROUNDED.',
      'Déduisez les deux montants pour obtenir le net.',
      'Cumulez les totaux annuels avec ADD.',
      'Affichez un bulletin propre pour chaque employé, puis les cumuls.',
    ],
    starterCode: "IDENTIFICATION DIVISION.\nPROGRAM-ID. PAIE.\n\nDATA DIVISION.\nWORKING-STORAGE SECTION.\n       01 WS-NB-EMPLOYES PIC 99.\n       01 WS-I           PIC 99.\n\nPROCEDURE DIVISION.\n       DEBUT.\n           STOP RUN.",
    solution: "       IDENTIFICATION DIVISION.\n       PROGRAM-ID. PAIE.\n\n       DATA DIVISION.\n       WORKING-STORAGE SECTION.\n       01 WS-NB-EMPLOYES PIC 99.\n       01 WS-I           PIC 99.\n       01 WS-BRUT        PIC 9(7)V99.\n       01 WS-COTISATIONS PIC 9(7)V99.\n       01 WS-IMPOT       PIC 9(7)V99.\n       01 WS-NET         PIC 9(7)V99.\n       01 WS-EDITE       PIC Z(6)9.99.\n       01 WS-TOTAL-BRUT-ANNEE PIC 9(9)V99 VALUE 0.\n       01 WS-TOTAL-NET-ANNEE  PIC 9(9)V99 VALUE 0.\n       01 WS-EDITE-ANNUEL     PIC Z(8)9.99.\n       01 WS-TAUX-COTISATIONS PIC 9V99 VALUE 0.22.\n       01 WS-TAUX-IMPOT       PIC 9V99 VALUE 0.10.\n       01 WS-TABLE-EMPLOYES.\n           05 WS-EMPLOYE OCCURS 5.\n               10 WS-NOM-EMPLOYE   PIC X(25).\n               10 WS-HEURES-EMPLOYE PIC 9(3)V99.\n               10 WS-TAUX-EMPLOYE  PIC 9(3)V99.\n\n       PROCEDURE DIVISION.\n       DEBUT.\n           DISPLAY \"=========== SYSTEME DE PAIE ===========\".\n           PERFORM SAISIE-EMPLOYES.\n           PERFORM CALCULER-PAIE.\n           PERFORM AFFICHER-RAPPORT.\n           STOP RUN.\n\n       SAISIE-EMPLOYES.\n           DISPLAY \"Nombre d\u2019employés (1 à 5) : \".\n           ACCEPT WS-NB-EMPLOYES.\n           IF WS-NB-EMPLOYES = 0 OR WS-NB-EMPLOYES > 5\n               MOVE 1 TO WS-NB-EMPLOYES\n           END-IF.\n           PERFORM VARYING WS-I FROM 1 BY 1\n               UNTIL WS-I > WS-NB-EMPLOYES\n               DISPLAY \"Employé \" WS-I \" :\"\n               DISPLAY \"  Nom : \"\n               ACCEPT WS-NOM-EMPLOYE (WS-I)\n               DISPLAY \"  Heures : \"\n               ACCEPT WS-HEURES-EMPLOYE (WS-I)\n               DISPLAY \"  Taux horaire : \"\n               ACCEPT WS-TAUX-EMPLOYE (WS-I)\n           END-PERFORM.\n\n       CALCULER-PAIE.\n           PERFORM VARYING WS-I FROM 1 BY 1\n               UNTIL WS-I > WS-NB-EMPLOYES\n               PERFORM CALCULER-UN-SALAIRE\n               ADD WS-BRUT TO WS-TOTAL-BRUT-ANNEE\n               ADD WS-NET TO WS-TOTAL-NET-ANNEE\n           END-PERFORM.\n\n       CALCULER-UN-SALAIRE.\n           COMPUTE WS-BRUT = WS-HEURES-EMPLOYE (WS-I)\n                           * WS-TAUX-EMPLOYE (WS-I).\n           COMPUTE WS-COTISATIONS ROUNDED =\n               WS-BRUT * WS-TAUX-COTISATIONS.\n           COMPUTE WS-IMPOT ROUNDED =\n               WS-BRUT * WS-TAUX-IMPOT.\n           COMPUTE WS-NET =\n               WS-BRUT - WS-COTISATIONS - WS-IMPOT.\n\n       AFFICHER-RAPPORT.\n           DISPLAY \"====================================\".\n           DISPLAY \"        BULLETINS DE PAIE\".\n           DISPLAY \"====================================\".\n           PERFORM VARYING WS-I FROM 1 BY 1\n               UNTIL WS-I > WS-NB-EMPLOYES\n               PERFORM CALCULER-UN-SALAIRE\n               MOVE WS-BRUT TO WS-EDITE\n               DISPLAY WS-NOM-EMPLOYE (WS-I)\n               DISPLAY \"  Brut        : \" WS-EDITE\n               MOVE WS-COTISATIONS TO WS-EDITE\n               DISPLAY \"  Cotisations : \" WS-EDITE\n               MOVE WS-IMPOT TO WS-EDITE\n               DISPLAY \"  Impôt       : \" WS-EDITE\n               MOVE WS-NET TO WS-EDITE\n               DISPLAY \"  Net à payer : \" WS-EDITE\n               DISPLAY \"  --------------------------\"\n           END-PERFORM.\n           MOVE WS-TOTAL-BRUT-ANNEE TO WS-EDITE-ANNUEL.\n           DISPLAY \"Cumul brut annuel : \" WS-EDITE-ANNUEL.\n           MOVE WS-TOTAL-NET-ANNEE TO WS-EDITE-ANNUEL.\n           DISPLAY \"Cumul net annuel  : \" WS-EDITE-ANNUEL.\n           DISPLAY \"====================================\".\n       END PROGRAM PAIE.",
    explanation:
        'Le calcul est une chaîne de dépendances : le brut vient de la '
        'multiplication des heures par le taux horaire, les cotisations et '
        'l\u2019impôt sont des pourcentages du brut (déclarés en constantes pour '
        'pouvoir les modifier facilement), et le net est le brut moins les '
        'deux retenues. Le mot ROUNDED évite les centimes bizarres. Les '
        'cumuls annuels se font avec ADD sur deux accumulateurs. Le même '
        'paragraphe CALCULER-UN-SALAIRE est appelé pour calculer puis pour '
        'afficher chaque bulletin, ce qui évite de dupliquer le code.',
  ),
  Project(
    id: 'proj11',
    title: 'Application COBOL structurée (projet final)',
    difficulty: 5,
    description:
        'Le projet final : une petite bibliothèque structurée comme une '
        'vraie application COBOL. Le programme principal gère le menu et les '
        'fichiers, deux sous-programmes (CALL) s\u2019occupent de la saisie et '
        'de la recherche, et un copybook (COPY) partage la description du '
        'livre entre tous les programmes.',
    skills: <String>[
      'CALL',
      'Sous-programmes',
      'LINKAGE SECTION',
      'COPY (copybook)',
      'PROCEDURE DIVISION USING',
      'GOBACK',
      'Fichiers séquentiels',
      'EVALUATE',
    ],
    steps: <String>[
      'Créez le copybook BIBLIOREC.CPY qui décrit un livre (code, titre, auteur).',
      'Écrivez le sous-programme NOUVEAU.CBL : saisit un livre et le renvoie via USING.',
      'Écrivez le sous-programme RECHERCHE.CBL : compare le code et renvoie 1 ou 0.',
      'Écrivez le programme principal BIBLIO.CBL avec le menu EVALUATE.',
      'Dans le principal, copiez BIBLIOREC dans la FILE SECTION avec COPY.',
      'Ajoutez les fonctions ajouter, rechercher et lister les livres.',
      'Compilez les trois sources : cobc -x -free -o biblio BIBLIO.CBL NOUVEAU.CBL RECHERCHE.CBL.',
      'Testez le tout : ajout d\u2019un livre, recherche, liste complète.',
    ],
    starterCode: "IDENTIFICATION DIVISION.\nPROGRAM-ID. BIBLIO.\n\nENVIRONMENT DIVISION.\nINPUT-OUTPUT SECTION.\nFILE-CONTROL.\n    *> A COMPLETER : ajoutez FILE STATUS\n    SELECT FIC-BIBLIOTHEQUE ASSIGN TO \"bibliotheque.txt\"\n        ORGANIZATION IS LINE SEQUENTIAL.\n\nDATA DIVISION.\nFILE SECTION.\nFD FIC-BIBLIOTHEQUE.\n       01 ENR-LIVRE.\n           COPY BIBLIOREC.\n\nPROCEDURE DIVISION.\n       DEBUT.\n           STOP RUN.",
    solution: "       IDENTIFICATION DIVISION.\n       PROGRAM-ID. BIBLIO.\n\n       ENVIRONMENT DIVISION.\n       INPUT-OUTPUT SECTION.\n       FILE-CONTROL.\n           SELECT FIC-BIBLIOTHEQUE ASSIGN TO \"bibliotheque.txt\"\n               ORGANIZATION IS LINE SEQUENTIAL\n               FILE STATUS IS WS-STATUT-FICHIER.\n\n       DATA DIVISION.\n       FILE SECTION.\n       FD FIC-BIBLIOTHEQUE.\n       01 ENR-LIVRE.\n           COPY BIBLIOREC.\n\n       WORKING-STORAGE SECTION.\n       01 WS-STATUT-FICHIER PIC XX.\n       01 WS-CHOIX          PIC 9.\n       01 WS-FIN            PIC 9 VALUE 0.\n       01 WS-CODE-RETOUR    PIC 9.\n       01 WS-CODE-A-CHERCHER PIC X(6).\n       01 WS-TROUVE         PIC 9 VALUE 0.\n       01 WS-COMPTEUR       PIC 99.\n\n       PROCEDURE DIVISION.\n       DEBUT.\n           DISPLAY \"=========== BIBLIOTHEQUE COBOL ===========\".\n           PERFORM UNTIL WS-FIN = 1\n               PERFORM AFFICHER-MENU\n               ACCEPT WS-CHOIX\n               EVALUATE WS-CHOIX\n                   WHEN 1 PERFORM AJOUTER-LIVRE\n                   WHEN 2 PERFORM RECHERCHER-LIVRE\n                   WHEN 3 PERFORM LISTER-LIVRES\n                   WHEN 0 MOVE 1 TO WS-FIN\n                   WHEN OTHER DISPLAY \"Choix invalide.\"\n               END-EVALUATE\n           END-PERFORM.\n           DISPLAY \"Au revoir !\".\n           STOP RUN.\n\n       AFFICHER-MENU.\n           DISPLAY \"1) Ajouter un livre\".\n           DISPLAY \"2) Rechercher un livre\".\n           DISPLAY \"3) Lister les livres\".\n           DISPLAY \"0) Quitter\".\n           DISPLAY \"Votre choix : \".\n\n       AJOUTER-LIVRE.\n           CALL \"NOUVEAU\" USING ENR-LIVRE WS-CODE-RETOUR.\n           IF WS-CODE-RETOUR = 1\n               OPEN EXTEND FIC-BIBLIOTHEQUE\n               IF WS-STATUT-FICHIER NOT = \"00\"\n                   OPEN OUTPUT FIC-BIBLIOTHEQUE\n                   IF WS-STATUT-FICHIER = \"00\"\n                       WRITE ENR-LIVRE\n                       CLOSE FIC-BIBLIOTHEQUE\n                       DISPLAY \"Livre enregistré.\"\n                   ELSE\n                       DISPLAY \"Erreur d\u2019écriture (statut \"\n                               WS-STATUT-FICHIER \")\"\n                   END-IF\n               ELSE\n                   WRITE ENR-LIVRE\n                   CLOSE FIC-BIBLIOTHEQUE\n                   DISPLAY \"Livre enregistré.\"\n               END-IF\n           ELSE\n               DISPLAY \"Ajout annulé.\"\n           END-IF.\n\n       RECHERCHER-LIVRE.\n           DISPLAY \"Code du livre : \".\n           ACCEPT WS-CODE-A-CHERCHER.\n           MOVE 0 TO WS-TROUVE.\n           OPEN INPUT FIC-BIBLIOTHEQUE.\n           IF WS-STATUT-FICHIER NOT = \"00\"\n               DISPLAY \"Erreur d\u2019ouverture du fichier.\"\n           ELSE\n               PERFORM UNTIL WS-STATUT-FICHIER NOT = \"00\"\n                               OR WS-TROUVE = 1\n                   READ FIC-BIBLIOTHEQUE\n                       AT END\n                           CONTINUE\n                       NOT AT END\n                           PERFORM VERIFIER-LIVRE\n                   END-READ\n               END-PERFORM\n               CLOSE FIC-BIBLIOTHEQUE\n           END-IF.\n           IF WS-TROUVE = 0\n               DISPLAY \"Aucun livre trouvé.\"\n           END-IF.\n\n       VERIFIER-LIVRE.\n           CALL \"RECHERCHE\" USING ENR-LIVRE\n                                 WS-CODE-A-CHERCHER\n                                 WS-TROUVE.\n           IF WS-TROUVE = 1\n               DISPLAY \"Livre trouvé :\"\n               DISPLAY \"  Code   : \" B-CODE\n               DISPLAY \"  Titre  : \" B-TITRE\n               DISPLAY \"  Auteur : \" B-AUTEUR\n           END-IF.\n\n       LISTER-LIVRES.\n           MOVE 0 TO WS-COMPTEUR.\n           OPEN INPUT FIC-BIBLIOTHEQUE.\n           IF WS-STATUT-FICHIER NOT = \"00\"\n               DISPLAY \"Erreur d\u2019ouverture du fichier.\"\n           ELSE\n               PERFORM UNTIL WS-STATUT-FICHIER NOT = \"00\"\n                   READ FIC-BIBLIOTHEQUE\n                       AT END\n                           CONTINUE\n                       NOT AT END\n                           ADD 1 TO WS-COMPTEUR\n                           DISPLAY WS-COMPTEUR \". \" B-CODE\n                                   \" - \" B-TITRE\n                   END-READ\n               END-PERFORM\n               CLOSE FIC-BIBLIOTHEQUE\n           END-IF.\n       END PROGRAM BIBLIO.\n\n       IDENTIFICATION DIVISION.\n       PROGRAM-ID. NOUVEAU.\n\n       DATA DIVISION.\n       LINKAGE SECTION.\n       01 LS-LIVRE.\n           COPY BIBLIOREC.\n       01 LS-CODE-RETOUR PIC 9.\n\n       PROCEDURE DIVISION USING LS-LIVRE LS-CODE-RETOUR.\n       DEBUT.\n           MOVE 1 TO LS-CODE-RETOUR.\n           DISPLAY \"--- Nouveau livre ---\".\n           DISPLAY \"Code (6 caractères) : \".\n           ACCEPT B-CODE.\n           IF B-CODE = SPACES\n               MOVE 0 TO LS-CODE-RETOUR\n               GOBACK\n           END-IF.\n           DISPLAY \"Titre : \".\n           ACCEPT B-TITRE.\n           DISPLAY \"Auteur : \".\n           ACCEPT B-AUTEUR.\n           GOBACK.\n       END PROGRAM NOUVEAU.\n\n       IDENTIFICATION DIVISION.\n       PROGRAM-ID. RECHERCHE.\n\n       DATA DIVISION.\n       LINKAGE SECTION.\n       01 LS-LIVRE.\n           COPY BIBLIOREC.\n       01 LS-CODE-A-CHERCHER PIC X(6).\n       01 LS-TROUVE PIC 9.\n\n       PROCEDURE DIVISION USING LS-LIVRE\n                               LS-CODE-A-CHERCHER\n                               LS-TROUVE.\n       DEBUT.\n           MOVE 0 TO LS-TROUVE.\n           IF B-CODE = LS-CODE-A-CHERCHER\n               MOVE 1 TO LS-TROUVE\n           END-IF.\n           GOBACK.\n       END PROGRAM RECHERCHE.\n\n      *> ===== Fichier BIBLIOREC.cpy (à enregistrer à part) =====\n           05 B-CODE   PIC X(6).\n           05 B-TITRE  PIC X(30).\n           05 B-AUTEUR PIC X(30).",
    explanation:
        'Une application COBOL se découpe en programmes qui s\u2019appellent '
        'avec CALL et échangent des données via la clause USING. Le principal '
        '(BIBLIO) garde le contrôle du fichier et du menu ; NOUVEAU remplit '
        'un enregistrement de livre et RECHERCHE compare les codes, chacun '
        'avec sa propre LINKAGE SECTION. Le copybook BIBLIOREC.CPY, déclaré '
        'une seule fois, décrit le livre et est inséré par COPY aussi bien '
        'dans la FILE SECTION du principal que dans les LINKAGE SECTION des '
        'sous-programmes. Il contient :\n'
        '       05 B-CODE   PIC X(6).\n'
        '       05 B-TITRE  PIC X(30).\n'
        '       05 B-AUTEUR PIC X(30).\n'
        'Les sous-programmes se terminent par GOBACK (qui retourne au '
        'programme appelant), le principal par STOP RUN. Cette architecture '
        'fait de chaque morceau une brique réutilisable. Notez aussi '
        'qu\u2019OPEN EXTEND refuse les fichiers qui n\u2019existent pas : au premier '
        'lancement, le fichier bibliotheque.txt est absent et l\u2019ouverture '
        'échoue avec le statut 35. Le programme le détecte grâce au FILE '
        'STATUS et crée le fichier avec OPEN OUTPUT avant d\u2019écrire.',
  ),
];
