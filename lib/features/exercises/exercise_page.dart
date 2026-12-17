import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/app_state.dart';
import '../../core/models/models.dart';
import '../../core/widgets/retro_widgets.dart';
import '../../core/widgets/study_timer.dart';
import '../lab/open_in_lab.dart';

/// Page de détail d'un exercice : consigne, indices, solution, explication.
class ExercisePage extends StatefulWidget {
  const ExercisePage({super.key, required this.exercise});

  final Exercise exercise;

  @override
  State<ExercisePage> createState() => _ExercisePageState();
}

class _ExercisePageState extends State<ExercisePage> {
  bool _showHints = false;
  bool _showSolution = false;

  Exercise get exercise => widget.exercise;

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final scheme = Theme.of(context).colorScheme;
    final completed = appState.completedExercises.contains(exercise.id);
    final isFavorite = appState.isFavorite(exercise.id);

    return StudyTimer(
      child: Scaffold(
        appBar: AppBar(
          title: Text(exercise.title),
          actions: [
            IconButton(
              tooltip: 'Ajouter aux favoris',
              icon: Icon(
                isFavorite ? Icons.star : Icons.star_border,
                color: isFavorite ? Colors.amber : null,
              ),
              onPressed: () =>
                  context.read<AppState>().toggleFavorite(exercise.id),
            ),
          ],
        ),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // --- En-tête ---
            Row(
              children: [
                StatusChip(
                  label: exercise.id.toUpperCase(),
                  color: scheme.primary,
                ),
                const SizedBox(width: 8),
                StatusChip(
                  label: 'NIVEAU ${exercise.level}',
                  color: scheme.secondary,
                ),
                const SizedBox(width: 8),
                StatusChip(
                  label: exercise.category.toUpperCase(),
                  color: scheme.tertiary,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                DifficultyStars(exercise.difficulty),
                const SizedBox(width: 8),
                TerminalLabel('DIFFICULTÉ ${exercise.difficulty}/5'),
              ],
            ),
            const SizedBox(height: 16),

            // --- Objectif ---
            SectionHeader('OBJECTIF', icon: Icons.flag_outlined),
            const SizedBox(height: 8),
            RetroText(exercise.objective),
            const SizedBox(height: 16),

            // --- Consigne ---
            SectionHeader('CONSIGNE', icon: Icons.edit_note),
            const SizedBox(height: 8),
            RetroText(exercise.instructions),
            const SizedBox(height: 16),

            // --- Code de départ ---
            if (exercise.starterCode != null &&
                exercise.starterCode!.trim().isNotEmpty) ...[
              SectionHeader('CODE DE DÉPART', icon: Icons.code),
              const SizedBox(height: 8),
              CodeBlock(
                code: exercise.starterCode!,
                title: 'DEMARRAGE.COB',
                maxHeight: 260,
              ),
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerLeft,
                child: OutlinedButton.icon(
                  onPressed: () {
                    openInLab(context, exercise.starterCode!);
                  },
                  icon: const Icon(Icons.terminal, size: 18),
                  label: const Text('Ouvrir dans le COBOL Lab'),
                ),
              ),
              const SizedBox(height: 16),
            ],

            // --- Indices ---
            SectionHeader('INDICES', icon: Icons.lightbulb_outline),
            const SizedBox(height: 8),
            if (!_showHints)
              OutlinedButton.icon(
                onPressed: () => setState(() => _showHints = true),
                icon: const Icon(Icons.lightbulb_outline),
                label: const Text('Révéler les indices'),
              )
            else
              RetroPanel(
                title: 'INDICES',
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (var i = 0; i < exercise.hints.length; i++) ...[
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TerminalLabel('${i + 1}.'),
                          const SizedBox(width: 8),
                          Expanded(child: RetroText(exercise.hints[i])),
                        ],
                      ),
                      if (i < exercise.hints.length - 1)
                        const SizedBox(height: 8),
                    ],
                  ],
                ),
              ),
            const SizedBox(height: 16),

            // --- Solution ---
            SectionHeader('SOLUTION', icon: Icons.lock_outline),
            const SizedBox(height: 8),
            if (!_showSolution)
              OutlinedButton.icon(
                onPressed: () => setState(() => _showSolution = true),
                icon: const Icon(Icons.visibility_outlined),
                label: const Text('Voir la solution (essayez d\u2019abord !)'),
              )
            else ...[
              CodeBlock(
                code: exercise.solution ?? '(solution indisponible)',
                title: 'SOLUTION.COB',
                maxHeight: 320,
              ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: () {
                  final solution = exercise.solution;
                  if (solution == null) return;
                  openInLab(context, solution);
                },
                icon: const Icon(Icons.terminal, size: 18),
                label: const Text('Ouvrir la solution dans le Lab'),
              ),
            ],
            const SizedBox(height: 16),

            // --- Explication ---
            if (exercise.explanation != null) ...[
              SectionHeader('EXPLICATION', icon: Icons.school_outlined),
              const SizedBox(height: 8),
              RetroText(exercise.explanation!),
              const SizedBox(height: 16),
            ],

            // --- Complétion ---
            Card(
              color: completed ? scheme.primary.withValues(alpha: 0.1) : null,
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    Icon(
                      completed
                          ? Icons.check_circle
                          : Icons.radio_button_unchecked,
                      color: completed ? scheme.primary : scheme.tertiary,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        completed
                            ? 'Exercice marqué comme terminé. Bien joué !'
                            : 'Marquez cet exercice comme terminé une fois que '
                                  'votre programme fonctionne.',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                    const SizedBox(width: 8),
                    FilledButton.tonal(
                      onPressed: () => context
                          .read<AppState>()
                          .completeExercise(exercise.id),
                      child: Text(completed ? 'Terminé' : 'Terminer'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
