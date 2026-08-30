import 'package:flutter/material.dart';

import '../../core/models/models.dart';
import '../../core/widgets/retro_widgets.dart';
import '../../data/content/content_catalog.dart';

/// Frise historique interactive : de 1944 à aujourd'hui.
class HistoryTimelinePage extends StatelessWidget {
  const HistoryTimelinePage({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Frise historique')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          RetroText(
            'Faites défiler la frise pour découvrir les grandes dates de '
            'l\u2019histoire de COBOL, du premier compilateur jusqu\u2019aux '
            'systèmes modernes.',
            style: Theme.of(context).textTheme.bodyMedium
                ?.copyWith(color: scheme.tertiary),
          ),
          const SizedBox(height: 16),
          for (var i = 0; i < kHistoryEvents.length; i++)
            _TimelineEvent(
              event: kHistoryEvents[i],
              isLast: i == kHistoryEvents.length - 1,
            ),
        ],
      ),
    );
  }
}

class _TimelineEvent extends StatelessWidget {
  const _TimelineEvent({required this.event, required this.isLast});

  final HistoryEvent event;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Column(
            children: [
              Container(
                width: 14,
                height: 14,
                decoration: BoxDecoration(
                  color: scheme.primary,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: scheme.primary.withValues(alpha: 0.5),
                      blurRadius: 8,
                    ),
                  ],
                ),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    color: scheme.primary.withValues(alpha: 0.25),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          TerminalLabel(event.year),
                          if (event.category != null) ...[
                            const SizedBox(width: 8),
                            StatusChip(
                              label: event.category!,
                              color: scheme.secondary,
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        event.title,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 4),
                      RetroText(event.description),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
