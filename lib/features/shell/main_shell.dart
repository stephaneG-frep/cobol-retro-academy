import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/app_state.dart';
import '../../core/widgets/retro_widgets.dart';
import '../courses/courses_page.dart';
import '../home/dashboard_page.dart';
import '../lab/lab_page.dart';
import '../more/more_page.dart';
import '../projects/projects_page.dart';

/// Coque principale : navigation adaptative.
///
/// - Téléphone : `NavigationBar` (Material 3) en bas.
/// - Tablette / desktop : `NavigationRail` sur le côté.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  static const _destinations = <_ShellDestination>[
    _ShellDestination(Icons.home_outlined, Icons.home, 'Accueil'),
    _ShellDestination(Icons.menu_book_outlined, Icons.menu_book, 'Cours'),
    _ShellDestination(Icons.terminal_outlined, Icons.terminal, 'Lab'),
    _ShellDestination(Icons.code_outlined, Icons.code, 'Projets'),
    _ShellDestination(Icons.more_horiz_outlined, Icons.more_horiz, 'Plus'),
  ];

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final pages = <Widget>[
      const DashboardPage(),
      const CoursesPage(),
      const LabPage(),
      const ProjectsPage(),
      const MorePage(),
    ];

    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final useRail = constraints.maxWidth >= 900;
          final content = pages[_index];
          if (!useRail) {
            return content;
          }
          return Row(
            children: [
              NavigationRail(
                selectedIndex: _index,
                onDestinationSelected: (i) => setState(() => _index = i),
                labelType: NavigationRailLabelType.all,
                leading: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.terminal,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      const SizedBox(height: 4),
                      const TerminalLabel('COBOL'),
                    ],
                  ),
                ),
                destinations: [
                  for (final d in _destinations)
                    NavigationRailDestination(
                      icon: Icon(d.icon),
                      selectedIcon: Icon(d.selectedIcon),
                      label: Text(d.label),
                    ),
                ],
              ),
              const VerticalDivider(width: 1),
              Expanded(child: content),
            ],
          );
        },
      ),
      bottomNavigationBar: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth >= 900) {
            return const SizedBox.shrink();
          }
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              StatusBar(
                left: appState.userName == null
                    ? 'SYSTÈME PRÊT — MODE HORS LIGNE'
                    : 'BIENVENUE ${appState.userName!.toUpperCase()}',
                right: '${appState.completedLessons.length} LEÇONS',
              ),
              // Cinq libellés côte à côte : au-delà, les mots sont coupés.
              MediaQuery.withClampedTextScaling(
                maxScaleFactor: 1.15,
                child: NavigationBar(
                  selectedIndex: _index,
                  onDestinationSelected: (i) => setState(() => _index = i),
                  destinations: [
                    for (final d in _destinations)
                      NavigationDestination(
                        icon: Icon(d.icon),
                        selectedIcon: Icon(d.selectedIcon),
                        label: d.label,
                      ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _ShellDestination {
  const _ShellDestination(this.icon, this.selectedIcon, this.label);

  final IconData icon;
  final IconData selectedIcon;
  final String label;
}
