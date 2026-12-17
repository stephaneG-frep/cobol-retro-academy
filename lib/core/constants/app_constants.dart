/// Constantes globales de l'application COBOL Retro Academy.
class AppConstants {
  AppConstants._();

  static const String appName = 'COBOL Retro Academy';
  static const String appVersion = '1.0.0';
  static const String tagline =
      'Apprenez le COBOL de zéro à expert, style mainframe.';

  static const String bootLine1 = 'BOOTING COBOL RETRO ACADEMY...';
  static const String bootLine2 = 'MAINFRAME ONLINE';
  static const String bootLine3 = 'LOADING COURSE DATABASE...';
  static const String bootLine4 = 'COMPILER TRAINING SYSTEM READY';
  static const String bootLine5 = 'WELCOME, PROGRAMMER.';

  static const String defaultCode = '''IDENTIFICATION DIVISION.
PROGRAM-ID. HELLO.

PROCEDURE DIVISION.
    DISPLAY "Bonjour COBOL !".
    STOP RUN.''';

  static const String compileCommand = 'cobc -x -free mon_programme.cob';
  static const String versionCommand = 'cobc -V';

  /// Chemin de navigation pour l'export d'un fichier .cob.
  static const String defaultExportName = 'mon_programme.cob';

  /// Noms des clés de stockage local.
  static const String prefsKeyTheme = 'settings.theme';
  static const String prefsKeyTextScale = 'settings.text_scale';
  static const String prefsKeyHighContrast = 'settings.high_contrast';
  static const String prefsKeyCompletedLessons = 'progress.completed_lessons';
  static const String prefsKeyCompletedExercises =
      'progress.completed_exercises';
  static const String prefsKeyCompletedProjects = 'progress.completed_projects';
  static const String prefsKeyFavorites = 'progress.favorites';
  static const String prefsKeyRecentLessons = 'progress.recent_lessons';
  static const String prefsKeyLearningSeconds = 'progress.learning_seconds';
  static const String prefsKeySavedCode = 'lab.saved_code';
  static const String prefsKeyLabEditorText = 'lab.editor_text';
  static const String prefsKeyUserName = 'progress.user_name';
  static const String prefsKeyInitialized = 'app.initialized';
}
