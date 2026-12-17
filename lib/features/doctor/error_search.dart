import '../../core/models/models.dart';
import '../../data/content/content_catalog.dart';

/// Recherche dans les fiches du COBOL Doctor.
///
/// Accepte un mot-clé ou un message collé depuis le terminal, par exemple
/// `hello.cob:5: error: 'TOTO' is not defined` : le nom du fichier, la ligne
/// et les noms entre apostrophes sont ignorés.
List<ErrorGuide> searchErrorGuides(String query) {
  final q = query.trim().toLowerCase();
  if (q.isEmpty) return kErrorGuides;

  final pasted = query
      .split('\n')
      .map(_normalize)
      .where(
        // Trop court pour être un message : évite de tout faire correspondre.
        (line) => line.length >= 12,
      );
  return kErrorGuides.where((guide) {
    final message = _normalize(guide.message);
    return guide.message.toLowerCase().contains(q) ||
        guide.translation.toLowerCase().contains(q) ||
        guide.cause.toLowerCase().contains(q) ||
        guide.keywords.any((k) => k.toLowerCase().contains(q)) ||
        pasted.any((line) => line.contains(message));
  }).toList();
}

String _normalize(String message) => message
    .toLowerCase()
    .replaceFirst(RegExp(r'^.*?:\s*(error|warning|erreur):\s*'), '')
    .replaceAll(RegExp(r"'[^']*'"), "''")
    .replaceAll(RegExp(r'\s+'), ' ')
    .trim();
