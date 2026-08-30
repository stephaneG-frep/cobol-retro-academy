/// Facade d'export de fichiers `.cob`.
///
/// - Sur Android/iOS/desktop : enregistre le fichier dans le dossier
///   Téléchargements (ou Documents selon la plateforme).
/// - Sur le web : déclenche le téléchargement via un Blob.
library;

export 'export_stub.dart'
    if (dart.library.io) 'export_io.dart'
    if (dart.library.js_interop) 'export_web.dart';
