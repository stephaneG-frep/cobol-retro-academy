import 'package:flutter/material.dart';

import '../core/models/models.dart';
import '../features/cheatsheet/cheatsheet_page.dart';
import '../features/courses/lesson_page.dart';
import '../features/doctor/doctor_page.dart';
import '../features/doctor/error_page.dart';
import '../features/exercises/exercise_page.dart';
import '../features/exercises/exercises_page.dart';
import '../features/favorites/favorites_page.dart';
import '../features/glossary/glossary_page.dart';
import '../features/help/help_page.dart';
import '../features/install/install_page.dart';
import '../features/install/os_guide_page.dart';
import '../features/install/troubleshooting_page.dart';
import '../features/lab/lab_page.dart';
import '../features/projects/project_page.dart';
import '../features/search/search_page.dart';
import '../features/settings/settings_page.dart';

/// Noms des routes de l'application.
class AppRoutes {
  AppRoutes._();

  static const String install = '/install';
  static const String installGuide = '/install/guide';
  static const String troubleshooting = '/install/troubleshooting';
  static const String lab = '/lab';
  static const String search = '/search';
  static const String glossary = '/glossary';
  static const String cheatsheet = '/cheatsheet';
  static const String doctor = '/doctor';
  static const String doctorError = '/doctor/error';
  static const String lesson = '/lesson';
  static const String exercise = '/exercise';
  static const String project = '/project';
  static const String exercises = '/exercises';
  static const String favorites = '/favorites';
  static const String settings = '/settings';
  static const String help = '/help';
}

/// Constructeur de routes nommées.
Route<dynamic> onGenerateRoute(RouteSettings settings) {
  switch (settings.name) {
    case AppRoutes.install:
      return _page(const InstallPage());
    case AppRoutes.installGuide:
      return _page(OsGuidePage(guide: settings.arguments as InstallGuide));
    case AppRoutes.troubleshooting:
      return _page(const TroubleshootingPage());
    case AppRoutes.lab:
      return _page(const LabPage());
    case AppRoutes.search:
      return _page(const SearchPage());
    case AppRoutes.glossary:
      return _page(const GlossaryPage());
    case AppRoutes.cheatsheet:
      return _page(const CheatSheetPage());
    case AppRoutes.doctor:
      return _page(const DoctorPage());
    case AppRoutes.doctorError:
      return _page(ErrorPage(guide: settings.arguments as ErrorGuide));
    case AppRoutes.lesson:
      return _page(LessonPage(lesson: settings.arguments as Lesson));
    case AppRoutes.exercise:
      return _page(ExercisePage(exercise: settings.arguments as Exercise));
    case AppRoutes.project:
      return _page(ProjectPage(project: settings.arguments as Project));
    case AppRoutes.exercises:
      return _page(const ExercisesPage());
    case AppRoutes.favorites:
      return _page(const FavoritesPage());
    case AppRoutes.settings:
      return _page(const SettingsPage());
    case AppRoutes.help:
      return _page(const HelpPage());
    default:
      throw StateError('Route inconnue : ${settings.name}');
  }
}

Route<dynamic> _page(Widget page) {
  return MaterialPageRoute<dynamic>(builder: (_) => page);
}
