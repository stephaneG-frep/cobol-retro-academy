import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/app_state.dart';
import '../../app/routes.dart';

/// Charge [code] dans le COBOL Lab puis l'ouvre, après confirmation si le
/// contenu actuel de l'éditeur serait perdu.
Future<void> openInLab(BuildContext context, String code) async {
  if (!await confirmLabReplacement(context) || !context.mounted) return;
  context.read<AppState>().loadLabCode(code);
  await Navigator.of(context).pushNamed(AppRoutes.lab);
}

/// Demande confirmation si l'éditeur contient un travail non sauvegardé.
/// Retourne vrai si le contenu peut être remplacé.
Future<bool> confirmLabReplacement(BuildContext context) async {
  if (!context.read<AppState>().hasUnsavedLabWork) return true;
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('Remplacer votre code ?'),
      content: const Text(
        'L’éditeur du COBOL Lab contient un code que vous n’avez pas '
        'sauvegardé. Il sera définitivement perdu.',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text('Garder mon code'),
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
