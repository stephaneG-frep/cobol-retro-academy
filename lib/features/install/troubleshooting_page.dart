import 'package:flutter/material.dart';

import '../../core/models/models.dart';
import '../../core/widgets/retro_widgets.dart';
import '../../data/content/content_catalog.dart';

/// Fiches de dépannage : symptôme / cause / solution / commande.
class TroubleshootingPage extends StatefulWidget {
  const TroubleshootingPage({super.key});

  @override
  State<TroubleshootingPage> createState() => _TroubleshootingPageState();
}

class _TroubleshootingPageState extends State<TroubleshootingPage> {
  String _filter = 'Tous';

  static const _platforms = <(String, IconData)>[
    ('Tous', Icons.apps),
    ('Windows', Icons.desktop_windows_outlined),
    ('Linux', Icons.terminal_outlined),
    ('macOS', Icons.desktop_mac_outlined),
  ];

  List<TroubleTicket> get _tickets {
    final list = switch (_filter) {
      'Windows' => kWindowsTroubleshooting,
      'Linux' => kLinuxTroubleshooting,
      'macOS' => kMacosTroubleshooting,
      _ => kAllTroubleshooting,
    };
    return list;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dépannage')),
      body: Column(
        children: [
          SizedBox(
            height: 56,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              children: [
                for (final (label, icon) in _platforms) ...[
                  FilterChip(
                    avatar: Icon(icon, size: 16),
                    label: Text(label),
                    selected: _filter == label,
                    onSelected: (_) => setState(() => _filter = label),
                  ),
                  const SizedBox(width: 8),
                ],
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                for (final ticket in _tickets) ...[
                  _TicketCard(ticket: ticket),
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

class _TicketCard extends StatelessWidget {
  const _TicketCard({required this.ticket});

  final TroubleTicket ticket;

  @override
  Widget build(BuildContext context) {
    return RetroPanel(
      padding: const EdgeInsets.all(12),
      title: ticket.title,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Block(
            icon: Icons.warning_amber,
            label: 'SYMPTÔMES',
            children: [for (final symptom in ticket.symptoms) _Bullet(symptom)],
          ),
          const SizedBox(height: 10),
          _Block(
            icon: Icons.search,
            label: 'CAUSE',
            children: [RetroText(ticket.cause)],
          ),
          const SizedBox(height: 10),
          _Block(
            icon: Icons.build,
            label: 'SOLUTION',
            children: [
              for (final solution in ticket.solutions) _Bullet(solution),
            ],
          ),
          if (ticket.commands.isNotEmpty) ...[
            const SizedBox(height: 10),
            for (final command in ticket.commands) ...[
              CommandBox(command: command),
              const SizedBox(height: 6),
            ],
          ],
        ],
      ),
    );
  }
}

class _Block extends StatelessWidget {
  const _Block({
    required this.icon,
    required this.label,
    required this.children,
  });

  final IconData icon;
  final String label;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 14, color: scheme.primary),
            const SizedBox(width: 6),
            TerminalLabel(label),
          ],
        ),
        const SizedBox(height: 4),
        ...children,
      ],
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
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 7),
            child: Container(
              width: 5,
              height: 5,
              decoration: BoxDecoration(
                color: scheme.primary,
                shape: BoxShape.circle,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(child: RetroText(text)),
        ],
      ),
    );
  }
}
