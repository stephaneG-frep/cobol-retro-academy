import 'dart:convert';
import 'dart:io' as io;

import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

/// Export d'un fichier `.cob` sur les plateformes de bureau et mobiles.
class CodeExporter {
  CodeExporter._();

  /// Sur Android/iOS, ouvre la feuille de partage ; sur les plateformes de
  /// bureau, enregistre le fichier dans le dossier Téléchargements.
  static Future<String?> exportCob(String fileName, String content) async {
    try {
      if (io.Platform.isAndroid || io.Platform.isIOS) {
        final result = await SharePlus.instance.share(
          ShareParams(
            files: <XFile>[
              XFile.fromData(
                utf8.encode(content),
                mimeType: 'text/plain',
                name: fileName,
              ),
            ],
            subject: fileName,
          ),
        );
        if (result.status == ShareResultStatus.success ||
            result.status == ShareResultStatus.dismissed) {
          return fileName;
        }
        return null;
      }
      final io.Directory base =
          await getDownloadsDirectory() ??
          await getApplicationDocumentsDirectory();
      final file = io.File('${base.path}/$fileName');
      await file.writeAsString(content);
      return file.path;
    } catch (_) {
      return null;
    }
  }

  /// Chemin d'export affiché dans l'interface.
  static String get exportHint =>
      'Le fichier .cob est enregistré dans votre dossier Téléchargements '
      'ou proposé via la feuille de partage de votre appareil.';
}
