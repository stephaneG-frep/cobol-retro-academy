import 'package:flutter/material.dart';

import '../../app/routes.dart';
import '../../core/models/models.dart';
import '../../core/widgets/retro_widgets.dart';
import '../../data/content/content_catalog.dart';

/// COBOL Doctor : traduit les messages d'erreur du compilateur.
class DoctorPage extends StatefulWidget {
  const DoctorPage({super.key});

  @override
  State<DoctorPage> createState() => _DoctorPageState();
}

class _DoctorPageState extends State<DoctorPage> {
  String _query = '';

  List<ErrorGuide> get _filtered {
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) return kErrorGuides;
    return kErrorGuides.where((guide) {
      return guide.message.toLowerCase().contains(q) ||
          guide.translation.toLowerCase().contains(q) ||
          guide.cause.toLowerCase().contains(q) ||
          guide.keywords.any((k) => k.toLowerCase().contains(q));
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filtered;
    return Scaffold(
      appBar: AppBar(title: const Text('COBOL Doctor')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
            child: TextField(
              onChanged: (v) => setState(() => _query = v),
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Collez votre message d\u2019erreur ou cherchez un mot-clé…',
                border: OutlineInputBorder(),
                isDense: true,
              ),
            ),
          ),
          const SizedBox(height: 4),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Align(
              alignment: Alignment.centerLeft,
              child: TerminalLabel(
                '${filtered.length} FICHE${filtered.length > 1 ? 'S' : ''} D\u2019ERREUR',
              ),
            ),
          ),
          const SizedBox(height: 4),
          Expanded(
            child: filtered.isEmpty
                ? const EmptyState(
                    icon: Icons.health_and_safety_outlined,
                    message:
                        'Aucune fiche ne correspond. Essayez avec « syntax » '
                        'ou « PROGRAM-ID ».',
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final guide = filtered[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(10),
                          onTap: () => Navigator.of(
                            context,
                          ).pushNamed(AppRoutes.doctorError, arguments: guide),
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  guide.message,
                                  style: Theme.of(context).textTheme.titleSmall
                                      ?.copyWith(fontFamily: 'monospace'),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  guide.translation,
                                  style: Theme.of(context).textTheme.bodyMedium
                                      ?.copyWith(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .tertiary,
                                      ),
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
}
