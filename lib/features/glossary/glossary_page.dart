import 'package:flutter/material.dart';

import '../../core/models/models.dart';
import '../../core/widgets/retro_widgets.dart';
import '../../data/content/content_catalog.dart';

/// Glossaire du COBOL, regroupé par catégorie.
class GlossaryPage extends StatefulWidget {
  const GlossaryPage({super.key});

  @override
  State<GlossaryPage> createState() => _GlossaryPageState();
}

class _GlossaryPageState extends State<GlossaryPage> {
  String _query = '';

  Map<String, List<GlossaryEntry>> get _grouped {
    final q = _query.trim().toLowerCase();
    final entries = q.isEmpty
        ? kGlossary
        : kGlossary.where((e) {
            return e.term.toLowerCase().contains(q) ||
                e.definition.toLowerCase().contains(q) ||
                e.category.toLowerCase().contains(q);
          }).toList();
    final map = <String, List<GlossaryEntry>>{};
    for (final entry in entries) {
      map.putIfAbsent(entry.category, () => []).add(entry);
    }
    final sorted = <String, List<GlossaryEntry>>{};
    final keys = map.keys.toList()..sort();
    for (final key in keys) {
      sorted[key] = map[key]!
        ..sort((a, b) => a.term.toLowerCase().compareTo(b.term.toLowerCase()));
    }
    return sorted;
  }

  @override
  Widget build(BuildContext context) {
    final grouped = _grouped;
    final total = kGlossary.length;
    final count = grouped.values.fold<int>(0, (acc, list) => acc + list.length);

    return Scaffold(
      appBar: AppBar(title: const Text('Glossaire')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
            child: TextField(
              onChanged: (v) => setState(() => _query = v),
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Chercher un terme…',
                border: OutlineInputBorder(),
                isDense: true,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Align(
              alignment: Alignment.centerLeft,
              child: TerminalLabel('$count / $total TERMES'),
            ),
          ),
          Expanded(
            child: grouped.isEmpty
                ? const EmptyState(
                    icon: Icons.menu_book_outlined,
                    message: 'Aucun terme ne correspond à votre recherche.',
                  )
                : ListView(
                    padding: const EdgeInsets.all(12),
                    children: [
                      for (final entry in grouped.entries) ...[
                        SectionHeader(
                          entry.key.toUpperCase(),
                          icon: Icons.label_outline,
                        ),
                        const SizedBox(height: 6),
                        for (final item in entry.value) ...[
                          Card(
                            margin: const EdgeInsets.only(bottom: 6),
                            child: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          item.term,
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleSmall
                                              ?.copyWith(
                                                fontFamily: 'monospace',
                                              ),
                                        ),
                                      ),
                                      if (item.related != null)
                                        StatusChip(
                                          label: 'VOIR ${item.related}',
                                          color: Theme.of(context)
                                              .colorScheme
                                              .tertiary,
                                        ),
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                  RetroText(item.definition),
                                ],
                              ),
                            ),
                          ),
                        ],
                        const SizedBox(height: 10),
                      ],
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}
