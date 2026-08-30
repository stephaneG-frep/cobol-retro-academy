import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/app_state.dart';
import '../../core/models/models.dart';
import '../../core/widgets/retro_widgets.dart';
import 'lesson_page.dart';

/// Détail d'un niveau : liste des leçons avec statut.
class CourseDetailPage extends StatelessWidget {
  const CourseDetailPage({super.key, required this.level});

  final Level level;

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final done = level.lessons
        .where((l) => appState.completedLessons.contains(l.id))
        .length;
    final progress = level.lessons.isEmpty ? 0.0 : done / level.lessons.length;

    return Scaffold(
      appBar: AppBar(title: Text('${level.number} — ${level.title}')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          RetroPanel(
            title: level.subtitle,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RetroText(level.description),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TerminalProgressBar(value: progress, height: 12),
                    ),
                    const SizedBox(width: 10),
                    TerminalLabel('$done / ${level.lessons.length}'),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const SectionHeader(
            'LEÇONS',
            icon: Icons.list_alt,
            subtitle: 'Cliquez sur une leçon pour la lire',
          ),
          const SizedBox(height: 8),
          for (var i = 0; i < level.lessons.length; i++)
            _LessonTile(
              lesson: level.lessons[i],
              index: i + 1,
              completed: appState.completedLessons.contains(
                level.lessons[i].id,
              ),
            ),
        ],
      ),
    );
  }
}

class _LessonTile extends StatelessWidget {
  const _LessonTile({
    required this.lesson,
    required this.index,
    required this.completed,
  });

  final Lesson lesson;
  final int index;
  final bool completed;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: () => Navigator.of(
          context,
        ).push(MaterialPageRoute(builder: (_) => LessonPage(lesson: lesson))),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              Container(
                width: 32,
                height: 32,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: completed
                      ? scheme.primary.withValues(alpha: 0.2)
                      : scheme.surface,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: completed
                        ? scheme.primary
                        : scheme.primary.withValues(alpha: 0.4),
                  ),
                ),
                child: completed
                    ? Icon(Icons.check, size: 16, color: scheme.primary)
                    : Text(
                        '$index',
                        style: TextStyle(
                          fontFamily: 'monospace',
                          fontWeight: FontWeight.bold,
                          color: scheme.tertiary,
                        ),
                      ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  lesson.title,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: completed ? FontWeight.w600 : FontWeight.normal,
                  ),
                ),
              ),
              Icon(
                completed ? Icons.check_circle : Icons.chevron_right_rounded,
                color: completed ? scheme.primary : scheme.tertiary,
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
