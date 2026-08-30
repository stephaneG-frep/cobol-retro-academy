import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/app_state.dart';
import '../../core/models/models.dart';
import '../../core/widgets/retro_widgets.dart';
import '../../data/content/content_catalog.dart';
import 'course_detail_page.dart';
import 'history_timeline_page.dart';
import 'what_is_cobol_page.dart';

/// Liste des niveaux de la formation.
class CoursesPage extends StatelessWidget {
  const CoursesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();

    return Scaffold(
      appBar: AppBar(title: const Text('Cours')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          RetroTileCard(
            icon: Icons.info_outline,
            title: 'Qu\u2019est-ce que COBOL ?',
            subtitle: 'Les origines, Grace Hopper, CODASYL, le contexte des années 1950',
            onTap: () => Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (_) => const WhatIsCobolPage())),
          ),
          const SizedBox(height: 8),
          RetroTileCard(
            icon: Icons.timeline,
            title: 'Frise historique interactive',
            subtitle: 'Du premier compilateur jusqu\u2019à aujourd\u2019hui',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const HistoryTimelinePage()),
            ),
          ),
          const SizedBox(height: 20),
          const SectionHeader(
            'PARCOURS COMPLET',
            subtitle: 'De zéro absolu à expert',
            icon: Icons.school_outlined,
          ),
          const SizedBox(height: 8),
          for (final level in allLevels) ...[
            _LevelTile(level: level, appState: appState),
            const SizedBox(height: 8),
          ],
        ],
      ),
    );
  }
}

class _LevelTile extends StatelessWidget {
  const _LevelTile({required this.level, required this.appState});

  final Level level;
  final AppState appState;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final done = level.lessons
        .where((l) => appState.completedLessons.contains(l.id))
        .length;
    final total = level.lessons.length;
    final progress = total == 0 ? 0.0 : done / total;

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => CourseDetailPage(level: level)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: scheme.primary.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      '${level.number}',
                      style: TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 18,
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
                          '${level.number} — ${level.title}',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          level.subtitle,
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(color: scheme.tertiary),
                        ),
                      ],
                    ),
                  ),
                  if (done == total && total > 0)
                    const StatusChip(label: 'TERMINÉ'),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: TerminalProgressBar(value: progress, height: 10),
                  ),
                  const SizedBox(width: 10),
                  TerminalLabel('$done/$total'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
