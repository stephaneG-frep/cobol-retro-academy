import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/app_state.dart';
import '../../app/routes.dart';
import '../../core/models/models.dart';
import '../../core/widgets/retro_widgets.dart';
import '../../data/content/content_catalog.dart';

/// Tous les éléments ajoutés aux favoris.
class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final favorites = appState.favorites;

    final lessonFavs = favorites
        .map((id) => lessonsById[id])
        .whereType<Lesson>()
        .toList();
    final exerciseFavs = favorites
        .map((id) => kExercises.where((e) => e.id == id).firstOrNull)
        .whereType<Exercise>()
        .toList();
    final projectFavs = favorites
        .map((id) => kProjects.where((p) => p.id == id).firstOrNull)
        .whereType<Project>()
        .toList();

    final isEmpty =
        lessonFavs.isEmpty && exerciseFavs.isEmpty && projectFavs.isEmpty;

    return Scaffold(
      appBar: AppBar(title: const Text('Favoris')),
      body: isEmpty
          ? const EmptyState(
              icon: Icons.star_border,
              message:
                  'Aucun favori pour le moment. Touchez l\u2019icône étoile '
                  'dans une leçon, un exercice ou un projet pour le retrouver ici.',
            )
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                if (lessonFavs.isNotEmpty) ...[
                  SectionHeader('LEÇONS', icon: Icons.menu_book_outlined),
                  const SizedBox(height: 6),
                  for (final lesson in lessonFavs)
                    _FavTile(
                      icon: Icons.description_outlined,
                      title: lesson.title,
                      subtitle: levelOfLesson(lesson.id)?.title ?? 'Leçon',
                      onTap: () =>
                          Navigator.of(context)
                              .pushNamed(AppRoutes.lesson, arguments: lesson),
                      onRemove: () =>
                          context.read<AppState>().toggleFavorite(lesson.id),
                    ),
                  const SizedBox(height: 12),
                ],
                if (exerciseFavs.isNotEmpty) ...[
                  SectionHeader('EXERCICES', icon: Icons.fitness_center),
                  const SizedBox(height: 6),
                  for (final exercise in exerciseFavs)
                    _FavTile(
                      icon: Icons.edit_note,
                      title: exercise.title,
                      subtitle:
                          'Niveau ${exercise.level} — ${exercise.category}',
                      onTap: () => Navigator.of(context)
                          .pushNamed(AppRoutes.exercise, arguments: exercise),
                      onRemove: () =>
                          context.read<AppState>().toggleFavorite(exercise.id),
                    ),
                  const SizedBox(height: 12),
                ],
                if (projectFavs.isNotEmpty) ...[
                  SectionHeader('PROJETS', icon: Icons.build_outlined),
                  const SizedBox(height: 6),
                  for (final project in projectFavs)
                    _FavTile(
                      icon: Icons.rocket_launch_outlined,
                      title: project.title,
                      subtitle: '${project.steps.length} étapes',
                      onTap: () =>
                          Navigator.of(context)
                              .pushNamed(AppRoutes.project, arguments: project),
                      onRemove: () =>
                          context.read<AppState>().toggleFavorite(project.id),
                    ),
                ],
              ],
            ),
    );
  }
}

class _FavTile extends StatelessWidget {
  const _FavTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    required this.onRemove,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return RetroTileCard(
      icon: icon,
      title: title,
      subtitle: subtitle,
      onTap: onTap,
      trailing: IconButton(
        tooltip: 'Retirer des favoris',
        icon: const Icon(Icons.star, color: Colors.amber),
        onPressed: onRemove,
      ),
    );
  }
}
