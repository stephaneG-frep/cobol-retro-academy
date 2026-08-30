import 'package:flutter/material.dart';

import '../../app/routes.dart';
import '../../core/models/models.dart';
import '../../core/widgets/retro_widgets.dart';
import '../../data/content/content_catalog.dart';

/// Recherche globale sur tout le contenu de l'application.
class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _controller = TextEditingController();
  String? _type;

  static const _types = <String, String>{
    'leçon': 'Leçons',
    'niveau': 'Niveaux',
    'exercice': 'Exercices',
    'projet': 'Projets',
    'installation': 'Installation',
    'erreur': 'Erreurs',
    'glossaire': 'Glossaire',
    'aide-mémoire': 'Aide-mémoire',
  };

  List<SearchableItem> get _results {
    final q = _controller.text.trim().toLowerCase();
    if (q.isEmpty) return const [];
    return allSearchableItems.where((item) {
      final matchType = _type == null || item.type == _type;
      return matchType &&
          (item.title.toLowerCase().contains(q) ||
              item.body.toLowerCase().contains(q));
    }).toList();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _openItem(BuildContext context, SearchableItem item) {
    switch (item.type) {
      case 'leçon':
        final lesson = lessonsById[item.id];
        if (lesson != null) {
          Navigator.of(context).pushNamed(AppRoutes.lesson, arguments: lesson);
        }
      case 'niveau':
        final levelId = item.id.startsWith('level-')
            ? item.id.substring('level-'.length)
            : item.id;
        final level = allLevels.where((l) => l.id == levelId).firstOrNull;
        if (level != null && level.lessons.isNotEmpty) {
          Navigator.of(context)
              .pushNamed(AppRoutes.lesson, arguments: level.lessons.first);
        }
      case 'exercice':
        final exercise = kExercises.where((e) => e.id == item.id).firstOrNull;
        if (exercise != null) {
          Navigator.of(context)
              .pushNamed(AppRoutes.exercise, arguments: exercise);
        }
      case 'projet':
        final project = kProjects.where((p) => p.id == item.id).firstOrNull;
        if (project != null) {
          Navigator.of(context)
              .pushNamed(AppRoutes.project, arguments: project);
        }
      case 'erreur':
        final guide = kErrorGuides.where((g) => g.id == item.id).firstOrNull;
        if (guide != null) {
          Navigator.of(context)
              .pushNamed(AppRoutes.doctorError, arguments: guide);
        }
      case 'glossaire':
        Navigator.of(context).pushNamed(AppRoutes.glossary);
      case 'aide-mémoire':
        Navigator.of(context).pushNamed(AppRoutes.cheatsheet);
      case 'installation':
        final guide = kInstallGuides.where((g) => g.id == item.id).firstOrNull;
        if (guide != null) {
          Navigator.of(context)
              .pushNamed(AppRoutes.installGuide, arguments: guide);
        }
    }
  }

  @override
  Widget build(BuildContext context) {
    final results = _results;
    final q = _controller.text.trim();
    final showNoQuery = q.isEmpty;
    final noResults = !showNoQuery && results.isEmpty;

    return Scaffold(
      appBar: AppBar(title: const Text('Recherche')),
      body: Column(
        children: [
          // --- Champ de recherche ---
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
            child: TextField(
              controller: _controller,
              autofocus: true,
              onChanged: (_) => setState(() {}),
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Rechercher dans tout le contenu…',
                border: OutlineInputBorder(),
                isDense: true,
              ),
            ),
          ),
          // --- Filtre par type ---
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 6),
                  child: ChoiceChip(
                    label: const Text('Tout'),
                    selected: _type == null,
                    onSelected: (_) => setState(() => _type = null),
                  ),
                ),
                for (final type in _types.entries)
                  Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: ChoiceChip(
                      label: Text(type.value),
                      selected: _type == type.key,
                      onSelected: (_) => setState(() => _type = type.key),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          if (!showNoQuery && results.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Align(
                alignment: Alignment.centerLeft,
                child: TerminalLabel(
                  '${results.length} RÉSULTAT${results.length > 1 ? 'S' : ''}',
                ),
              ),
            ),
          const SizedBox(height: 4),
          // --- Résultats ---
          Expanded(
            child: showNoQuery
                ? const EmptyState(
                    icon: Icons.search,
                    message:
                        'Saisissez un mot-clé pour rechercher dans les leçons, '
                        'exercices, projets, erreurs, glossaire et aide-mémoire.',
                  )
                : noResults
                ? const EmptyState(
                    icon: Icons.search_off,
                    message:
                        'Aucun résultat. Essayez un autre mot ou élargissez '
                        'vos filtres.',
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: results.length,
                    itemBuilder: (context, index) {
                      final item = results[index];
                      final typeLabel = _types[item.type] ?? item.type;
                      return Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(10),
                          onTap: () => _openItem(context, item),
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Row(
                              children: [
                                Container(
                                  width: 40,
                                  height: 40,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: Theme.of(context).colorScheme.primary
                                        .withValues(alpha: 0.12),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Icon(
                                    _typeIcon(item.type),
                                    color: Theme.of(context)
                                        .colorScheme
                                        .primary,
                                    size: 20,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item.title,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleSmall,
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        item.body,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall
                                            ?.copyWith(
                                              color: Theme.of(context)
                                                  .colorScheme
                                                  .tertiary,
                                            ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 8),
                                StatusChip(
                                  label: typeLabel.toUpperCase(),
                                  color: Theme.of(context).colorScheme.tertiary,
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  IconData _typeIcon(String type) {
    switch (type) {
      case 'leçon':
        return Icons.menu_book_outlined;
      case 'niveau':
        return Icons.flag_outlined;
      case 'exercice':
        return Icons.fitness_center;
      case 'projet':
        return Icons.build_outlined;
      case 'installation':
        return Icons.download_for_offline;
      case 'erreur':
        return Icons.health_and_safety_outlined;
      case 'glossaire':
        return Icons.menu_book_outlined;
      case 'aide-mémoire':
        return Icons.style;
      default:
        return Icons.article_outlined;
    }
  }
}
