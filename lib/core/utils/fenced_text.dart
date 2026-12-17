/// Morceau d'un texte de leçon : explication rédigée ou bloc de code.
typedef FencedPart = ({bool isCode, String text});

/// Sépare les explications des blocs de code délimités par des lignes ```.
List<FencedPart> splitFences(String source) {
  final parts = <FencedPart>[];
  final lines = <String>[];
  var inCode = false;

  void flush() {
    // L'indentation du code est conservée : seules les lignes vides autour
    // du morceau sont retirées.
    final text = lines
        .join('\n')
        .replaceFirst(RegExp(r'^(?:[ \t]*\n)+'), '')
        .trimRight();
    lines.clear();
    if (text.isNotEmpty) parts.add((isCode: inCode, text: text));
  }

  for (final line in source.split('\n')) {
    if (line.trimLeft().startsWith('```')) {
      flush();
      inCode = !inCode;
    } else {
      lines.add(line);
    }
  }
  flush();
  return parts;
}
