import 'package:flutter/material.dart';

import '../utils/fenced_text.dart';
import 'retro_widgets.dart';

/// Texte de leçon dont les blocs ``` sont affichés dans un cadre de code.
class LessonText extends StatelessWidget {
  const LessonText(
    this.text, {
    super.key,
    this.codeTitle = 'CODE',
    this.highlightPatterns,
  });

  final String text;
  final String codeTitle;
  final List<CodeHighlightPattern>? highlightPatterns;

  @override
  Widget build(BuildContext context) {
    final parts = splitFences(text);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (i, part) in parts.indexed) ...[
          if (i > 0) const SizedBox(height: 10),
          if (part.isCode)
            CodeBlock(
              code: part.text,
              title: codeTitle,
              highlightPatterns: highlightPatterns,
            )
          else
            RetroText(part.text),
        ],
      ],
    );
  }
}
