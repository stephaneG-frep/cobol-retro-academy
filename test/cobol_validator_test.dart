import 'package:flutter_test/flutter_test.dart';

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
      expect(result.suggestion, 'cobc -x mon_programme.cob');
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
  });
}
