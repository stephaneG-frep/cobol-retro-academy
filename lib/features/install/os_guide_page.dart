import 'package:flutter/material.dart';

import '../../core/models/models.dart';
import '../../core/widgets/retro_widgets.dart';

/// Guide d'installation détaillé pour un système d'exploitation.
class OsGuidePage extends StatelessWidget {
  const OsGuidePage({super.key, required this.guide});

  final InstallGuide guide;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: Text(guide.title)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          RetroPanel(
            padding: const EdgeInsets.all(12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(guide.icon, size: 28, color: scheme.primary),
                const SizedBox(width: 12),
                Expanded(child: RetroText(guide.intro)),
              ],
            ),
          ),
          const SizedBox(height: 16),
          for (var i = 0; i < guide.steps.length; i++) ...[
            _GuideStep(index: i + 1, step: guide.steps[i]),
            const SizedBox(height: 10),
          ],
          if (guide.notes.isNotEmpty) ...[
            const SizedBox(height: 8),
            const SectionHeader(
              'POUR ALLER PLUS LOIN',
              icon: Icons.info_outline,
            ),
            const SizedBox(height: 8),
            for (var i = 0; i < guide.notes.length; i++) ...[
              _GuideStep(index: i + 1, step: guide.notes[i], note: true),
              const SizedBox(height: 10),
            ],
          ],
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _GuideStep extends StatelessWidget {
  const _GuideStep({
    required this.index,
    required this.step,
    this.note = false,
  });

  final int index;
  final InstallStep step;
  final bool note;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return RetroPanel(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 28,
                height: 28,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: note
                      ? scheme.secondary.withValues(alpha: 0.14)
                      : scheme.primary.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Icon(
                  note ? Icons.info_outline : Icons.check,
                  size: 16,
                  color: note ? scheme.secondary : scheme.primary,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  step.title,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          RetroText(step.body),
          if (step.commands.isNotEmpty) ...[
            const SizedBox(height: 10),
            for (final command in step.commands) ...[
              CommandBox(command: command),
              const SizedBox(height: 6),
            ],
          ],
          if (step.code != null) ...[
            const SizedBox(height: 10),
            CodeBlock(code: step.code!, title: 'HELLO.COB'),
          ],
        ],
      ),
    );
  }
}
