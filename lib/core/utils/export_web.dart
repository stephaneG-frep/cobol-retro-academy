import 'dart:js_interop';

import 'package:web/web.dart' as web;

/// Export d'un fichier `.cob` sur le web : téléchargement via un Blob.
class CodeExporter {
  CodeExporter._();

  static Future<String?> exportCob(String fileName, String content) async {
    try {
      final parts = JSArray<web.BlobPart>()..add(content.toJS);
      final blob = web.Blob(parts, web.BlobPropertyBag(type: 'text/plain'));
      final url = web.URL.createObjectURL(blob);
      final anchor = web.HTMLAnchorElement()
        ..href = url
        ..download = fileName;
      anchor.click();
      web.URL.revokeObjectURL(url);
      return fileName;
    } catch (_) {
      return null;
    }
  }

  static String get exportHint =>
      'Le fichier .cob a été téléchargé par votre navigateur.';
}
