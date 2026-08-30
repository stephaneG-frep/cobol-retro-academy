import 'package:flutter/material.dart';

import '../../app/routes.dart';
import '../../core/models/models.dart';
import '../../core/widgets/retro_widgets.dart';
import '../../data/content/content_catalog.dart';

/// Section « Installer son environnement COBOL ».
class InstallPage extends StatelessWidget {
  const InstallPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Installer COBOL')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          RetroPanel(
            title: 'COMMENT FONCTIONNE CETTE SECTION',
            child: RetroText(
              'Cette section vous guide pour installer **GnuCOBOL** sur votre '
              'ordinateur (Windows, Linux ou macOS), comprendre les notions '
              'indispensables (compilateur, terminal, PATH…) et compiler votre '
              'premier programme. Lisez d\u2019abord les notions de base, puis '
              'suivez le guide de votre système.',
            ),
          ),
          const SizedBox(height: 16),
          const SectionHeader(
            'LES NOTIONS DE BASE',
            subtitle: 'Avant d\u2019installer quoi que ce soit',
            icon: Icons.menu_book_outlined,
          ),
          const SizedBox(height: 8),
          for (var i = 0; i < kInstallConcepts.length; i++) ...[
            _ConceptCard(index: i + 1, step: kInstallConcepts[i]),
            const SizedBox(height: 8),
          ],
          const SizedBox(height: 8),
          const SectionHeader(
            'CHOISIR SON SYSTÈME',
            subtitle: 'Suivez le guide correspondant à votre ordinateur',
            icon: Icons.desktop_windows_outlined,
          ),
          const SizedBox(height: 8),
          for (final guide in kInstallGuides) ...[
            RetroTileCard(
              icon: guide.icon,
              title: guide.title,
              subtitle: '${guide.steps.length} étapes détaillées',
              onTap: () =>
                  Navigator.of(context)
                      .pushNamed(AppRoutes.installGuide, arguments: guide),
            ),
            const SizedBox(height: 8),
          ],
          const SizedBox(height: 8),
          RetroTileCard(
            icon: Icons.healing_outlined,
            title: 'Dépannage',
            subtitle: 'Fiches symptôme / cause / solution pour chaque système',
            onTap: () =>
                Navigator.of(context).pushNamed(AppRoutes.troubleshooting),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _ConceptCard extends StatelessWidget {
  const _ConceptCard({required this.index, required this.step});

  final int index;
  final InstallStep step;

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
                width: 26,
                height: 26,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: scheme.primary.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  '$index',
                  style: TextStyle(
                    fontFamily: 'monospace',
                    fontWeight: FontWeight.bold,
                    color: scheme.primary,
                  ),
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
            CodeBlock(code: step.code!),
          ],
        ],
      ),
    );
  }
}
