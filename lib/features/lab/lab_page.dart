import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../app/app_state.dart';
import '../../core/constants/app_constants.dart';
import '../../core/utils/code_export.dart';
import '../../core/widgets/retro_widgets.dart';
import '../../core/widgets/study_timer.dart';
import 'cobol_validator.dart';
import 'open_in_lab.dart';

/// Laboratoire COBOL : éditeur pédagogique avec analyse, export et exemples.
class LabPage extends StatefulWidget {
  const LabPage({super.key});

  @override
  State<LabPage> createState() => _LabPageState();
}

class _LabPageState extends State<LabPage> {
  final TextEditingController _controller = TextEditingController(
    text: AppConstants.defaultCode,
  );
  final ScrollController _editorScroll = ScrollController();
  final ScrollController _gutterScroll = ScrollController();
  late final AppState _appState;
  late final AppLifecycleListener _lifecycle;

  String _outputTitle = 'SORTIE';
  String _output = '';

  static const List<String> _examples = <String>[
    AppConstants.defaultCode,
    'IDENTIFICATION DIVISION.\n'
        'PROGRAM-ID. SOMME.\n'
        '\n'
        'DATA DIVISION.\n'
        'WORKING-STORAGE SECTION.\n'
        '01 NOMBRE1 PIC 9(3) VALUE 0.\n'
        '01 NOMBRE2 PIC 9(3) VALUE 0.\n'
        '01 RESULTAT PIC 9(4) VALUE 0.\n'
        '\n'
        'PROCEDURE DIVISION.\n'
        '    DISPLAY "Entrez le premier nombre : ".\n'
        '    ACCEPT NOMBRE1.\n'
        '    DISPLAY "Entrez le deuxième nombre : ".\n'
        '    ACCEPT NOMBRE2.\n'
        '    ADD NOMBRE1 TO NOMBRE2 GIVING RESULTAT.\n'
        '    DISPLAY "La somme est : " RESULTAT.\n'
        '    STOP RUN.',
    'IDENTIFICATION DIVISION.\n'
        'PROGRAM-ID. MAJORITE.\n'
        '\n'
        'DATA DIVISION.\n'
        'WORKING-STORAGE SECTION.\n'
        '01 AGE PIC 9(2) VALUE 0.\n'
        '\n'
        'PROCEDURE DIVISION.\n'
        '    DISPLAY "Quel est votre age ? ".\n'
        '    ACCEPT AGE.\n'
        '    IF AGE >= 18\n'
        '        DISPLAY "Vous etes majeur."\n'
        '    ELSE\n'
        '        DISPLAY "Vous etes mineur."\n'
        '    END-IF.\n'
        '    STOP RUN.',
  ];

  @override
  void initState() {
    super.initState();
    _editorScroll.addListener(() {
      _gutterScroll.jumpTo(
        _editorScroll.offset.clamp(0, _gutterScroll.position.maxScrollExtent),
      );
    });
    // Restaure le texte sauvegardé de l'éditeur.
    _appState = context.read<AppState>();
    if (_appState.labEditorText.isNotEmpty) {
      _controller.text = _appState.labEditorText;
    }
    _lifecycle = AppLifecycleListener(
      onStateChange: (state) {
        if (state != AppLifecycleState.resumed) _appState.flushLabEditorText();
      },
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    _appState.flushLabEditorText();
    _controller.dispose();
    _editorScroll.dispose();
    _gutterScroll.dispose();
    super.dispose();
  }

  int get _lineCount {
    var count = 1;
    for (var i = 0; i < _controller.text.length; i++) {
      if (_controller.text.codeUnitAt(i) == 10) count++;
    }
    return count;
  }

  void _runCheck() {
    final result = CobolValidator.validate(_controller.text);
    setState(() {
      _outputTitle = 'ANALYSE PÉDAGOGIQUE';
      _output = result.findings.isEmpty
          ? 'Aucune anomalie évidente détectée.\n'
                'Note : cette analyse n\u2019est pas un compilateur COBOL.\n'
                'Pour compiler sur votre ordinateur :\n'
                '    cobc -x -free mon_programme.cob'
          : result.findings
                .map((f) {
                  final level = switch (f.severity) {
                    'error' => 'ERREUR',
                    'warning' => 'AVERTISSEMENT',
                    _ => 'CONSEIL',
                  };
                  final line = f.line == null ? '' : ' (ligne ${f.line})';
                  return '[$level$line] ${f.message}';
                })
                .join('\n\n');
    });
  }

  void _runCompile() {
    setState(() {
      _outputTitle = 'COMMANDE DE COMPILATION';
      _output =
          'Sur votre ordinateur, dans le dossier du fichier :\n'
          '\n'
          '    cobc -x -free mon_programme.cob\n'
          '\n'
          'Cette commande produit un programme exécutable. Cette application '
          'ne contient pas de compilateur COBOL embarqué : l\u2019analyse ici '
          'est pédagogique uniquement.';
    });
  }

  void _runExecute() {
    setState(() {
      _outputTitle = 'COMMANDE D\u2019EXÉCUTION';
      _output =
          'Une fois compilé, exécutez le programme :\n'
          '\n'
          '    Windows : .\\mon_programme.exe\n'
          '    Linux / macOS : ./mon_programme\n'
          '\n'
          'Le COBOL ne peut pas être exécuté directement dans cette '
          'application. Exportez le fichier .cob et compilez-le sur votre '
          'ordinateur.';
    });
  }

  void _loadExample() {
    showModalBottomSheet<void>(
      context: context,
      builder: (context) => _SampleSheet(
        examples: _examples,
        onSelect: (code) {
          Navigator.pop(context);
          _replaceCode(code, message: 'Code chargé dans l\u2019éditeur.');
        },
      ),
    );
  }

  void _saveCode() {
    final appState = context.read<AppState>();
    final nameController = TextEditingController(
      text: 'programme_${DateTime.now().millisecondsSinceEpoch % 100000}.cob',
    );
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Sauvegarder le code'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const RetroText(
              'Donnez un nom à ce programme. Il sera enregistré localement '
              'sur votre appareil.',
            ),
            const SizedBox(height: 12),
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'Nom du programme'),
              autofocus: true,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          FilledButton(
            onPressed: () async {
              final name = nameController.text.trim();
              if (name.isEmpty) return;
              final code = _controller.text;
              if (appState.wouldOverwriteSavedCode(name: name, code: code) &&
                  !await _confirmOverwrite(context, name)) {
                return;
              }
              await appState.saveCode(name: name, code: code);
              if (context.mounted) {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Code sauvegardé localement.'),
                    duration: Duration(seconds: 2),
                  ),
                );
              }
            },
            child: const Text('Sauvegarder'),
          ),
        ],
      ),
    );
  }

  /// Un autre code porte déjà ce nom : demande avant de l'effacer.
  Future<bool> _confirmOverwrite(BuildContext context, String name) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Ce nom existe déjà'),
        content: Text(
          'Un autre code est sauvegardé sous « $name ». Le remplacer '
          'l’effacera définitivement.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Changer de nom'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Remplacer'),
          ),
        ],
      ),
    );
    return confirmed ?? false;
  }

  Future<void> _exportCode() async {
    final fileName = 'mon_programme.cob';
    final path = await CodeExporter.exportCob(fileName, _controller.text);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          path == null
              ? "Échec de l'export du fichier .cob."
              : 'Fichier exporté : $path',
        ),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  void _clearEditor() => _replaceCode('');

  void _resetEditor() => _replaceCode(AppConstants.defaultCode);

  /// Remplace tout le contenu de l'éditeur, après confirmation si le travail
  /// en cours serait perdu.
  Future<void> _replaceCode(String code, {String message = ''}) async {
    if (!await confirmLabReplacement(context) || !mounted) return;
    setState(() {
      _controller.text = code;
      _outputTitle = 'SORTIE';
      _output = message;
    });
    context.read<AppState>().loadLabCode(code);
  }

  Future<void> _pasteFromClipboard() async {
    final data = await Clipboard.getData('text/plain');
    final text = data?.text;
    if (text == null || !mounted) return;
    final current = _controller.text;
    // Sans clic préalable dans l'éditeur, il n'y a pas de curseur : on colle
    // à la fin.
    final selection = _controller.selection.isValid
        ? _controller.selection
        : TextSelection.collapsed(offset: current.length);
    setState(() {
      _controller.value = TextEditingValue(
        text: current.replaceRange(selection.start, selection.end, text),
        selection: TextSelection.collapsed(
          offset: selection.start + text.length,
        ),
      );
    });
    _persist();
  }

  void _persist() {
    _appState.editLabText(_controller.text);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return StudyTimer(
      child: Scaffold(
        appBar: AppBar(
          title: const Text('COBOL Lab'),
          actions: [
            IconButton(
              tooltip: 'Exporter le fichier .cob',
              icon: const Icon(Icons.file_download_outlined),
              onPressed: _exportCode,
            ),
          ],
        ),
        body: Column(
          children: [
            // --- Barre d'outils ---
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _ToolButton(
                    icon: Icons.fact_check_outlined,
                    label: 'Vérifier',
                    onTap: _runCheck,
                  ),
                  _ToolButton(
                    icon: Icons.build_outlined,
                    label: 'Compiler',
                    onTap: _runCompile,
                  ),
                  _ToolButton(
                    icon: Icons.play_arrow,
                    label: 'Exécuter',
                    onTap: _runExecute,
                  ),
                  _ToolButton(
                    icon: Icons.article_outlined,
                    label: 'Exemple',
                    onTap: _loadExample,
                  ),
                  _ToolButton(
                    icon: Icons.save_outlined,
                    label: 'Sauvegarder',
                    onTap: _saveCode,
                  ),
                  _ToolButton(
                    icon: Icons.file_download_outlined,
                    label: 'Exporter',
                    onTap: _exportCode,
                  ),
                  IconButton(
                    tooltip: 'Copier tout le code',
                    icon: const Icon(Icons.copy),
                    onPressed: () {
                      Clipboard.setData(ClipboardData(text: _controller.text));
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Code copié dans le presse-papiers.'),
                          duration: Duration(seconds: 2),
                        ),
                      );
                    },
                  ),
                  IconButton(
                    tooltip: 'Coller',
                    icon: const Icon(Icons.content_paste),
                    onPressed: _pasteFromClipboard,
                  ),
                  IconButton(
                    tooltip: 'Effacer',
                    icon: const Icon(Icons.delete_outline),
                    onPressed: _clearEditor,
                  ),
                  IconButton(
                    tooltip: 'Réinitialiser',
                    icon: const Icon(Icons.restart_alt),
                    onPressed: _resetEditor,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            // --- Éditeur + sortie ---
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final isWide = constraints.maxWidth >= 900;
                  final editor = _buildEditor(scheme);
                  final output = _buildOutput(scheme);
                  if (isWide) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(child: editor),
                          const SizedBox(width: 12),
                          Expanded(child: output),
                        ],
                      ),
                    );
                  }
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Column(
                      children: [
                        Expanded(flex: 5, child: editor),
                        const SizedBox(height: 8),
                        Expanded(flex: 4, child: output),
                      ],
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  Widget _buildEditor(ColorScheme scheme) {
    // Même hauteur de ligne que l'éditeur, quelle que soit la taille de texte.
    const fontSize = 13.0;
    const heightFactor = 1.45;
    final lineHeight =
        MediaQuery.textScalerOf(context).scale(fontSize) * heightFactor;
    return TerminalFrame(
      title: 'ÉDITEUR — SOURCE.COB',
      scrollable: false,
      expand: true,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Numéros de ligne.
          SizedBox(
            width: 40,
            child: SingleChildScrollView(
              controller: _gutterScroll,
              // Marge haute de l'éditeur.
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: ListenableBuilder(
                listenable: _controller,
                builder: (context, _) => Column(
                  children: [
                    for (var i = 1; i <= _lineCount; i++)
                      SizedBox(
                        height: lineHeight,
                        child: Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: Text(
                            '$i',
                            textAlign: TextAlign.right,
                            style: TextStyle(
                              fontFamily: 'monospace',
                              fontSize: 12,
                              color: scheme.primary.withValues(alpha: 0.45),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
          Container(width: 1, color: scheme.primary.withValues(alpha: 0.25)),
          const SizedBox(width: 6),
          // Zone d'édition.
          Expanded(
            child: TextField(
              controller: _controller,
              scrollController: _editorScroll,
              maxLines: null,
              minLines: null,
              expands: true,
              textAlignVertical: TextAlignVertical.top,
              keyboardType: TextInputType.multiline,
              textInputAction: TextInputAction.newline,
              style: const TextStyle(
                fontFamily: 'monospace',
                fontSize: fontSize,
                height: heightFactor,
              ),
              decoration: const InputDecoration(
                border: InputBorder.none,
                filled: false,
                isDense: true,
                contentPadding: EdgeInsets.all(4),
              ),
              onChanged: (_) => _persist(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOutput(ColorScheme scheme) {
    final Widget content;
    if (_output.isEmpty) {
      content = const EmptyState(
        icon: Icons.terminal,
        message:
            'Écrivez du COBOL puis utilisez « Vérifier » pour une analyse '
            'pédagogique, ou « Compiler » pour obtenir la commande à exécuter '
            'sur votre ordinateur.',
      );
    } else {
      content = SingleChildScrollView(
        child: SelectableText(
          _output,
          style: const TextStyle(
            fontFamily: 'monospace',
            fontSize: 12.5,
            height: 1.5,
          ),
        ),
      );
    }
    return TerminalFrame(title: _outputTitle, expand: true, child: content);
  }
}

class _ToolButton extends StatelessWidget {
  const _ToolButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return FilledButton.tonalIcon(
      onPressed: onTap,
      icon: Icon(icon, size: 18),
      label: Text(label),
      style: FilledButton.styleFrom(
        visualDensity: VisualDensity.compact,
        padding: const EdgeInsets.symmetric(horizontal: 12),
      ),
    );
  }
}

class _SampleSheet extends StatelessWidget {
  const _SampleSheet({required this.examples, required this.onSelect});

  final List<String> examples;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final scheme = Theme.of(context).colorScheme;
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeader('EXEMPLES PRÉDÉFINIS'),
            const SizedBox(height: 8),
            for (var i = 0; i < examples.length; i++) ...[
              OutlinedButton.icon(
                onPressed: () => onSelect(examples[i]),
                icon: const Icon(Icons.article_outlined),
                label: Text(
                  'Exemple ${i + 1}',
                  style: const TextStyle(fontFamily: 'monospace'),
                ),
              ),
              const SizedBox(height: 6),
            ],
            const SizedBox(height: 4),
            const SectionHeader('MES CODES SAUVEGARDÉS'),
            const SizedBox(height: 8),
            if (appState.savedCodes.isEmpty)
              RetroText(
                'Aucun code sauvegardé pour le moment. Utilisez '
                '« Sauvegarder » dans le laboratoire.',
                style: Theme.of(context).textTheme.bodySmall
                    ?.copyWith(color: scheme.tertiary),
              ),
            for (final code in appState.savedCodes)
              Card(
                margin: const EdgeInsets.only(bottom: 6),
                child: ListTile(
                  dense: true,
                  leading: const Icon(Icons.save_outlined),
                  title: Text(code.name),
                  subtitle: Text(
                    '${code.code.split('\n').length} lignes',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        tooltip: 'Charger',
                        icon: const Icon(Icons.file_open_outlined),
                        onPressed: () => onSelect(code.code),
                      ),
                      IconButton(
                        tooltip: 'Supprimer',
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () =>
                            context.read<AppState>().deleteSavedCode(code.id),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
