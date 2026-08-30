import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/app_state.dart';
import '../../app/routes.dart';
import '../../core/models/models.dart';
import '../../core/widgets/retro_widgets.dart';
import '../../data/content/content_catalog.dart';

/// Liste des mini-projets, du plus simple au plus avancé.
class ProjectsPage extends StatelessWidget {
  const ProjectsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final done = appState.completedProjects.length;
    final total = kProjects.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mini-projets'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Center(
              child: StatusChip(
                label: '$done / $total TERMINÉS',
                color: Theme.of(context).colorScheme.tertiary,
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          RetroPanel(
            title: 'MÉTHODE DE TRAVAIL',
            child: RetroText(
              'Chaque projet combine plusieurs notions. Commencez par le '
              'projet 1 puis progressez. Un code de départ est fourni ; '
              'complétez-le dans le COBOL Lab, puis compilez sur votre '
              'ordinateur avec GnuCOBOL.',
            ),
          ),
          const SizedBox(height: 16),
          SectionHeader('PROJETS', icon: Icons.build_outlined),
          const SizedBox(height: 8),
          for (final project in kProjects) ...[
            _ProjectCard(
              project: project,
              completed: appState.completedProjects.contains(project.id),
            ),
            const SizedBox(height: 8),
          ],
        ],
      ),
    );
  }
}

class _ProjectCard extends StatelessWidget {
  const _ProjectCard({required this.project, required this.completed});

  final Project project;
  final bool completed;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: () =>
            Navigator.of(context)
                .pushNamed(AppRoutes.project, arguments: project),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: scheme.primary.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: completed
                        ? Icon(Icons.check_circle, color: scheme.primary)
                        : Text(
                            project.id.toUpperCase(),
                            style: TextStyle(
                              fontFamily: 'monospace',
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: scheme.primary,
                            ),
                          ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          project.title,
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            DifficultyStars(project.difficulty, size: 12),
                            const SizedBox(width: 8),
                            StatusChip(
                              label: '${project.steps.length} ÉTAPES',
                              color: scheme.tertiary,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.chevron_right, color: scheme.tertiary),
                ],
              ),
              const SizedBox(height: 8),
              RetroText(
                project.description,
                style: Theme.of(context).textTheme.bodySmall
                    ?.copyWith(color: scheme.tertiary),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
