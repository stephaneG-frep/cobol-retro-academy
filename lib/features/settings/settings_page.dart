import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/app_state.dart';
import '../../app/theme/app_theme.dart';
import '../../core/widgets/retro_widgets.dart';

/// Paramètres : thème, accessibilité, profil, données locales.
class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  late final TextEditingController _nameController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(
      text: context.read<AppState>().userName ?? '',
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Paramètres')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // --- Thème ---
          SectionHeader('THÈME', icon: Icons.palette_outlined),
          const SizedBox(height: 8),
          RadioGroup<RetroTheme>(
            groupValue: appState.theme,
            onChanged: (value) {
              if (value != null) {
                context.read<AppState>().setTheme(value);
              }
            },
            child: Column(
              children: [
                for (final theme in RetroTheme.values)
                  Card(
                    child: RadioListTile<RetroTheme>(
                      title: Text(theme.label),
                      subtitle: Text(theme.description),
                      value: theme,
                      secondary: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: scheme.primary.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: scheme.primary.withValues(alpha: 0.5),
                          ),
                        ),
                        child: const Icon(Icons.terminal, size: 22),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 8),

          // --- Accessibilité ---
          SectionHeader('ACCESSIBILITÉ', icon: Icons.accessible_outlined),
          const SizedBox(height: 8),
          RetroPanel(
            title: 'TAILLE DU TEXTE',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.text_fields, size: 16),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Slider(
                        value: appState.textScale,
                        min: 0.8,
                        max: 1.6,
                        divisions: 8,
                        label: '${(appState.textScale * 100).round()} %',
                        onChanged: (v) =>
                            context.read<AppState>().setTextScale(v),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${(appState.textScale * 100).round()} %',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
                TerminalLabel(
                  'CONSEIL : augmentez la taille pour un meilleur confort de lecture.',
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Card(
            child: SwitchListTile(
              title: const Text('Contraste renforcé'),
              subtitle: const Text(
                'Améliore la lisibilité des textes et bordures.',
              ),
              secondary: const Icon(Icons.contrast),
              value: appState.highContrast,
              onChanged: (v) => context.read<AppState>().setHighContrast(v),
            ),
          ),
          const SizedBox(height: 12),

          // --- Profil ---
          SectionHeader('PROFIL', icon: Icons.person_outline),
          const SizedBox(height: 8),
          RetroPanel(
            title: 'NOM D\u2019AFFICHAGE',
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _nameController,
                    decoration: const InputDecoration(
                      hintText: 'Votre prénom',
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton.tonal(
                  onPressed: () => context.read<AppState>().setUserName(
                    _nameController.text,
                  ),
                  child: const Text('Enregistrer'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // --- Données ---
          SectionHeader('DONNÉES', icon: Icons.storage_outlined),
          const SizedBox(height: 8),
          RetroPanel(
            title: 'PROGRESSION LOCALE',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RetroText(
                  'Votre progression (${appState.completedLessons.length} leçons, ${appState.completedExercises.length} exercices, ${appState.completedProjects.length} projets) et vos '
                  'favoris (${appState.favorites.length}) sont enregistrés '
                  'uniquement sur cet appareil, sans compte ni Internet.',
                ),
                const SizedBox(height: 10),
                Align(
                  alignment: Alignment.centerLeft,
                  child: OutlinedButton.icon(
                    onPressed: () => _confirmReset(),
                    icon: const Icon(Icons.delete_forever_outlined),
                    label: const Text('Réinitialiser toute la progression'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: scheme.error,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // --- À propos ---
          SectionHeader('À PROPOS', icon: Icons.info_outline),
          const SizedBox(height: 8),
          RetroPanel(
            title: 'COBOL RETRO ACADEMY',
            child: RetroText(
              'Application éducative et hors ligne pour apprendre le COBOL '
              'avec GnuCOBOL. Créée en 2026. Contenu en français : 74 leçons, '
              '50 exercices, 11 mini-projets, un laboratoire pédagogique, un '
              'diagnostic d\u2019erreurs et un aide-mémoire complet.',
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Future<void> _confirmReset() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Réinitialiser la progression ?'),
        content: const Text(
          'Toutes les leçons terminées, les exercices, les projets, les '
          'favoris et le temps d\u2019apprentissage seront effacés. Cette '
          'action est irréversible.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Annuler'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Réinitialiser'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    if (!mounted) return;
    await context.read<AppState>().resetProgress();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Progression réinitialisée.'),
        duration: Duration(seconds: 2),
      ),
    );
  }
}
