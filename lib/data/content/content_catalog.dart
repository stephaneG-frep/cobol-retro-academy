import '../../core/models/models.dart';
import 'exercises_content.dart';
import 'install_content.dart';
import 'levels/levels_catalog.dart';
import 'projects_content.dart';
import 'reference_content.dart';

export 'exercises_content.dart';
export 'install_content.dart';
export 'levels/levels_catalog.dart';
export 'projects_content.dart';
export 'reference_content.dart';

/// Toutes les leçons, dans l'ordre des niveaux.
List<Lesson> get allLessons =>
    allLevels.expand((level) => level.lessons).toList(growable: false);

/// Les leçons regroupées par niveau, avec leur progression.
Map<String, Lesson> get lessonsById => <String, Lesson>{
  for (final lesson in allLessons) lesson.id: lesson,
};

/// Retrouve le niveau d'une leçon.
Level? levelOfLesson(String lessonId) {
  for (final level in allLevels) {
    if (lessonId.startsWith('${level.id}.')) return level;
  }
  return null;
}

/// Toutes les entrées indexables pour la recherche.
List<SearchableItem> get allSearchableItems => <SearchableItem>[
  for (final lesson in allLessons)
    SearchableItem(
      id: lesson.id,
      type: 'leçon',
      title: lesson.title,
      body: '${lesson.explanation} ${lesson.summary}',
    ),
  for (final level in allLevels)
    SearchableItem(
      id: 'level-${level.id}',
      type: 'niveau',
      title: '${level.number} — ${level.title}',
      body: level.description,
    ),
  for (final exercise in kExercises)
    SearchableItem(
      id: exercise.id,
      type: 'exercice',
      title: exercise.title,
      body: exercise.instructions,
    ),
  for (final project in kProjects)
    SearchableItem(
      id: project.id,
      type: 'projet',
      title: project.title,
      body: project.description,
    ),
  for (final guide in kInstallGuides)
    SearchableItem(
      id: guide.id,
      type: 'installation',
      title: guide.title,
      body: guide.intro,
    ),
  for (final error in kErrorGuides)
    SearchableItem(
      id: error.id,
      type: 'erreur',
      title: error.message,
      body: '${error.translation} ${error.cause}',
    ),
  for (final entry in kGlossary)
    SearchableItem(
      id: 'glossary-${entry.term}',
      type: 'glossaire',
      title: entry.term,
      body: entry.definition,
    ),
  for (final item in kCheatItems)
    SearchableItem(
      id: 'cheat-${item.category}-${item.title}',
      type: 'aide-mémoire',
      title: item.title,
      body: item.syntax,
    ),
];
