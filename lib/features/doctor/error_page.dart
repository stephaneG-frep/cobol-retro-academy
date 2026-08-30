import 'package:flutter/material.dart';

import '../../core/models/models.dart';
import '../../core/widgets/retro_widgets.dart';

/// Fiche détaillée d'une erreur : cause, code fautif et corrigé.
class ErrorPage extends StatelessWidget {
  const ErrorPage({super.key, required this.guide});

  final ErrorGuide guide;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Fiche d\u2019erreur')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          StatusChip(label: guide.id.toUpperCase(), color: scheme.primary),
          const SizedBox(height: 8),
          SelectableText(
            guide.message,
            style: Theme.of(context).textTheme.titleMedium
                ?.copyWith(fontFamily: 'monospace'),
          ),
          const SizedBox(height: 8),
          RetroText(
            guide.translation,
            style: Theme.of(context).textTheme.bodyLarge
                ?.copyWith(color: scheme.tertiary),
          ),
          const SizedBox(height: 16),

          SectionHeader('CAUSE', icon: Icons.search_outlined),
          const SizedBox(height: 8),
          RetroText(guide.cause),
          const SizedBox(height: 16),

          SectionHeader('CODE ERRONÉ', icon: Icons.report_outlined),
          const SizedBox(height: 8),
          CodeBlock(
            code: guide.badCode,
            title: 'AVEC_ERREUR.COB',
            maxHeight: 260,
          ),
          const SizedBox(height: 16),

          SectionHeader('CODE CORRIGÉ', icon: Icons.check_circle_outline),
          const SizedBox(height: 8),
          CodeBlock(
            code: guide.fixedCode,
            title: 'CORRIGE.COB',
            maxHeight: 260,
          ),
          const SizedBox(height: 16),

          SectionHeader('EXPLICATION', icon: Icons.school_outlined),
          const SizedBox(height: 8),
          RetroText(guide.explanation),
          if (guide.keywords.isNotEmpty) ...[
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final k in guide.keywords)
                  StatusChip(label: k.toUpperCase(), color: scheme.tertiary),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
