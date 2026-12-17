import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/app_state.dart';
import '../../app/routes.dart';
import '../../core/models/models.dart';
import '../../core/widgets/retro_widgets.dart';
import '../../data/content/content_catalog.dart';

/// Liste des exercices : filtres par catégorie et par niveau.
class ExercisesPage extends StatefulWidget {
  const ExercisesPage({super.key, this.level});

  /// Niveau pré-sélectionné (par exemple 'ex' liste complète).
  final int? level;

  @override
  State<ExercisesPage> createState() => _ExercisesPageState();
}

class _ExercisesPageState extends State<ExercisesPage> {
  String? _category;
  int? _difficulty;
  String _query = '';

  List<String> get _categories {
    final values = kExercises.map((e) => e.category).toSet().toList()..sort();
    return values;
  }

  List<Exercise> get _filtered {
    final q = _query.trim().toLowerCase();
    return kExercises.where((e) {
      final matchCategory = _category == null || e.category == _category;
      final matchDifficulty =
          _difficulty == null || e.difficulty == _difficulty;
      final matchQuery =
          q.isEmpty ||
          e.title.toLowerCase().contains(q) ||
          e.objective.toLowerCase().contains(q) ||
          e.instructions.toLowerCase().contains(q);
      final matchLevel = widget.level == null || e.level == widget.level;
      return matchCategory && matchDifficulty && matchQuery && matchLevel;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final filtered = _filtered;
    final done = filtered
        .where((e) => appState.completedExercises.contains(e.id))
        .length;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.level == null
              ? 'Exercices'
              : 'Exercices — Niveau ${widget.level}',
        ),
      ),
      body: Column(
        children: [
          // --- Barre de recherche ---
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
            child: TextField(
              onChanged: (v) => setState(() => _query = v),
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Rechercher un exercice…',
                border: OutlineInputBorder(),
                isDense: true,
              ),
            ),
          ),
          const SizedBox(height: 8),
          // --- Filtres ---
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                for (final c in ['Tous', ..._categories])
                  Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: ChoiceChip(
                      label: Text(c),
                      selected:
                          (c == 'Tous' && _category == null) || c == _category,
                      onSelected: (_) =>
                          setState(() => _category = c == 'Tous' ? null : c),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          // --- Filtre difficulté ---
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                const TerminalLabel('DIFFICULTÉ :'),
                const SizedBox(width: 8),
                for (var d = 0; d <= 5; d++)
                  Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: ChoiceChip(
                      label: Text(d == 0 ? 'Toutes' : '$d'),
                      selected: _difficulty == (d == 0 ? null : d),
                      onSelected: (_) =>
                          setState(() => _difficulty = d == 0 ? null : d),
                    ),
                  ),
              ],
            ),
          ),
          if (filtered.isNotEmpty) ...[
            const SizedBox(height: 6),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  StatusChip(
                    label:
                        '$done/${filtered.length} TERMINÉ${done > 1 ? 'S' : ''}',
                    color: Theme.of(context).colorScheme.tertiary,
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 4),
          // --- Liste ---
          Expanded(
            child: filtered.isEmpty
                ? const EmptyState(
                    icon: Icons.search_off,
                    message:
                        'Aucun exercice ne correspond à ces critères. Modifiez '
                        'vos filtres pour voir plus de résultats.',
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final exercise = filtered[index];
                      return _ExerciseCard(
                        exercise: exercise,
                        completed: appState.completedExercises.contains(
                          exercise.id,
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _ExerciseCard extends StatelessWidget {
  const _ExerciseCard({required this.exercise, required this.completed});

  final Exercise exercise;
  final bool completed;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: () =>
            Navigator.of(context)
                .pushNamed(AppRoutes.exercise, arguments: exercise),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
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
                    : FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          exercise.id.toUpperCase(),
                          style: TextStyle(
                            fontFamily: 'monospace',
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: scheme.primary,
                          ),
                        ),
                      ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      exercise.title,
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    const SizedBox(height: 4),
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      children: [
                        StatusChip(
                          label: 'NIV. ${exercise.level}',
                          color: scheme.secondary,
                        ),
                        StatusChip(
                          label: exercise.category.toUpperCase(),
                          color: scheme.tertiary,
                        ),
                        DifficultyStars(exercise.difficulty, size: 12),
                      ],
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: scheme.tertiary),
            ],
          ),
        ),
      ),
    );
  }
}
