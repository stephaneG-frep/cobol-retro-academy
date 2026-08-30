/// Export non supporté (plateforme inconnue).
class CodeExporter {
  CodeExporter._();

  static Future<String?> exportCob(String fileName, String content) async =>
      null;

  static String get exportHint =>
      "L'export n'est pas disponible sur cette plateforme.";
}
