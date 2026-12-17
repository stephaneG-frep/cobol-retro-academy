import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/app_state.dart';
import '../../core/models/models.dart';
import '../../core/widgets/retro_widgets.dart';
import '../../core/widgets/study_timer.dart';
import '../lab/open_in_lab.dart';

/// Page de détail d'un mini-projet.
class ProjectPage extends StatefulWidget {
  const ProjectPage({super.key, required this.project});

  final Project project;

  @override
  State<ProjectPage> createState() => _ProjectPageState();
}

class _ProjectPageState extends State<ProjectPage> {
  bool _showSolution = false;

  Project get project => widget.project;

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final scheme = Theme.of(context).colorScheme;
    final completed = appState.completedProjects.contains(project.id);
    final isFavorite = appState.isFavorite(project.id);

    return StudyTimer(
      child: Scaffold(
        appBar: AppBar(
          title: Text(project.title),
          actions: [
            IconButton(
              tooltip: 'Ajouter aux favoris',
              icon: Icon(
                isFavorite ? Icons.star : Icons.star_border,
                color: isFavorite ? Colors.amber : null,
              ),
              onPressed: () =>
                  context.read<AppState>().toggleFavorite(project.id),
            ),
          ],
        ),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // --- En-tête ---
            Wrap(
              spacing: 8,
              runSpacing: 4,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                StatusChip(
                  label: project.id.toUpperCase(),
                  color: scheme.primary,
                ),
                DifficultyStars(project.difficulty),
                StatusChip(
                  label: 'DIFFICULTÉ ${project.difficulty}/5',
                  color: scheme.secondary,
                ),
              ],
            ),
            const SizedBox(height: 16),

            // --- Description ---
            SectionHeader('DESCRIPTION', icon: Icons.description_outlined),
            const SizedBox(height: 8),
            RetroText(project.description),
            const SizedBox(height: 16),

            // --- Compétences ---
            SectionHeader(
              'COMPÉTENCES ABORDÉES',
              icon: Icons.psychology_outlined,
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final skill in project.skills)
                  StatusChip(label: skill, color: scheme.tertiary),
              ],
            ),
            const SizedBox(height: 16),

            // --- Étapes ---
            SectionHeader('ÉTAPES DE RÉALISATION', icon: Icons.list_alt),
            const SizedBox(height: 8),
            RetroPanel(
              title: 'PLAN DE TRAVAIL',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (var i = 0; i < project.steps.length; i++) ...[
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TerminalLabel('${i + 1}.'),
                        const SizedBox(width: 8),
                        Expanded(child: RetroText(project.steps[i])),
                      ],
                    ),
                    if (i < project.steps.length - 1) const Divider(height: 18),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 16),

            // --- Code de départ ---
            if (project.starterCode != null &&
                project.starterCode!.trim().isNotEmpty) ...[
              SectionHeader('CODE DE DÉPART', icon: Icons.code),
              const SizedBox(height: 8),
              CodeBlock(
                code: project.starterCode!,
                title: '${project.id.toUpperCase()}.COB',
                maxHeight: 280,
              ),
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerLeft,
                child: OutlinedButton.icon(
                  onPressed: () {
                    openInLab(context, project.starterCode!);
                  },
                  icon: const Icon(Icons.terminal, size: 18),
                  label: const Text('Ouvrir dans le COBOL Lab'),
                ),
              ),
              const SizedBox(height: 16),
            ],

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
                code: project.solution ?? '(solution indisponible)',
                title: '${project.id.toUpperCase()}_SOLUTION.COB',
                maxHeight: 380,
              ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: () {
                  final solution = project.solution;
                  if (solution == null) return;
                  openInLab(context, solution);
                },
                icon: const Icon(Icons.terminal, size: 18),
                label: const Text('Ouvrir la solution dans le Lab'),
              ),
            ],
            const SizedBox(height: 16),

            // --- Explication ---
            if (project.explanation != null) ...[
              SectionHeader('EXPLICATION', icon: Icons.school_outlined),
              const SizedBox(height: 8),
              RetroText(project.explanation!),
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
                            ? 'Projet marqué comme terminé. Félicitations !'
                            : 'Une fois votre programme compilé et fonctionnel, '
                                  'marquez ce projet comme terminé.',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                    const SizedBox(width: 8),
                    FilledButton.tonal(
                      onPressed: () =>
                          context.read<AppState>().completeProject(project.id),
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
