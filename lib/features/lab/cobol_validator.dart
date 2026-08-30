import '../../core/models/models.dart';

/// Analyseur pédagogique simple pour le COBOL Lab.
///
/// Ce n'est PAS un compilateur COBOL : il repère quelques erreurs évidentes
/// de structure et de syntaxe pour aider l'apprenti programmeur. La
/// compilation réelle se fait sur l'ordinateur avec GnuCOBOL (`cobc`).
class CobolValidator {
  CobolValidator._();

  static const Set<String> _keywords = <String>{
    'IDENTIFICATION',
    'DIVISION',
    'PROGRAM-ID',
    'DATA',
    'PROCEDURE',
    'ENVIRONMENT',
    'WORKING-STORAGE',
    'SECTION',
    'FILE',
    'DISPLAY',
    'ACCEPT',
    'MOVE',
    'STOP',
    'RUN',
    'GOBACK',
    'IF',
    'ELSE',
    'END-IF',
    'THEN',
    'AND',
    'OR',
    'NOT',
    'PERFORM',
    'UNTIL',
    'VARYING',
    'FROM',
    'BY',
    'END-PERFORM',
    'COMPUTE',
    'ADD',
    'SUBTRACT',
    'MULTIPLY',
    'DIVIDE',
    'GIVING',
    'ROUNDED',
    'TO',
    'INTO',
    'REMAINDER',
    'STRING',
    'UNSTRING',
    'INSPECT',
    'TALLYING',
    'REPLACING',
    'DELIMITED',
    'SIZE',
    'OCCURS',
    'REDEFINES',
    'VALUE',
    'PIC',
    'IS',
    'ARE',
    'OPEN',
    'CLOSE',
    'READ',
    'WRITE',
    'REWRITE',
    'AT',
    'END',
    'INPUT',
    'OUTPUT',
    'EXTEND',
    'I-O',
    'INITIALIZE',
    'COPY',
    'CALL',
    'USING',
    'LINKAGE',
    'GO',
    'CONSTANT',
    'PROGRAM',
  };

  /// Analyse le code saisi et retourne le résultat pédagogique.
  static ValidationResult validate(String code) {
    final findings = <ValidationFinding>[];
    final lines = code.split('\n');

    final upper = code.toUpperCase();
    final hasId = upper.contains('IDENTIFICATION DIVISION');
    final hasProgramId = upper.contains('PROGRAM-ID');
    final hasProc = upper.contains('PROCEDURE DIVISION');

    if (!hasId) {
      findings.add(
        const ValidationFinding(
          severity: 'error',
          message:
              'Il manque la division IDENTIFICATION DIVISION : '
              'tout programme COBOL commence par elle.',
        ),
      );
    }
    if (!hasProgramId) {
      findings.add(
        const ValidationFinding(
          severity: 'error',
          message:
              'Il manque le PROGRAM-ID : le programme doit se déclarer '
              'avec PROGRAM-ID. NOM. dans IDENTIFICATION DIVISION.',
        ),
      );
    }
    if (!hasProc) {
      findings.add(
        const ValidationFinding(
          severity: 'error',
          message:
              'Il manque la division PROCEDURE DIVISION : c\u2019est elle '
              'qui contient les instructions à exécuter.',
        ),
      );
    }

    // Vérification de la présence d'un STOP RUN ou GOBACK.
    if (hasProc && !upper.contains('STOP RUN') && !upper.contains('GOBACK')) {
      findings.add(
        const ValidationFinding(
          severity: 'warning',
          message:
              'Aucun STOP RUN ni GOBACK trouvé : pensez à terminer le '
              'programme proprement.',
        ),
      );
    }

    // Dernière ligne sans point final.
    var lastCodeLine = -1;
    for (var i = 0; i < lines.length; i++) {
      final trimmed = lines[i].trim();
      if (trimmed.isEmpty || trimmed.startsWith('*')) continue;
      lastCodeLine = i;
    }
    if (lastCodeLine >= 0) {
      final last = lines[lastCodeLine].trim();
      if (!last.endsWith('.') && !last.startsWith('*')) {
        findings.add(
          ValidationFinding(
            severity: 'warning',
            message:
                'La dernière ligne se termine sans point final : '
                'en COBOL, les instructions se terminent par un point.',
            line: lastCodeLine + 1,
          ),
        );
      }
    }

    // DISPLAY sans guillemets.
    for (var i = 0; i < lines.length; i++) {
      final up = lines[i].toUpperCase();
      if (up.contains('DISPLAY') &&
          !up.contains('"') &&
          !up.contains("'") &&
          !up.trimLeft().startsWith('*')) {
        findings.add(
          ValidationFinding(
            severity: 'warning',
            message:
                'Un DISPLAY attend normalement une chaîne entre '
                'guillemets, par exemple : DISPLAY "Bonjour".',
            line: i + 1,
          ),
        );
      }
    }

    // Variables définies dans WORKING-STORAGE.
    final defined = _collectDefinitions(lines);
    if (hasProc && defined.isNotEmpty) {
      final inProcedure = _linesAfter(lines, 'PROCEDURE DIVISION');
      for (final (index, text) in inProcedure) {
        for (final token in _tokens(text)) {
          if (!_keywords.contains(token) &&
              !defined.contains(token) &&
              _looksLikeIdentifier(token)) {
            findings.add(
              ValidationFinding(
                severity: 'info',
                message:
                    'Identifiant « $token » : vérifiez qu\u2019il est bien '
                    'défini dans WORKING-STORAGE (exemple : 01 $token PIC X(20)).',
                line: index,
              ),
            );
          }
        }
      }
    }

    // IF sans END-IF (structure de bloc).
    final ifCount = _countKeyword(upper, 'IF ');
    final endIfCount = _countKeyword(upper, 'END-IF');
    if (ifCount > 0 && ifCount > endIfCount) {
      findings.add(
        const ValidationFinding(
          severity: 'warning',
          message:
              'Il y a plus de IF que de END-IF : chaque IF devrait se '
              'terminer par END-IF (ou bien être suivi d\u2019un point final '
              'pour un IF simple).',
        ),
      );
    }

    // PERFORM en ligne sans END-PERFORM.
    if (_countKeyword(upper, 'PERFORM') > 0 &&
        _countKeyword(upper, 'END-PERFORM') == 0 &&
        _countKeyword(upper, 'PERFORM') > 1) {
      findings.add(
        const ValidationFinding(
          severity: 'info',
          message:
              'Un PERFORM en ligne (PERFORM UNTIL … ) se termine '
              'normalement par END-PERFORM.',
        ),
      );
    }

    // Pas de point final nulle part dans PROCEDURE.
    final procedureHasPeriod = inProcedureLines(lines)
        .where((t) => t.$2.trim().endsWith('.'))
        .isNotEmpty;
    if (hasProc && !procedureHasPeriod) {
      findings.add(
        const ValidationFinding(
          severity: 'error',
          message:
              'Aucun point final trouvé dans PROCEDURE DIVISION : '
              'les instructions COBOL se terminent par un point.',
        ),
      );
    }

    final hasError = findings.any((f) => f.severity == 'error');
    return ValidationResult(
      isValid: !hasError,
      findings: findings,
      suggestion: hasError ? null : 'cobc -x mon_programme.cob',
    );
  }

  /// Retourne les lignes à partir de celle contenant [marker].
  static List<(int, String)> _linesAfter(List<String> lines, String marker) {
    var started = false;
    final result = <(int, String)>[];
    for (var i = 0; i < lines.length; i++) {
      if (lines[i].toUpperCase().contains(marker)) {
        started = true;
        continue;
      }
      if (started) result.add((i + 1, lines[i]));
    }
    return result;
  }

  static List<(int, String)> inProcedureLines(List<String> lines) {
    return _linesAfter(lines, 'PROCEDURE DIVISION');
  }

  /// Collecte les noms de variables définis entre WORKING-STORAGE et
  /// PROCEDURE DIVISION.
  static Set<String> _collectDefinitions(List<String> lines) {
    final names = <String>{};
    var inWorkingStorage = false;
    for (final line in lines) {
      final up = line.toUpperCase();
      if (up.contains('WORKING-STORAGE SECTION')) {
        inWorkingStorage = true;
        continue;
      }
      if (up.contains('PROCEDURE DIVISION')) {
        break;
      }
      if (!inWorkingStorage) continue;
      final trimmed = line.trim();
      if (trimmed.isEmpty || trimmed.startsWith('*')) continue;
      // Une définition commence par un niveau (01, 05, 10, ...).
      final match = RegExp(r'^\s*(0\d|[0-9]{1,2})\s+([A-Za-z0-9\-]+)')
          .firstMatch(line);
      if (match != null) {
        names.add(match.group(2)!.toUpperCase());
      }
    }
    return names;
  }

  static List<String> _tokens(String text) {
    final cleaned = text
        .replaceAll(RegExp(r'".*?"'), ' ')
        .replaceAll(RegExp(r"'.*?'"), ' ');
    return RegExp(r'[A-Za-z][A-Za-z0-9\-]*')
        .allMatches(cleaned.toUpperCase())
        .map((m) => m.group(0)!)
        .toList();
  }

  static bool _looksLikeIdentifier(String token) {
    if (token.length < 2) return false;
    if (RegExp(r'^\d').hasMatch(token)) return false;
    const common = <String>{
      'DIVISION',
      'SECTION',
      'PROGRAM',
      'IDENTIFICATION',
      'PROCEDURE',
      'WORKING',
      'STORAGE',
      'ENVIRONMENT',
      'PIC',
      'VALUE',
      'FILLER',
    };
    return !common.contains(token);
  }

  static int _countKeyword(String upperText, String keyword) {
    return RegExp(keyword).allMatches(upperText).length;
  }
}
