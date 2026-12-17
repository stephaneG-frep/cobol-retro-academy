# COBOL Retro Academy

Application Flutter **100 % française et hors ligne** pour apprendre le COBOL,
du niveau zéro jusqu'au niveau avancé, dans l'esprit d'un terminal mainframe
des années 1980. Le code source est fourni : vous pouvez le compiler, l'étudier
et l'améliorer.

## Contenu de l'application

- **74 leçons** réparties sur **14 niveaux** (0 à 13), chacune en 14 parties
  (objectifs, explications, exemples commentés, code, exercice, résumé, etc.).
- **50 exercices corrigés** classés par niveau et par thème, avec indices,
  solution complète et explication.
- **11 mini-projets** progressifs avec plan de travail, code de départ et
  solution commentée.
- **COBOL Lab** : éditeur de code avec analyse pédagogique, sauvegarde locale
  et export de fichiers `.cob`.
- **COBOL Doctor** : traduction et explication des messages d'erreur de
  GnuCOBOL, avec code fautif et code corrigé.
- **Aide-mémoire**, **glossaire**, **frise historique interactive**,
  **recherche globale** et **favoris**.
- **Guides d'installation pas à pas** de GnuCOBOL pour Windows, Linux et
  macOS, avec fiches de dépannage.
- **4 thèmes rétro** (CRT Green, Amber Terminal, Dark Mainframe, Light
  Accessible), taille de texte et contraste réglables.

## Prérequis

- Flutter stable (testé avec Flutter 3.47 / Dart 3.13).
- Android Studio / SDK Android pour compiler l'APK (facultatif : le web et
  le desktop n'en ont pas besoin).
- Un compilateur COBOL (GnuCOBOL) sur votre ordinateur pour compiler les
  programmes (`cobc -x -free programme.cob`) — l'application elle-même ne compile pas le COBOL (la
  compilation est pédagogiquement expliquée dans l'application).

## Lancer le projet

```bash
flutter pub get
flutter run               # sur un appareil/émulateur connecté
flutter run -d chrome     # version web
flutter build web         # build web (sortie : build/web)
flutter build apk --debug
```

L'APK Android fourni avec ce projet est une version **debug**
(`cobol_retro_academy.apk`), signée avec la clé de débogage standard. Elle
s'installe directement sur un appareil Android (bouton « Installer »,
activation de l'installation d'applications inconnues si nécessaire).

### Note sur les hôtes Linux ARM64

Ce projet est développé et compilé sur un hôte **Linux arm64** (Ampere,
Raspberry Pi, WSL arm64…). Deux adaptations ont été nécessaires :

- Google ne publie pas de version du compilateur AOT (`gen_snapshot`) pour
  les cibles Android sur hôte Linux arm64 : le build **release** n'est donc
  pas disponible sur une telle machine, mais le build **debug** fonctionne.
- Les outils de build Android (`aapt2`, `aidl`, `zipalign`, `split-select`)
  ne sont publiés par Google qu'en x86_64 : sur arm64, il faut les
  remplacer par des binaires arm64 (par exemple ceux du projet
  [Commit451/android-arm-build-tools](https://github.com/Commit451/android-arm-build-tools))
  et indiquer à AGP 9 d'utiliser `aapt2` via la propriété
  `android.aapt2FromMavenOverride` dans `~/.gradle/gradle.properties`.
- `path_provider_android` est figé en 2.2.12 dans `pubspec.yaml`
  (`dependency_overrides`) : la version 2.3+ repose sur le paquet `jni` dont
  la compilation native nécessite des outils NDK en x86_64.

Sur un hôte x86_64 standard, le build release classique fonctionne sans
adaptation.

## Tests et analyse

```bash
flutter analyze           # aucun problème ne doit être signalé
flutter test              # contenu, validateur, état, navigation, programmes COBOL
```

Si GnuCOBOL est installé, `flutter test` compile aussi tous les programmes de
l'application avec `cobc -x -free` et compare leur affichage au résultat
annoncé. Sans compilateur, ces tests sont ignorés. L'intégration continue
(`.github/workflows/ci.yml`) les rend obligatoires.

## Architecture

```
lib/
  app/                  Racine, navigation, état global, thèmes
  core/
    constants/          Constantes de l'application
    models/             Modèles de données (leçons, exercices, projets…)
    utils/              Rendu du texte, export de fichiers
    widgets/            Widgets rétro réutilisables
  data/
    content/            Tout le contenu pédagogique (74 leçons, 50 exercices…)
    local/              Stockage local (SharedPreferences)
  features/
    boot/               Écran de démarrage façon terminal
    shell/              Navigation principale adaptative
    home/               Tableau de bord
    courses/            Niveaux, leçons, « Qu'est-ce que COBOL ? », frise
    lab/                Éditeur COBOL + analyseur pédagogique
    exercises/          Liste et détail des exercices
    projects/           Liste et détail des mini-projets
    install/            Guides d'installation GnuCOBOL
    doctor/             COBOL Doctor (erreurs de compilation)
    glossary/           Glossaire
    cheatsheet/         Aide-mémoire
    search/             Recherche globale
    favorites/          Favoris
    settings/           Paramètres et accessibilité
    help/               Mode d'emploi
```

Toutes les données de progression sont enregistrées **localement sur
l'appareil** (SharedPreferences) : aucune connexion ni compte n'est
nécessaire.

## Note sur `web_legacy/`

Le dossier `web_legacy/` contient une ancienne maquette HTML/CSS/JS réalisée
avant le projet Flutter. Elle ne fait pas partie de l'application Flutter
(qui utilise le dossier `web/`).
