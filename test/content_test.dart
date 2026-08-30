import 'package:flutter_test/flutter_test.dart';

import 'package:cobol_retro_academy/data/content/content_catalog.dart';

void main() {
  group('Niveaux et leçons', () {
    test('il y a 14 niveaux (0 à 13) pour 74 leçons', () {
      expect(allLevels.length, 14);
      expect(allLevels.first.number, 0);
      expect(allLevels.last.number, 13);
      expect(allLessons.length, 74);
    });

    test('les identifiants de leçons sont uniques', () {
      final ids = allLessons.map((l) => l.id).toList();
      expect(ids.toSet().length, ids.length);
    });

    test('chaque leçon a un contenu essentiel non vide', () {
      for (final lesson in allLessons) {
        expect(lesson.title.trim(), isNotEmpty, reason: lesson.id);
        expect(lesson.summary.trim(), isNotEmpty, reason: lesson.id);
        expect(lesson.explanation.trim(), isNotEmpty, reason: lesson.id);
      }
    });

    test('le niveau 0 est en mode « découverte »', () {
      final level0 = allLevels.first;
      expect(level0.lessons, isNotEmpty);
      expect(level0.lessons.first.id, 'level0.lesson1');
    });

    test('les niveaux 1 à 4 contiennent 22 leçons', () {
      final count = allLevels
          .where((l) => l.number >= 1 && l.number <= 4)
          .fold<int>(0, (acc, l) => acc + l.lessons.length);
      expect(count, 22);
    });
  });

  group('Exercices', () {
    test('il y a 50 exercices sur les niveaux 1 à 10', () {
      expect(kExercises.length, 50);
      for (final e in kExercises) {
        expect(e.level, inInclusiveRange(1, 10), reason: e.id);
      }
    });

    test('les identifiants d’exercices sont uniques', () {
      final ids = kExercises.map((e) => e.id).toList();
      expect(ids.toSet().length, ids.length);
    });

    test('chaque exercice a un objectif, une consigne et des indices', () {
      for (final e in kExercises) {
        expect(e.objective.trim(), isNotEmpty, reason: e.id);
        expect(e.instructions.trim(), isNotEmpty, reason: e.id);
        expect(e.hints, isNotEmpty, reason: e.id);
        expect(e.solution, isNotNull, reason: e.id);
      }
    });
  });

  group('Projets', () {
    test('il y a 11 mini-projets', () {
      expect(kProjects.length, 11);
    });

    test('chaque projet a des étapes et des compétences', () {
      for (final p in kProjects) {
        expect(p.steps, isNotEmpty, reason: p.id);
        expect(p.skills, isNotEmpty, reason: p.id);
        expect(p.solution, isNotNull, reason: p.id);
      }
    });
  });

  group('Références', () {
    test(
      'l’aide-mémoire, le glossaire et les fiches d’erreur sont fournis',
      () {
        expect(kCheatItems.length, greaterThan(30));
        expect(kGlossary.length, greaterThan(20));
        expect(kErrorGuides.length, greaterThanOrEqualTo(10));
        expect(kHistoryEvents.length, greaterThanOrEqualTo(10));
      },
    );
  });

  group('Installation', () {
    test('les guides Windows, Linux et macOS existent', () {
      final ids = kInstallGuides.map((g) => g.id).toSet();
      expect(ids, contains('windows'));
      expect(ids, contains('linux'));
      expect(ids, contains('macos'));
    });

    test('chaque guide a des étapes', () {
      for (final guide in kInstallGuides) {
        expect(guide.steps, isNotEmpty, reason: guide.id);
      }
    });
  });

  group('Recherche', () {
    test('le catalogue indexe tous les contenus', () {
      final items = allSearchableItems;
      expect(items, isNotEmpty);
      final types = items.map((i) => i.type).toSet();
      expect(types, containsAll(<String>['leçon', 'exercice', 'projet']));
    });
  });
}
