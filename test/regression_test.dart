import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:cobol_retro_academy/app/app.dart';
import 'package:cobol_retro_academy/app/app_state.dart';
import 'package:cobol_retro_academy/app/routes.dart';
import 'package:cobol_retro_academy/app/theme/app_theme.dart';
import 'package:cobol_retro_academy/core/utils/fenced_text.dart';
import 'package:cobol_retro_academy/core/widgets/retro_widgets.dart';
import 'package:cobol_retro_academy/core/widgets/study_timer.dart';
import 'package:cobol_retro_academy/data/content/content_catalog.dart';
import 'package:cobol_retro_academy/data/local/storage_service.dart';
import 'package:cobol_retro_academy/features/courses/lesson_page.dart';
import 'package:cobol_retro_academy/features/exercises/exercise_page.dart';
import 'package:cobol_retro_academy/features/favorites/favorites_page.dart';
import 'package:cobol_retro_academy/features/home/dashboard_page.dart';
import 'package:cobol_retro_academy/features/lab/lab_page.dart';

Future<AppState> _state([Map<String, Object> prefs = const {}]) async {
  SharedPreferences.setMockInitialValues(prefs);
  final state = AppState(StorageService());
  await state.init();
  return state;
}

Widget _app(AppState state, Widget home) => ChangeNotifierProvider.value(
  value: state,
  child: MaterialApp(
    theme: AppTheme.build(state.theme),
    onGenerateRoute: onGenerateRoute,
    home: home,
  ),
);

void _usePhone(WidgetTester tester) {
  tester.view.physicalSize = const Size(400, 740);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

double _contrast(Color a, Color b) {
  final x = a.computeLuminance() + 0.05;
  final y = b.computeLuminance() + 0.05;
  return x > y ? x / y : y / x;
}

void main() {
  group('Textes des leçons', () {
    test('les blocs ``` sont séparés du texte, indentation gardée', () {
      expect(splitFences('Avant :\n```\n    A.\n\n    B.\n```\nAprès.'), [
        (isCode: false, text: 'Avant :'),
        (isCode: true, text: '    A.\n\n    B.'),
        (isCode: false, text: 'Après.'),
      ]);
      expect(splitFences('Sans code.'), [(isCode: false, text: 'Sans code.')]);
    });

    test('chaque bloc ``` ouvert est refermé', () {
      for (final l in allLessons) {
        for (final text in [
          l.explanation,
          l.syntax,
          l.lineByLine,
          l.exercisePrompt,
          l.solution,
        ]) {
          expect(
            '```'.allMatches(text ?? '').length.isEven,
            true,
            reason: l.id,
          );
        }
      }
    });

    testWidgets('aucune leçon n’affiche de ``` ni de ** bruts', (tester) async {
      tester.view.physicalSize = const Size(400, 12000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final state = await _state();
      for (final lesson in allLessons) {
        await tester.pumpWidget(
          _app(state, LessonPage(key: ValueKey(lesson.id), lesson: lesson)),
        );
        await tester.pump();
        final reveal = find.text('Afficher la solution');
        if (lesson.solution != null) {
          await tester.tap(reveal);
          await tester.pump();
        }
        expect(find.text('RÉSUMÉ'), findsOneWidget, reason: lesson.id);
        for (final t in tester.widgetList<RichText>(find.byType(RichText))) {
          final shown = t.text.toPlainText();
          expect(shown, isNot(contains('`')), reason: lesson.id);
          expect(shown, isNot(contains('**')), reason: lesson.id);
          expect(shown, isNot(contains(r'\n')), reason: lesson.id);
        }
        expect(tester.takeException(), isNull, reason: lesson.id);
      }
    });
  });

  group('Accueil', () {
    for (final scale in [1.0, 2.0]) {
      testWidgets('accès rapide en grille régulière (texte x$scale)', (
        tester,
      ) async {
        _usePhone(tester);
        tester.view.physicalSize = const Size(400, 2000);
        tester.platformDispatcher.textScaleFactorTestValue = scale;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        await tester.pumpWidget(_app(await _state(), const DashboardPage()));
        await tester.pumpAndSettle();

        Rect tile(String label) => tester.getRect(
          find.ancestor(of: find.text(label), matching: find.byType(Card)),
        );
        final lab = tile('COBOL Lab');
        final sheet = tile('Aide-mémoire');
        expect(sheet.top, lab.top);
        expect(sheet.size, lab.size);
        expect(tile('Premier programme').left, lab.left);
        expect(find.text('Commencer'), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('« Continuer » annonce la leçon et l’ouvre', (tester) async {
      _usePhone(tester);
      final state = await _state();
      final lesson = allLessons[3];
      await state.addRecentLesson(lesson.id);
      await tester.pumpWidget(_app(state, const DashboardPage()));
      await tester.pumpAndSettle();
      final button = find.widgetWithText(FilledButton, 'Continuer');
      expect(
        find.descendant(of: button, matching: find.text(lesson.title)),
        findsOneWidget,
      );
      await tester.tap(button);
      await tester.pumpAndSettle();
      expect(find.byType(LessonPage), findsOneWidget);
    });
  });

  group('Favoris', () {
    testWidgets('une leçon mise en favori apparaît puis se retire', (
      tester,
    ) async {
      final state = await _state();
      final lesson = allLessons.first;
      await tester.pumpWidget(_app(state, LessonPage(lesson: lesson)));
      await tester.tap(find.byTooltip('Ajouter aux favoris'));
      await tester.pump();

      await tester.pumpWidget(_app(state, const FavoritesPage()));
      await tester.pumpAndSettle();
      expect(find.text(lesson.title), findsOneWidget);

      await tester.tap(find.byTooltip('Retirer des favoris'));
      await tester.pump();
      expect(find.text(lesson.title), findsNothing);
      expect(state.favorites, isEmpty);
    });

    test(
      'les favoris enregistrés par l’ancienne version sont repris',
      () async {
        final state = await _state({
          'progress.favorites': <String>['lesson:level0.lesson1', 'ex1'],
        });
        expect(state.favorites, {'level0.lesson1', 'ex1'});
      },
    );
  });

  group('COBOL Lab', () {
    testWidgets('coller sans avoir cliqué dans l’éditeur', (tester) async {
      final state = await _state();
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (call) async => call.method == 'Clipboard.getData'
            ? <String, Object?>{'text': '*> COLLÉ'}
            : null,
      );
      await tester.pumpWidget(_app(state, const LabPage()));
      await tester.tap(find.byTooltip('Coller'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(state.labEditorText, endsWith('*> COLLÉ'));
    });

    testWidgets('la liste des codes sauvegardés défile', (tester) async {
      _usePhone(tester);
      final state = await _state();
      for (var i = 0; i < 15; i++) {
        await state.saveCode(name: 'programme$i.cob', code: '*> $i');
      }
      await tester.pumpWidget(_app(state, const LabPage()));
      await tester.tap(find.text('Exemple'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await tester.ensureVisible(find.text('programme14.cob'));
    });

    for (final tooltip in ['Effacer', 'Réinitialiser']) {
      testWidgets('« $tooltip » demande confirmation', (tester) async {
        final state = await _state();
        await state.updateLabEditorText('*> MON TRAVAIL');
        await tester.pumpWidget(_app(state, const LabPage()));

        await tester.tap(find.byTooltip(tooltip));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Garder mon code'));
        await tester.pumpAndSettle();
        expect(state.labEditorText, '*> MON TRAVAIL');

        await tester.tap(find.byTooltip(tooltip));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Remplacer'));
        await tester.pumpAndSettle();
        expect(state.labEditorText, isNot('*> MON TRAVAIL'));
      });
    }

    testWidgets('ouvrir un exercice n’écrase pas le code en cours', (
      tester,
    ) async {
      final state = await _state();
      await state.updateLabEditorText('*> MON TRAVAIL');
      final exercise = kExercises.firstWhere((e) => e.starterCode != null);
      await tester.pumpWidget(_app(state, ExercisePage(exercise: exercise)));
      final button = find.text('Ouvrir dans le COBOL Lab');
      await tester.scrollUntilVisible(
        button,
        100,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(button);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Garder mon code'));
      await tester.pumpAndSettle();
      expect(state.labEditorText, '*> MON TRAVAIL');
      expect(find.byType(LabPage), findsNothing);

      await tester.tap(button);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Remplacer'));
      await tester.pumpAndSettle();
      expect(state.labEditorText, exercise.starterCode);
      expect(find.byType(LabPage), findsOneWidget);
    });

    test('pas de confirmation quand rien ne serait perdu', () async {
      final state = await _state();
      expect(state.hasUnsavedLabWork, isFalse);
      await state.loadLabCode('*> EXEMPLE');
      expect(state.hasUnsavedLabWork, isFalse);
      await state.updateLabEditorText('*> EXEMPLE MODIFIÉ');
      expect(state.hasUnsavedLabWork, isTrue);
      await state.saveCode(name: 'a.cob', code: '*> EXEMPLE MODIFIÉ');
      expect(state.hasUnsavedLabWork, isFalse);
    });
  });

  group('Temps d’apprentissage', () {
    testWidgets('compté sur une leçon visible, pas quand elle est recouverte', (
      tester,
    ) async {
      final state = await _state();
      await tester.pumpWidget(
        _app(state, LessonPage(lesson: allLessons.first)),
      );
      await tester.pump(StudyTimer.interval);
      final perTick = StudyTimer.interval.inSeconds;
      expect(state.learningSeconds, perTick);

      tester
          .state<NavigatorState>(find.byType(Navigator))
          .pushNamed(AppRoutes.settings);
      await tester.pumpAndSettle();
      final before = state.learningSeconds;
      await tester.pump(StudyTimer.interval * 2);
      expect(state.learningSeconds, before);
    });
  });

  group('Lisibilité', () {
    for (final theme in RetroTheme.values) {
      test('${theme.label} : le code coloré est lisible', () {
        final data = AppTheme.build(theme);
        for (final keyword in kCobolKeywords) {
          expect(
            _contrast(
              keyword.colorFor(data.brightness),
              data.scaffoldBackgroundColor,
            ),
            greaterThanOrEqualTo(4.5),
            reason: keyword.pattern,
          );
        }
      });

      test('${theme.label} : « Contraste renforcé » améliore le contraste', () {
        double text(ThemeData t) =>
            _contrast(t.colorScheme.onSurface, t.scaffoldBackgroundColor);
        double secondary(ThemeData t) =>
            _contrast(t.colorScheme.tertiary, t.scaffoldBackgroundColor);
        final normal = AppTheme.build(theme);
        final strong = AppTheme.build(theme, highContrast: true);
        expect(text(strong), greaterThan(text(normal)));
        expect(secondary(strong), greaterThan(secondary(normal)));
        expect(secondary(strong), greaterThanOrEqualTo(7));
      });
    }

    testWidgets('le réglage est appliqué par l’application', (tester) async {
      final state = await _state();
      await state.setHighContrast(true);
      await tester.pumpWidget(
        ChangeNotifierProvider.value(
          value: state,
          child: const CobolRetroAcademyApp(),
        ),
      );
      final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
      expect(app.theme!.colorScheme.onSurface, Colors.white);
      await tester.pumpAndSettle(const Duration(seconds: 1));
    });
  });
}
