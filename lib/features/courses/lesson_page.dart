import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/app_state.dart';
import '../../core/models/models.dart';
import '../../core/widgets/lesson_text.dart';
import '../../core/widgets/retro_widgets.dart';
import '../../core/widgets/study_timer.dart';
import '../../data/content/content_catalog.dart';

/// Lecture complète d'une leçon, au format pédagogique en 14 parties.
class LessonPage extends StatefulWidget {
  const LessonPage({super.key, required this.lesson});

  final Lesson lesson;

  @override
  State<LessonPage> createState() => _LessonPageState();
}

class _LessonPageState extends State<LessonPage> {
  bool _hintVisible = false;
  bool _solutionVisible = false;

  Lesson get lesson => widget.lesson;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<AppState>().addRecentLesson(lesson.id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final level = levelOfLesson(lesson.id);
    final completed = appState.completedLessons.contains(lesson.id);
    final isFavorite = appState.isFavorite(lesson.id);

    return StudyTimer(
      child: Scaffold(
        appBar: AppBar(
          title: Text(lesson.title),
          actions: [
            IconButton(
              tooltip: isFavorite
                  ? 'Retirer des favoris'
                  : 'Ajouter aux favoris',
              icon: Icon(
                isFavorite ? Icons.star : Icons.star_border,
                color: isFavorite
                    ? Theme.of(context).colorScheme.primary
                    : null,
              ),
              onPressed: () =>
                  context.read<AppState>().toggleFavorite(lesson.id),
            ),
          ],
        ),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            if (level != null)
              TerminalLabel('${level.number} — ${level.title}'),
            const SizedBox(height: 6),
            Row(
              children: [
                Expanded(
                  child: Text(
                    lesson.title,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                ),
                if (completed) const StatusChip(label: 'TERMINÉE'),
              ],
            ),
            const SizedBox(height: 16),

            // --- Objectifs ---
            if (lesson.objectives.isNotEmpty) ...[
              const _SectionHeader('OBJECTIFS', Icons.flag_outlined),
              for (final objective in lesson.objectives) _Bullet(objective),
              const SizedBox(height: 16),
            ],

            // --- Explication ---
            _SectionHeader('EXPLICATION', Icons.lightbulb_outline),
            RetroText(lesson.explanation),
            const SizedBox(height: 16),

            // --- Analogie ---
            _SectionHeader('ANALOGIE', Icons.psychology_outlined),
            RetroPanel(
              padding: const EdgeInsets.all(12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.bubble_chart_outlined,
                    size: 18,
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                  const SizedBox(width: 10),
                  Expanded(child: RetroText(lesson.analogy)),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // --- Syntaxe ---
            if (lesson.syntax != null) ...[
              _SectionHeader('SYNTAXE', Icons.code),
              // Sans bloc ```, la syntaxe est entièrement du code.
              if (lesson.syntax!.contains('```'))
                LessonText(lesson.syntax!, codeTitle: 'SYNTAXE')
              else
                CodeBlock(code: lesson.syntax!.trimRight(), title: 'SYNTAXE'),
              const SizedBox(height: 16),
            ],

            // --- Exemple complet ---
            if (lesson.example != null) ...[
              _SectionHeader('EXEMPLE COMPLET', Icons.terminal),
              CodeBlock(
                code: lesson.example!,
                title: 'EXAMPLE.COB',
                highlightPatterns: kCobolKeywords,
              ),
              const SizedBox(height: 16),
            ],

            // --- Ligne par ligne ---
            if (lesson.lineByLine != null) ...[
              _SectionHeader('EXPLICATION LIGNE PAR LIGNE', Icons.list_alt),
              LessonText(lesson.lineByLine!, codeTitle: 'TERMINAL'),
              const SizedBox(height: 16),
            ],

            // --- Résultat attendu ---
            if (lesson.expectedOutput != null) ...[
              _SectionHeader('RÉSULTAT ATTENDU', Icons.output),
              // Un accent grave signale une phrase, pas une sortie brute.
              if (lesson.expectedOutput!.contains('`'))
                RetroPanel(
                  padding: const EdgeInsets.all(12),
                  child: RetroText(lesson.expectedOutput!),
                )
              else
                TerminalFrame(
                  title: 'SORTIE',
                  padding: const EdgeInsets.all(12),
                  child: Text(
                    lesson.expectedOutput!,
                    style: const TextStyle(
                      fontFamily: 'monospace',
                      fontSize: 13.5,
                      height: 1.5,
                    ),
                  ),
                ),
              const SizedBox(height: 16),
            ],

            // --- Erreurs fréquentes ---
            if (lesson.commonErrors.isNotEmpty) ...[
              _SectionHeader('ERREURS FRÉQUENTES', Icons.warning_amber),
              for (final error in lesson.commonErrors) _Bullet(error),
              const SizedBox(height: 16),
            ],

            // --- Exercice ---
            if (lesson.exercisePrompt != null) ...[
              _SectionHeader('EXERCICE', Icons.fitness_center),
              RetroPanel(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    LessonText(lesson.exercisePrompt!),
                    if (lesson.hint != null) ...[
                      const SizedBox(height: 12),
                      if (_hintVisible)
                        _HintBox(hint: lesson.hint!)
                      else
                        OutlinedButton.icon(
                          onPressed: () => setState(() => _hintVisible = true),
                          icon: const Icon(Icons.lightbulb_outline),
                          label: const Text('Voir l\u2019indice'),
                        ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 16),
            ],

            // --- Solution cachée ---
            if (lesson.solution != null) ...[
              _SectionHeader('SOLUTION', Icons.key),
              if (_solutionVisible)
                if (lesson.solution!.contains('PROGRAM-ID'))
                  CodeBlock(
                    code: lesson.solution!,
                    title: 'SOLUTION.COB',
                    highlightPatterns: kCobolKeywords,
                  )
                else
                  RetroPanel(
                    padding: const EdgeInsets.all(12),
                    child: LessonText(
                      lesson.solution!,
                      highlightPatterns: kCobolKeywords,
                    ),
                  )
              else
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () => setState(() => _solutionVisible = true),
                    icon: const Icon(Icons.visibility_outlined),
                    label: const Text('Afficher la solution'),
                  ),
                ),
              const SizedBox(height: 16),
            ],

            // --- Résumé ---
            _SectionHeader('RÉSUMÉ', Icons.summarize_outlined),
            RetroPanel(
              padding: const EdgeInsets.all(12),
              child: RetroText(lesson.summary),
            ),
            const SizedBox(height: 20),

            // --- Leçon terminée ---
            FilledButton.icon(
              onPressed: () => _completeLesson(completed),
              icon: Icon(completed ? Icons.check : Icons.check_circle_outline),
              label: Text(completed ? 'Leçon terminée ✓' : 'Leçon terminée'),
            ),
            if (completed) ...[
              const SizedBox(height: 8),
              _NextLessonButton(currentLessonId: lesson.id),
            ],
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Future<void> _completeLesson(bool completed) async {
    final appState = context.read<AppState>();
    if (!completed) {
      await appState.completeLesson(lesson.id);
    }
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Leçon marquée comme terminée.'),
        duration: Duration(seconds: 2),
      ),
    );
    setState(() {});
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader(this.title, this.icon);

  final String title;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: SectionHeader(title, icon: icon),
    );
  }
}

class _Bullet extends StatelessWidget {
  const _Bullet(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 7),
            child: Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(
                color: scheme.primary,
                shape: BoxShape.circle,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(child: RetroText(text)),
        ],
      ),
    );
  }
}

class _HintBox extends StatelessWidget {
  const _HintBox({required this.hint});

  final String hint;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.secondary.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: Theme.of(context).colorScheme.secondary.withValues(alpha: 0.4),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TerminalLabel(
            'INDICE',
            color: Theme.of(context).colorScheme.secondary,
          ),
          const SizedBox(height: 4),
          RetroText(hint),
        ],
      ),
    );
  }
}

class _NextLessonButton extends StatelessWidget {
  const _NextLessonButton({required this.currentLessonId});

  final String currentLessonId;

  @override
  Widget build(BuildContext context) {
    final lessons = allLessons;
    final index = lessons.indexWhere((l) => l.id == currentLessonId);
    if (index < 0 || index >= lessons.length - 1) {
      return const SizedBox.shrink();
    }
    final next = lessons[index + 1];
    return OutlinedButton.icon(
      onPressed: () {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => LessonPage(lesson: next)),
        );
      },
      icon: const Icon(Icons.arrow_forward),
      label: const Text('Leçon suivante'),
    );
  }
}
