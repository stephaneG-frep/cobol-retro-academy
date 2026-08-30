import 'package:flutter/material.dart';

import '../../core/models/models.dart';
import '../../core/widgets/retro_widgets.dart';
import '../../data/content/content_catalog.dart';

/// Aide-mémoire : la syntaxe COBOL essentielle, catégorisée.
class CheatSheetPage extends StatefulWidget {
  const CheatSheetPage({super.key});

  @override
  State<CheatSheetPage> createState() => _CheatSheetPageState();
}

class _CheatSheetPageState extends State<CheatSheetPage> {
  String? _category;
  bool _expanded = false;

  List<String> get _categories {
    final values = kCheatItems.map((c) => c.category).toSet().toList()..sort();
    return values;
  }

  @override
  Widget build(BuildContext context) {
    final items = _category == null
        ? kCheatItems
        : kCheatItems.where((c) => c.category == _category).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Aide-mémoire')),
      body: Column(
        children: [
          // --- Filtre de catégorie ---
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              children: [
                for (final c in ['Toutes', ..._categories])
                  Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: ChoiceChip(
                      label: Text(c),
                      selected:
                          (c == 'Toutes' && _category == null) ||
                          c == _category,
                      onSelected: (_) =>
                          setState(() => _category = c == 'Toutes' ? null : c),
                    ),
                  ),
              ],
            ),
          ),
          // --- Légende ---
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Align(
              alignment: Alignment.centerLeft,
              child: RetroText(
                'Les crochets [ ] indiquent des éléments optionnels. '
                'Les majuscules sont réservées au COBOL.',
                style: Theme.of(context).textTheme.bodySmall
                    ?.copyWith(color: Theme.of(context).colorScheme.tertiary),
              ),
            ),
          ),
          const SizedBox(height: 8),
          // --- Liste ---
          Expanded(
            child: items.isEmpty
                ? const EmptyState(
                    icon: Icons.style_outlined,
                    message: 'Aucune entrée pour cette catégorie.',
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      final item = items[index];
                      return _CheatCard(item: item, expanded: _expanded);
                    },
                  ),
          ),
          // --- Tout développer / réduire ---
          if (items.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: TextButton.icon(
                onPressed: () => setState(() => _expanded = !_expanded),
                icon: Icon(_expanded ? Icons.unfold_less : Icons.unfold_more),
                label: Text(_expanded ? 'Tout réduire' : 'Tout développer'),
              ),
            ),
        ],
      ),
    );
  }
}

class _CheatCard extends StatelessWidget {
  const _CheatCard({required this.item, required this.expanded});

  final CheatItem item;
  final bool expanded;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ExpansionTile(
        initiallyExpanded: expanded,
        shape: const Border(),
        leading: Icon(Icons.code, color: scheme.primary, size: 20),
        title: Text(item.title, style: Theme.of(context).textTheme.titleSmall),
        subtitle: Text(
          item.category,
          style: Theme.of(context).textTheme.bodySmall
              ?.copyWith(color: scheme.tertiary),
        ),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        expandedCrossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CodeBlock(
            code: item.syntax,
            title: 'SYNTAXE',
            showLineNumbers: false,
            maxHeight: 200,
          ),
          const SizedBox(height: 8),
          if (item.description != null) ...[
            RetroText(item.description!),
            const SizedBox(height: 8),
          ],
          CodeBlock(code: item.example, title: 'EXEMPLE', maxHeight: 240),
        ],
      ),
    );
  }
}
