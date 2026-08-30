import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:cobol_retro_academy/app/app_state.dart';
import 'package:cobol_retro_academy/app/theme/app_theme.dart';
import 'package:cobol_retro_academy/data/local/storage_service.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
  });

  Future<AppState> createState() async {
    final state = AppState(StorageService());
    await state.init();
    return state;
  }

  group('AppState', () {
    test('init charge les valeurs par défaut', () async {
      final state = await createState();
      expect(state.initialized, isTrue);
      expect(state.theme, RetroTheme.crtGreen);
      expect(state.completedLessons, isEmpty);
      expect(state.favorites, isEmpty);
    });

    test('compléter une leçon puis réinitialiser', () async {
      final state = await createState();
      await state.completeLesson('level0.lesson1');
      expect(state.completedLessons, contains('level0.lesson1'));
      await state.resetProgress();
      expect(state.completedLessons, isEmpty);
    });

    test('le thème persiste', () async {
      final state = await createState();
      await state.setTheme(RetroTheme.amber);
      expect(state.theme, RetroTheme.amber);
    });

    test('sauvegarder et supprimer un code', () async {
      final state = await createState();
      await state.saveCode(name: 'demo.cob', code: 'IDENTIFICATION DIVISION.');
      expect(state.savedCodes.length, 1);
      final id = state.savedCodes.first.id;
      await state.deleteSavedCode(id);
      expect(state.savedCodes, isEmpty);
    });

    test('le texte de l’éditeur se met à jour', () async {
      final state = await createState();
      await state.updateLabEditorText('PROCEDURE DIVISION.');
      expect(state.labEditorText, 'PROCEDURE DIVISION.');
    });
  });
}
