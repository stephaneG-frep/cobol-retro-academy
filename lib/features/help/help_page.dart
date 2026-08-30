import 'package:flutter/material.dart';

import '../../app/routes.dart';
import '../../core/widgets/retro_widgets.dart';

/// Mode d'emploi de l'application.
class HelpPage extends StatelessWidget {
  const HelpPage({super.key});

  static const _topics = <({String title, String body, String? route, IconData icon})>[
    (
      title: 'Commencer le parcours',
      body:
          'Ouvrez l\u2019onglet « Cours », choisissez un niveau puis une '
          'leçon. Le parcours commence au niveau 0 et se termine au niveau '
          '13. Chaque leçon se termine par un récapitulatif ; marquez-la '
          'comme terminée pour suivre votre progression.',
      route: null,
      icon: Icons.menu_book_outlined,
    ),
    (
      title: 'Installer GnuCOBOL',
      body:
          'Le COBOL ne s\u2019exécute pas dans cette application. Pour '
          'compiler vos programmes, installez GnuCOBOL sur votre ordinateur '
          'grâce au guide pas à pas proposé (Windows, Linux, macOS).',
      route: AppRoutes.install,
      icon: Icons.download_for_offline,
    ),
    (
      title: 'Utiliser le COBOL Lab',
      body:
          'L\u2019éditeur intégré vous permet d\u2019écrire du COBOL, de '
          'sauvegarder vos codes, de les exporter en fichier .cob et de '
          'lancer une analyse pédagogique. Ce n\u2019est pas un compilateur : '
          'la compilation se fait sur votre machine.',
      route: AppRoutes.lab,
      icon: Icons.terminal,
    ),
    (
      title: 'S\u2019entraîner avec les exercices',
      body:
          'Cinquante exercices corrigés, classés par niveau et par thème. '
          'Essayez de résoudre chaque exercice avant de révéler la solution, '
          'puis copiez le code dans le Lab pour l\u2019étudier.',
      route: AppRoutes.exercises,
      icon: Icons.fitness_center,
    ),
    (
      title: 'Réaliser les mini-projets',
      body:
          'Les onze mini-projets combinent plusieurs notions. Chaque projet '
          'propose un plan de travail en étapes, un code de départ et une '
          'solution commentée.',
      route: null,
      icon: Icons.build_outlined,
    ),
    (
      title: 'Diagnostiquer une erreur',
      body:
          'Quand GnuCOBOL affiche un message d\u2019erreur, le COBOL Doctor '
          'le traduit et explique comment corriger le code, avec l\u2019avant '
          'et l\u2019après.',
      route: AppRoutes.doctor,
      icon: Icons.health_and_safety_outlined,
    ),
    (
      title: 'Retrouver rapidement',
      body:
          'La recherche globale parcourt les leçons, exercices, projets, '
          'erreurs, glossaire et aide-mémoire. Les favoris regroupent tout ce '
          'que vous avez épinglé avec l\u2019icône étoile.',
      route: AppRoutes.search,
      icon: Icons.search,
    ),
    (
      title: 'Personnaliser l\u2019application',
      body:
          'Dans les paramètres, choisissez un thème rétro (CRT Green, Amber, '
          'Mainframe ou Light), ajustez la taille du texte, activez le '
          'contraste renforcé et renseignez votre prénom.',
      route: AppRoutes.settings,
      icon: Icons.settings_outlined,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mode d\u2019emploi')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          RetroPanel(
            title: 'BIENVENUE DANS COBOL RETRO ACADEMY',
            child: RetroText(
              'Cette application est un guide complet pour apprendre le COBOL '
              'en français, de zéro jusqu\u2019à un niveau avancé. Elle '
              'fonctionne entièrement hors ligne. Le meilleur moyen de '
              'progresser : lire les leçons dans l\u2019ordre, taper les '
              'exemples dans le Lab, puis compilier sur votre ordinateur '
              'avec GnuCOBOL.',
            ),
          ),
          const SizedBox(height: 16),
          SectionHeader('SUJETS', icon: Icons.tips_and_updates_outlined),
          const SizedBox(height: 8),
          for (final topic in _topics) ...[
            Card(
              child: ListTile(
                leading: Icon(topic.icon),
                title: Text(topic.title),
                subtitle: Text(topic.body),
                trailing: topic.route == null
                    ? null
                    : const Icon(Icons.open_in_new, size: 18),
                onTap: topic.route == null
                    ? null
                    : () => Navigator.of(context).pushNamed(topic.route!),
              ),
            ),
            const SizedBox(height: 6),
          ],
          const SizedBox(height: 8),
          RetroPanel(
            title: 'CONSEILS',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final tip in const [
                  'Tapez les exemples à la main : la mémoire musculaire aide à retenir la syntaxe.',
                  'Un programme COBOL minimal a besoin de IDENTIFICATION DIVISION, PROGRAM-ID, PROCEDURE DIVISION et STOP RUN.',
                  'Chaque instruction se termine par un point « . ».',
                  'Compilez souvent : corriger petit à petit est plus facile.',
                  'Utilisez le COBOL Doctor dès qu\u2019une erreur apparaît.',
                ]) ...[
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const TerminalLabel('>'),
                      const SizedBox(width: 8),
                      Expanded(child: RetroText(tip)),
                    ],
                  ),
                  const SizedBox(height: 6),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
