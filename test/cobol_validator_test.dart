import 'package:flutter_test/flutter_test.dart';

import 'package:cobol_retro_academy/data/content/content_catalog.dart';
import 'package:cobol_retro_academy/features/lab/cobol_validator.dart';

void main() {
  group('CobolValidator', () {
    test('signale un programme vide', () {
      final result = CobolValidator.validate('');
      expect(result.findings, isNotEmpty);
      expect(result.isValid, isFalse);
      expect(result.findings.any((f) => f.severity == 'error'), isTrue);
    });

    test('signale le manque de PROGRAM-ID', () {
      const code =
          'IDENTIFICATION DIVISION.\nPROCEDURE DIVISION.\n'
          '    DISPLAY "Salut".\n    STOP RUN.';
      final result = CobolValidator.validate(code);
      expect(
        result.findings.any((f) => f.message.contains('PROGRAM-ID')),
        isTrue,
      );
    });

    test('signale le manque de STOP RUN', () {
      const code =
          'IDENTIFICATION DIVISION.\nPROGRAM-ID. TEST.\n'
          'PROCEDURE DIVISION.\n    DISPLAY "Salut".';
      final result = CobolValidator.validate(code);
      expect(
        result.findings.any((f) => f.message.contains('STOP RUN')),
        isTrue,
      );
    });

    test('accepte un programme minimal valide', () {
      const code =
          'IDENTIFICATION DIVISION.\n'
          'PROGRAM-ID. BONJOUR.\n'
          'PROCEDURE DIVISION.\n'
          '    DISPLAY "Bonjour le monde !".\n'
          '    STOP RUN.\n'
          'END PROGRAM BONJOUR.';
      final result = CobolValidator.validate(code);
      expect(result.isValid, isTrue);
      expect(result.suggestion, 'cobc -x -free mon_programme.cob');
    });

    test('détecte une instruction sans point final dans PROCEDURE', () {
      const code =
          'IDENTIFICATION DIVISION.\n'
          'PROGRAM-ID. TEST.\n'
          'PROCEDURE DIVISION.\n'
          '    DISPLAY "Salut"';
      final result = CobolValidator.validate(code);
      expect(
        result.findings.any((f) => f.message.contains('point final')),
        isTrue,
      );
    });

    List<String> check(String body) => CobolValidator.validate(
      'IDENTIFICATION DIVISION.\nPROGRAM-ID. TEST.\nDATA DIVISION.\n'
      'WORKING-STORAGE SECTION.\n01 AGE PIC 99.\nPROCEDURE DIVISION.\n'
      '$body\n    STOP RUN.',
    ).findings.map((f) => '${f.severity} ${f.line} ${f.message}').toList();

    test('ne signale rien sur les programmes corrects du catalogue', () {
      final programs = <String, String?>{
        for (final l in allLessons) ...{
          '${l.id} exemple': l.example,
          '${l.id} solution': l.solution,
        },
        for (final e in kExercises) e.id: e.solution,
        for (final p in kProjects) p.id: p.solution,
        for (final g in kErrorGuides) g.id: g.fixedCode,
      };
      var count = 0;
      programs.forEach((name, code) {
        if (code == null || !code.contains('PROGRAM-ID')) return;
        if (!code.contains('PROCEDURE DIVISION')) return;
        count++;
        final findings = CobolValidator.validate(code).findings;
        expect(
          findings.map((f) => '${f.line} ${f.message}'),
          isEmpty,
          reason: name,
        );
      });
      expect(count, greaterThan(180));
    });

    test('accepte DISPLAY d’une variable et les commentaires', () {
      expect(check('    DISPLAY AGE. *> affiche l\'age "brut'), isEmpty);
    });

    test('signale un nom non déclaré, une seule fois', () {
      final findings = check('    DISPLAY AGGE.\n    DISPLAY AGGE.');
      expect(findings, hasLength(1));
      expect(findings.single, startsWith('warning 7 « AGGE »'));
    });

    test('signale un point à l’intérieur d’un IF', () {
      final findings = check('    IF AGE > 18\n    DISPLAY "A".\n    END-IF.');
      expect(findings.single, startsWith('error 9 END-IF sans IF'));
    });

    test('signale une boucle sans END-PERFORM', () {
      final findings = check('    PERFORM UNTIL AGE > 5\n    ADD 1 TO AGE.');
      expect(findings.single, startsWith('error 7 Cette boucle PERFORM'));
    });

    test('signale un guillemet non fermé', () {
      final findings = check('    DISPLAY "Bonjour.');
      expect(findings.single, startsWith('error 7 Guillemet non fermé'));
    });

    test('ne plante pas sur un paragraphe inachevé', () {
      CobolValidator.validate('PROCEDURE DIVISION. FIN');
    });
  });
}
