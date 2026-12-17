import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/app_state.dart';
import '../../app/routes.dart';
import '../../core/models/models.dart';
import '../../core/widgets/retro_widgets.dart';
import '../../data/content/content_catalog.dart';
import '../courses/course_detail_page.dart';
import '../courses/history_timeline_page.dart';
import '../courses/lesson_page.dart';
import '../courses/what_is_cobol_page.dart';

/// Tableau de bord : progression globale, continuité et accès rapides.
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();

    final totalLessons = allLessons.length;
    final completed = appState.completedLessons.length;
    final overall = totalLessons == 0 ? 0.0 : completed / totalLessons;

    final level = _currentLevel(appState);
    final continueLesson = _continueLesson(appState);
    final learningTime = _formatDuration(appState.learningSeconds);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Accueil'),
        actions: [
          IconButton(
            tooltip: 'Recherche',
            icon: const Icon(Icons.search),
            onPressed: () => Navigator.of(context).pushNamed(AppRoutes.search),
          ),
          IconButton(
            tooltip: 'Paramètres',
            icon: const Icon(Icons.settings_outlined),
            onPressed: () =>
                Navigator.of(context).pushNamed(AppRoutes.settings),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {},
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // --- Bandeau de bienvenue ---
            _WelcomeBanner(
              userName: appState.userName,
              overall: overall,
              completedLessons: completed,
              totalLessons: totalLessons,
            ),
            const SizedBox(height: 16),

            // --- Boutons rapides ---
            SectionHeader('ACCÈS RAPIDE', icon: Icons.flash_on),
            const SizedBox(height: 8),
            _QuickActions(
              lesson: continueLesson,
              started:
                  completed > 0 ||
                  appState.recentLessons.any(lessonsById.containsKey),
              onContinue: continueLesson == null
                  ? null
                  : () {
                      final lesson = continueLesson;
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => LessonPage(lesson: lesson),
                        ),
                      );
                    },
              onInstall: () =>
                  Navigator.of(context).pushNamed(AppRoutes.install),
              onFirstProgram: () => _openLesson(context, 'level0.lesson6'),
              onLab: () => Navigator.of(context).pushNamed(AppRoutes.lab),
              onCheatsheet: () =>
                  Navigator.of(context).pushNamed(AppRoutes.cheatsheet),
            ),
            const SizedBox(height: 16),

            // --- Progression du niveau actuel ---
            if (level != null) ...[
              SectionHeader(
                'NIVEAU ACTUEL',
                icon: Icons.flag_outlined,
                subtitle: '${level.number} — ${level.title}',
              ),
              const SizedBox(height: 8),
              _LevelCard(level: level, appState: appState),
              const SizedBox(height: 16),
            ],

            // --- Statistiques ---
            SectionHeader('STATISTIQUES', icon: Icons.analytics),
            const SizedBox(height: 8),
            _StatsGrid(
              exercisesDone: appState.completedExercises.length,
              projectsDone: appState.completedProjects.length,
              favorites: appState.favorites.length,
              time: learningTime,
            ),
            const SizedBox(height: 16),

            // --- Leçons récentes ---
            SectionHeader(
              'DERNIERS CHAPITRES',
              icon: Icons.history,
              subtitle: 'Reprenez où vous en étiez',
            ),
            const SizedBox(height: 8),
            _RecentLessons(appState: appState),
            const SizedBox(height: 16),

            // --- Découverte ---
            SectionHeader('DÉCOUVRIR COBOL', icon: Icons.explore),
            const SizedBox(height: 8),
            RetroTileCard(
              icon: Icons.info_outline,
              title: 'Qu\u2019est-ce que COBOL ?',
              subtitle: 'Histoire, rôle de Grace Hopper, CODASYL et contexte',
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const WhatIsCobolPage()),
              ),
            ),
            const SizedBox(height: 8),
            RetroTileCard(
              icon: Icons.timeline,
              title: 'Frise historique interactive',
              subtitle: 'De 1944 à aujourd\u2019hui',
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const HistoryTimelinePage()),
              ),
            ),
            const SizedBox(height: 8),
            RetroTileCard(
              icon: Icons.school_outlined,
              title: 'Commencer le parcours',
              subtitle: 'Niveau 0 — Découverte',
              onTap: () => _openLevel(context, 'level0'),
            ),
          ],
        ),
      ),
    );
  }

  Level? _currentLevel(AppState appState) {
    for (final level in allLevels) {
      final done = level.lessons
          .where((l) => appState.completedLessons.contains(l.id))
          .length;
      if (done < level.lessons.length) return level;
    }
    return allLevels.last;
  }

  Lesson? _continueLesson(AppState appState) {
    for (final id in appState.recentLessons) {
      final lesson = lessonsById[id];
      if (lesson != null) return lesson;
    }
    for (final lesson in allLessons) {
      if (!appState.completedLessons.contains(lesson.id)) return lesson;
    }
    return allLessons.isEmpty ? null : allLessons.last;
  }

  void _openLesson(BuildContext context, String id) {
    final lesson = lessonsById[id];
    if (lesson == null) return;
    Navigator.of(context)
        .push(MaterialPageRoute(builder: (_) => LessonPage(lesson: lesson)));
  }

  void _openLevel(BuildContext context, String levelId) {
    final level = allLevels.where((l) => l.id == levelId).firstOrNull;
    if (level == null) return;
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => CourseDetailPage(level: level)));
  }
}

class _WelcomeBanner extends StatelessWidget {
  const _WelcomeBanner({
    required this.userName,
    required this.overall,
    required this.completedLessons,
    required this.totalLessons,
  });

  final String? userName;
  final double overall;
  final int completedLessons;
  final int totalLessons;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final who = userName == null ? 'PROGRAMMER' : userName!.toUpperCase();
    return RetroPanel(
      title: 'BIENVENUE, $who.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 4),
          RetroText(
            'Progression globale du parcours (${(overall * 100).round()} %).',
            style: Theme.of(context).textTheme.bodyMedium
                ?.copyWith(color: scheme.tertiary),
          ),
          const SizedBox(height: 10),
          TerminalProgressBar(value: overall, height: 16),
          const SizedBox(height: 6),
          TerminalLabel('$completedLessons / $totalLessons LEÇONS COMPLÉTÉES'),
        ],
      ),
    );
  }
}

class _QuickActions extends StatelessWidget {
  const _QuickActions({
    required this.lesson,
    required this.started,
    required this.onContinue,
    required this.onInstall,
    required this.onFirstProgram,
    required this.onLab,
    required this.onCheatsheet,
  });

  /// Leçon ouverte par le bouton principal.
  final Lesson? lesson;

  /// Faux tant que l'élève n'a ouvert ni terminé aucune leçon.
  final bool started;
  final VoidCallback? onContinue;
  final VoidCallback onInstall;
  final VoidCallback onFirstProgram;
  final VoidCallback onLab;
  final VoidCallback onCheatsheet;

  static const double _gap = 10;

  @override
  Widget build(BuildContext context) {
    final tiles = <Widget>[
      _ActionTile(
        icon: Icons.terminal,
        label: 'COBOL Lab',
        hint: 'Écrire du code',
        onTap: onLab,
      ),
      _ActionTile(
        icon: Icons.style,
        label: 'Aide-mémoire',
        hint: 'Syntaxe en bref',
        onTap: onCheatsheet,
      ),
      _ActionTile(
        icon: Icons.rocket_launch,
        label: 'Premier programme',
        hint: 'Pas à pas',
        onTap: onFirstProgram,
      ),
      _ActionTile(
        icon: Icons.download_for_offline,
        label: 'Installer COBOL',
        hint: 'Sur votre ordinateur',
        onTap: onInstall,
      ),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _ContinueButton(
          label: started ? 'Continuer' : 'Commencer',
          lessonTitle: lesson?.title,
          onTap: onContinue,
        ),
        const SizedBox(height: _gap),
        LayoutBuilder(
          builder: (context, constraints) {
            // Écran de 700 px, moins les marges de la page (2 x 16).
            final columns = constraints.maxWidth >= 668 ? 4 : 2;
            // Des lignes `Expanded` dans un `IntrinsicHeight` : toutes les
            // tuiles prennent la hauteur de la plus grande.
            return IntrinsicHeight(
              child: Column(
                children: [
                  for (
                    var start = 0;
                    start < tiles.length;
                    start += columns
                  ) ...[
                    if (start > 0) const SizedBox(height: _gap),
                    Expanded(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          for (var i = start; i < start + columns; i++) ...[
                            if (i > start) const SizedBox(width: _gap),
                            Expanded(child: tiles[i]),
                          ],
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}

/// Action principale : reprend la leçon en cours.
class _ContinueButton extends StatelessWidget {
  const _ContinueButton({
    required this.label,
    required this.lessonTitle,
    required this.onTap,
  });

  final String label;
  final String? lessonTitle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final title = lessonTitle;
    return FilledButton(
      onPressed: onTap,
      style: FilledButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      child: Row(
        children: [
          const Icon(Icons.play_arrow, size: 28),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label),
                if (title != null)
                  Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right),
        ],
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({
    required this.icon,
    required this.label,
    required this.hint,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final String hint;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Card(
      margin: EdgeInsets.zero,
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 24, color: scheme.primary),
              const SizedBox(height: 8),
              Text(label, style: text.titleSmall),
              const SizedBox(height: 2),
              Text(
                hint,
                style: text.bodySmall?.copyWith(color: scheme.tertiary),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LevelCard extends StatelessWidget {
  const _LevelCard({required this.level, required this.appState});

  final Level level;
  final AppState appState;

  @override
  Widget build(BuildContext context) {
    final done = level.lessons
        .where((l) => appState.completedLessons.contains(l.id))
        .length;
    final progress = level.lessons.isEmpty ? 0.0 : done / level.lessons.length;
    final scheme = Theme.of(context).colorScheme;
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
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: scheme.primary.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      '${level.number}',
                      style: TextStyle(
                        fontFamily: 'monospace',
                        fontWeight: FontWeight.bold,
                        color: scheme.primary,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          level.title,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        Text(
                          '$done / ${level.lessons.length} leçons',
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(color: scheme.tertiary),
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.chevron_right, color: scheme.tertiary),
                ],
              ),
              const SizedBox(height: 10),
              TerminalProgressBar(value: progress),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatsGrid extends StatelessWidget {
  const _StatsGrid({
    required this.exercisesDone,
    required this.projectsDone,
    required this.favorites,
    required this.time,
  });

  final int exercisesDone;
  final int projectsDone;
  final int favorites;
  final String time;

  @override
  Widget build(BuildContext context) {
    final stats = <(IconData, String, String)>[
      (Icons.fitness_center, '$exercisesDone', 'Exercices'),
      (Icons.build, '$projectsDone', 'Projets'),
      (Icons.star, '$favorites', 'Favoris'),
      (Icons.schedule, time, 'Temps d\u2019apprentissage'),
    ];
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 700 ? 4 : 2;
        final rows = <List<int>>[
          for (var start = 0; start < stats.length; start += columns)
            List<int>.generate(
              columns.clamp(1, stats.length - start),
              (i) => start + i,
            ),
        ];
        return Column(
          children: [
            for (final row in rows) ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final index in row) ...[
                    Expanded(child: _StatsCell(stats[index])),
                    if (index != row.last) const SizedBox(width: 10),
                  ],
                ],
              ),
              if (row != rows.last) const SizedBox(height: 10),
            ],
          ],
        );
      },
    );
  }
}

class _StatsCell extends StatelessWidget {
  const _StatsCell(this.stat);

  final (IconData, String, String) stat;

  @override
  Widget build(BuildContext context) {
    final (icon, value, label) = stat;
    final scheme = Theme.of(context).colorScheme;
    return RetroPanel(
      padding: const EdgeInsets.all(12),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 18, color: scheme.primary),
          const SizedBox(height: 6),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              value,
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall
                ?.copyWith(color: scheme.tertiary),
          ),
        ],
      ),
    );
  }
}

class _RecentLessons extends StatelessWidget {
  const _RecentLessons({required this.appState});

  final AppState appState;

  @override
  Widget build(BuildContext context) {
    final lessons = appState.recentLessons
        .map((id) => lessonsById[id])
        .whereType<Lesson>()
        .toList();
    if (lessons.isEmpty) {
      return RetroPanel(
        title: 'AUCUN CHAPITRE CONSULTÉ',
        child: RetroText(
          'Ouvrez une leçon pour la retrouver ici, sous « Derniers chapitres ».',
        ),
      );
    }
    return Column(
      children: [
        for (final lesson in lessons.take(5)) ...[
          RetroTileCard(
            icon: Icons.description_outlined,
            title: lesson.title,
            subtitle: levelOfLesson(lesson.id)?.title,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => LessonPage(lesson: lesson)),
            ),
          ),
          if (lesson != lessons.take(5).last) const SizedBox(height: 8),
        ],
      ],
    );
  }
}

String _formatDuration(int seconds) {
  final h = seconds ~/ 3600;
  final m = (seconds % 3600) ~/ 60;
  if (h > 0) return '${h}h${m.toString().padLeft(2, '0')}';
  return '$m min';
}
