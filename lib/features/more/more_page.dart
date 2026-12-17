import 'package:flutter/material.dart';

import '../../app/routes.dart';

/// Page « Plus » : accès à toutes les autres sections.
class MorePage extends StatelessWidget {
  const MorePage({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final items = <_MoreEntry>[
      const _MoreEntry(
        Icons.download_for_offline,
        'Installer COBOL',
        'Guides Windows, Linux, macOS + dépannage',
        AppRoutes.install,
      ),
      const _MoreEntry(
        Icons.fitness_center,
        'Exercices',
        'Plus de 50 exercices progressifs',
        AppRoutes.exercises,
      ),
      const _MoreEntry(
        Icons.medical_services,
        'COBOL Doctor',
        'Rechercher les erreurs de compilation',
        AppRoutes.doctor,
      ),
      const _MoreEntry(
        Icons.menu_book,
        'Glossaire',
        'Tous les termes du COBOL',
        AppRoutes.glossary,
      ),
      const _MoreEntry(
        Icons.style,
        'Aide-mémoire',
        'Les commandes et syntaxes essentielles',
        AppRoutes.cheatsheet,
      ),
      const _MoreEntry(
        Icons.search,
        'Recherche',
        'Rechercher dans tout le contenu',
        AppRoutes.search,
      ),
      const _MoreEntry(
        Icons.star,
        'Favoris',
        'Vos contenus enregistrés',
        AppRoutes.favorites,
      ),
      const _MoreEntry(
        Icons.settings,
        'Paramètres',
        'Thèmes, texte, accessibilité',
        AppRoutes.settings,
      ),
      const _MoreEntry(
        Icons.help_outline,
        'Mode d\u2019emploi',
        'Tout savoir sur l\u2019application',
        AppRoutes.help,
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Plus')),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 700;
          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: isWide ? 340 : 380,
              // La carte grandit avec la taille de texte (108 par défaut).
              mainAxisExtent: 38 + MediaQuery.textScalerOf(context).scale(70),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemCount: items.length,
            itemBuilder: (context, index) {
              final item = items[index];
              return Card(
                child: InkWell(
                  borderRadius: BorderRadius.circular(10),
                  onTap: () => Navigator.of(context).pushNamed(item.route),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: scheme.primary.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(
                            item.icon,
                            color: scheme.primary,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.title,
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                item.subtitle,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context).textTheme.bodySmall
                                    ?.copyWith(color: scheme.tertiary),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class _MoreEntry {
  const _MoreEntry(this.icon, this.title, this.subtitle, this.route);

  final IconData icon;
  final String title;
  final String subtitle;
  final String route;
}
