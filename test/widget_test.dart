import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:cobol_retro_academy/app/app.dart';
import 'package:cobol_retro_academy/app/app_state.dart';
import 'package:cobol_retro_academy/data/local/storage_service.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
  });

  testWidgets('démarrage : boot screen puis tableau de bord', (tester) async {
    final appState = AppState(StorageService());
    await appState.init();

    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: appState,
        child: const CobolRetroAcademyApp(),
      ),
    );

    // L'écran de boot affiche des lignes de terminal.
    expect(find.textContaining('COBOL'), findsWidgets);

    // Laisse défiler les lignes de boot.
    await tester.pump(const Duration(milliseconds: 420 * 6));
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();

    // Le tableau de bord est affiché.
    expect(find.text('Accueil'), findsWidgets);
  });

  testWidgets('navigation vers les paramètres depuis l’accueil', (
    tester,
  ) async {
    final appState = AppState(StorageService());
    await appState.init();

    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: appState,
        child: const CobolRetroAcademyApp(),
      ),
    );
    await tester.pump(const Duration(milliseconds: 420 * 6));
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.settings_outlined));
    await tester.pumpAndSettle();

    expect(find.text('Paramètres'), findsWidgets);
  });

  testWidgets('COBOL Lab : Vérifier / Compiler / Exécuter sans débordement', (
    tester,
  ) async {
    final appState = AppState(StorageService());
    await appState.init();

    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: appState,
        child: const CobolRetroAcademyApp(),
      ),
    );
    await tester.pump(const Duration(milliseconds: 420 * 6));
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();

    // Ouvre le Lab depuis le tableau de bord.
    final labButton = find.text('COBOL Lab');
    await tester.scrollUntilVisible(
      labButton,
      120,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.ensureVisible(labButton);
    await tester.pumpAndSettle();
    await tester.tap(labButton);
    await tester.pumpAndSettle();

    expect(find.text('Vérifier'), findsOneWidget);
    expect(find.text('ÉDITEUR — SOURCE.COB'), findsOneWidget);

    // Vérifier : analyse pédagogique.
    await tester.tap(find.text('Vérifier'));
    await tester.pumpAndSettle();
    expect(find.text('ANALYSE PÉDAGOGIQUE'), findsOneWidget);
    expect(tester.takeException(), isNull);

    // Compiler : commande cobc, aucune erreur de layout.
    await tester.tap(find.text('Compiler'));
    await tester.pumpAndSettle();
    expect(find.text('COMMANDE DE COMPILATION'), findsOneWidget);
    expect(
      find.textContaining('cobc -x -free mon_programme.cob'),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);

    // Exécuter : commande d'exécution.
    await tester.tap(find.text('Exécuter'));
    await tester.pumpAndSettle();
    expect(find.text('COMMANDE D\u2019EXÉCUTION'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
