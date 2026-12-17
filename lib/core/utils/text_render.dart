import 'package:flutter/material.dart';

/// Rendu de texte enrichi très léger pour le contenu pédagogique.
///
/// Syntaxe supportée :
/// - `` `code` `` → police monospace
/// - `**gras**` → gras, qui peut contenir du code
/// - `*italique*` → italique
class TextRender {
  TextRender._();

  static List<TextSpan> parse(String text) {
    final spans = <TextSpan>[];
    final buffer = StringBuffer();
    var i = 0;

    void flush() {
      if (buffer.isEmpty) return;
      spans.add(TextSpan(text: buffer.toString()));
      buffer.clear();
    }

    while (i < text.length) {
      final rest = text.substring(i);
      if (rest.startsWith('**')) {
        flush();
        final end = text.indexOf('**', i + 2);
        if (end == -1) {
          buffer.write('**');
          i += 2;
        } else {
          spans.add(
            TextSpan(
              children: _parseCode(text.substring(i + 2, end)),
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          );
          i = end + 2;
        }
      } else if (rest.startsWith('`')) {
        flush();
        final end = text.indexOf('`', i + 1);
        if (end == -1) {
          buffer.write('`');
          i += 1;
        } else {
          spans.add(
            TextSpan(
              text: text.substring(i + 1, end),
              style: const TextStyle(fontFamily: 'monospace'),
            ),
          );
          i = end + 1;
        }
      } else if (rest.startsWith('*')) {
        flush();
        final end = text.indexOf('*', i + 1);
        if (end == -1) {
          buffer.write('*');
          i += 1;
        } else {
          spans.add(
            TextSpan(
              text: text.substring(i + 1, end),
              style: const TextStyle(fontStyle: FontStyle.italic),
            ),
          );
          i = end + 1;
        }
      } else {
        buffer.write(text[i]);
        i += 1;
      }
    }
    flush();
    return spans;
  }

  /// Dans le gras, seul le code est reconnu : `*` y reste une multiplication.
  static List<TextSpan> _parseCode(String text) {
    final pieces = text.split('`');
    if (pieces.length.isEven) return [TextSpan(text: text)];
    return [
      for (final (i, piece) in pieces.indexed)
        if (piece.isNotEmpty)
          TextSpan(
            text: piece,
            style: i.isOdd ? const TextStyle(fontFamily: 'monospace') : null,
          ),
    ];
  }
}
