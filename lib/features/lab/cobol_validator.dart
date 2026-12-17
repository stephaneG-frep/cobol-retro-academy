import '../../core/constants/app_constants.dart';
import '../../core/models/models.dart';
import 'cobol_keywords.dart';

/// Analyseur pédagogique simple pour le COBOL Lab.
///
/// Ce n'est PAS un compilateur COBOL : il repère quelques erreurs évidentes
/// de structure et de syntaxe pour aider l'apprenti programmeur. La
/// compilation réelle se fait sur l'ordinateur avec GnuCOBOL (`cobc`).
///
/// Principe : un programme correct ne doit déclencher aucun constat. En cas
/// de doute, l'analyseur se tait.
class CobolValidator {
  CobolValidator._();

  /// Structures fermées par un mot `END-…`.
  static const _blocks = <String>{'IF', 'EVALUATE', 'PERFORM'};

  /// Analyse le code saisi et retourne le résultat pédagogique.
  static ValidationResult validate(String code) {
    final findings = <ValidationFinding>[];
    void add(String severity, String message, [int? line]) => findings.add(
      ValidationFinding(severity: severity, message: message, line: line),
    );

    final tokens = _tokenize(code, add);

    // --- Structure générale ---
    if (!_has(tokens, const ['IDENTIFICATION', 'DIVISION']) &&
        !_has(tokens, const ['ID', 'DIVISION'])) {
      add(
        'error',
        'Il manque la division IDENTIFICATION DIVISION : '
            'tout programme COBOL commence par elle.',
      );
    }
    if (!_has(tokens, const ['PROGRAM-ID'])) {
      add(
        'error',
        'Il manque le PROGRAM-ID : le programme doit se déclarer '
            'avec PROGRAM-ID. NOM. dans IDENTIFICATION DIVISION.',
      );
    }
    final hasProcedure = _has(tokens, const ['PROCEDURE', 'DIVISION']);
    if (!hasProcedure) {
      add(
        'error',
        'Il manque la division PROCEDURE DIVISION : c\u2019est elle '
            'qui contient les instructions à exécuter.',
      );
    }
    if (hasProcedure &&
        !_has(tokens, const ['STOP', 'RUN']) &&
        !_has(tokens, const ['GOBACK']) &&
        !_has(tokens, const ['EXIT', 'PROGRAM'])) {
      add(
        'warning',
        'Aucun STOP RUN ni GOBACK trouvé : pensez à terminer le '
            'programme proprement.',
      );
    }
    if (tokens.isNotEmpty && !tokens.last.isPeriod) {
      add(
        'error',
        'Il manque le point final après la dernière instruction : '
            'la plupart des versions de GnuCOBOL refusent le programme.',
        tokens.last.line,
      );
    }

    _checkBlocks(tokens, add);
    _checkNames(tokens, add);

    final hasError = findings.any((f) => f.severity == 'error');
    return ValidationResult(
      isValid: !hasError,
      findings: findings,
      suggestion: hasError ? null : AppConstants.compileCommand,
    );
  }

  // --- Découpage en mots ---

  static final _tokenPattern = RegExp(
    r'''"[^"]*"|'[^']*'|["']|[+-]?\d+[.,]\d+|[A-Za-z0-9][A-Za-z0-9_-]*|\.(?=\s|$)''',
  );

  static List<_Token> _tokenize(
    String code,
    void Function(String, String, [int?]) add,
  ) {
    final tokens = <_Token>[];
    final lines = code.split('\n');
    for (var i = 0; i < lines.length; i++) {
      final line = lines[i];
      // Commentaire de ligne : `*` en tête (ou en colonne 7), directive `>>`.
      final trimmed = line.trimLeft();
      if (trimmed.startsWith('*') || trimmed.startsWith('>>')) continue;

      for (final match in _tokenPattern.allMatches(_withoutComment(line))) {
        final text = match.group(0)!;
        if (text == '"' || text == "'") {
          add(
            'error',
            'Guillemet non fermé : une chaîne de caractères doit se terminer '
                'sur la même ligne, par le même guillemet.',
            i + 1,
          );
          break;
        }
        tokens.add(_Token(text.toUpperCase(), i + 1));
      }
    }
    return tokens;
  }

  /// Retire un commentaire `*>` de fin de ligne, hors des guillemets.
  static String _withoutComment(String line) {
    String? quote;
    for (var i = 0; i < line.length; i++) {
      final c = line[i];
      if (quote != null) {
        if (c == quote) quote = null;
      } else if (c == '"' || c == "'") {
        quote = c;
      } else if (line.startsWith('*>', i)) {
        return line.substring(0, i);
      }
    }
    return line;
  }

  static bool _has(List<_Token> tokens, List<String> sequence) {
    for (var i = 0; i + sequence.length <= tokens.length; i++) {
      var found = true;
      for (var j = 0; j < sequence.length && found; j++) {
        found = tokens[i + j].text == sequence[j];
      }
      if (found) return true;
    }
    return false;
  }

  // --- IF / EVALUATE / PERFORM ---

  static void _checkBlocks(
    List<_Token> tokens,
    void Function(String, String, [int?]) add,
  ) {
    final open = <_Token>[];
    for (var i = 0; i < tokens.length; i++) {
      final token = tokens[i];
      final text = token.text;
      if (token.isPeriod) {
        // Un point ferme légalement un IF ou un EVALUATE, pas une boucle.
        for (final block in open.where((b) => b.text == 'PERFORM')) {
          add(
            'error',
            'Cette boucle PERFORM n\u2019est pas fermée par END-PERFORM avant '
                'le point (n\u2019écrivez aucun point à l\u2019intérieur de la '
                'boucle).',
            block.line,
          );
        }
        open.clear();
      } else if (_blocks.contains(text)) {
        if (text != 'PERFORM' || _isInlinePerform(tokens, i)) open.add(token);
      } else if (text.startsWith('END-') &&
          _blocks.contains(text.substring(4))) {
        final name = text.substring(4);
        final index = open.lastIndexWhere((b) => b.text == name);
        if (index >= 0) {
          open.removeRange(index, open.length);
        } else {
          add(
            'error',
            '$text sans $name ouvert : vérifiez qu\u2019aucun point ne '
                'termine le $name trop tôt.',
            token.line,
          );
        }
      }
    }
  }

  /// Vrai pour une boucle contenant ses instructions (`PERFORM UNTIL …`),
  /// faux pour l'appel d'un paragraphe (`PERFORM AFFICHER UNTIL …`).
  static bool _isInlinePerform(List<_Token> tokens, int index) {
    String at(int offset) =>
        index + offset < tokens.length ? tokens[index + offset].text : '';
    const loopWords = {'UNTIL', 'VARYING', 'WITH', 'TEST', 'FOREVER'};
    return loopWords.contains(at(1)) || at(2) == 'TIMES';
  }

  // --- Noms utilisés mais jamais déclarés ---

  static void _checkNames(
    List<_Token> tokens,
    void Function(String, String, [int?]) add,
  ) {
    // Les noms apportés par un copybook ou par SQL/CICS sont invisibles ici.
    if (tokens.any((t) => t.text == 'COPY' || t.text == 'EXEC')) return;

    final declared = _declaredNames(tokens);
    final reported = <String>{};
    var inProcedure = false;
    for (var i = 0; i < tokens.length; i++) {
      final token = tokens[i];
      final text = token.text;
      final next = i + 1 < tokens.length ? tokens[i + 1].text : '';
      if (next == 'DIVISION') inProcedure = text == 'PROCEDURE';
      if (text == 'END' && next == 'PROGRAM') inProcedure = false;
      if (!inProcedure || !token.isWord) continue;
      if (i > 0 && tokens[i - 1].text == 'FUNCTION') continue;
      if (kCobolReservedWords.contains(text) || declared.contains(text)) {
        continue;
      }
      if (reported.add(text)) {
        add(
          'warning',
          '« $text » n\u2019est déclaré nulle part. Vérifiez l\u2019orthographe '
              'ou déclarez-le dans WORKING-STORAGE (exemple : 01 $text PIC '
              'X(20).). Si c\u2019est un texte à afficher, mettez-le entre '
              'guillemets.',
          token.line,
        );
      }
    }
  }

  /// Données, fichiers, index et paragraphes déclarés dans le code.
  static Set<String> _declaredNames(List<_Token> tokens) {
    final names = <String>{};
    var division = '';
    for (var i = 0; i < tokens.length; i++) {
      final token = tokens[i];
      final previous = i > 0 ? tokens[i - 1] : null;
      final next = i + 1 < tokens.length ? tokens[i + 1] : null;
      if (next?.text == 'DIVISION') division = token.text;
      if (!token.isWord || previous == null) continue;

      final startsSentence = i < 2 || tokens[i - 2].isPeriod;
      final isDeclared = switch (division) {
        'DATA' =>
          (startsSentence && RegExp(r'^\d{1,2}$').hasMatch(previous.text)) ||
              const {'FD', 'SD', 'INDEXED', 'BY'}.contains(previous.text),
        'ENVIRONMENT' => true,
        // Un paragraphe : un nom seul entre deux points, ou suivi de SECTION.
        'PROCEDURE' =>
          previous.isPeriod &&
              ((next?.isPeriod ?? false) || next?.text == 'SECTION'),
        _ => false,
      };
      if (isDeclared) names.add(token.text);
    }
    return names;
  }
}

class _Token {
  const _Token(this.text, this.line);

  final String text;
  final int line;

  bool get isPeriod => text == '.';
  bool get isWord => RegExp(r'^[A-Z0-9_-]*[A-Z][A-Z0-9_-]*$').hasMatch(text);
}
