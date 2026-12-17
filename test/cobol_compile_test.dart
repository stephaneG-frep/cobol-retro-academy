// Compile réellement, avec GnuCOBOL, tous les programmes de l'application.
//
// - `cobc` est cherché dans le PATH (ou via la variable COBC).
// - Sans compilateur, ces tests sont ignorés, sauf si REQUIRE_COBC=1
//   (c'est le cas en intégration continue) : ils échouent alors.
@Timeout(Duration(minutes: 10))
library;

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'package:cobol_retro_academy/data/content/content_catalog.dart';

final String _cobc = Platform.environment['COBC'] ?? 'cobc';

/// Exemples qui ne peuvent pas être compilés par GnuCOBOL seul.
const _notCompilable = <String>{
  'level12.lesson6 exemple', // SQL embarqué : précompilateur DB2 requis.
};

/// Exemples dont le « résultat attendu » ne décrit pas leur affichage.
const _outputNotComparable = <String>{
  'level0.lesson4 exemple', // Décrit la sortie de `cobc -V`.
};

/// Les copybooks sont écrits à la suite du programme, sous ce titre.
final _copybookTitle = RegExp(r'\*> ===== Fichier (\S+\.cpy).*=====\n');

void main() {
  final available = _cobcAvailable();
  if (!available && Platform.environment['REQUIRE_COBC'] == '1') {
    test('GnuCOBOL est installé', () => fail('« $_cobc » est introuvable.'));
    return;
  }
  final skip = available ? false : 'GnuCOBOL (cobc) n’est pas installé.';

  late Directory dir;
  setUp(() => dir = Directory.systemTemp.createTempSync('cobol_academy_'));
  tearDown(() => dir.deleteSync(recursive: true));

  test('tous les programmes des leçons, exercices et projets compilent', () {
    final failures = <String>[];
    var count = 0;
    _programs().forEach((name, code) {
      if (_notCompilable.contains(name)) return;
      count++;
      final result = _compile(dir, code);
      if (result.exitCode != 0) failures.add('$name\n${result.stderr}');
    });
    expect(count, greaterThan(200));
    expect(failures, isEmpty, reason: failures.join('\n'));
  }, skip: skip);

  test('les exemples affichent le résultat annoncé', () {
    final failures = <String>[];
    var count = 0;
    for (final lesson in allLessons) {
      final name = '${lesson.id} exemple';
      final code = lesson.example;
      final expected = lesson.expectedOutput;
      if (code == null ||
          expected == null ||
          !_isProgram(code) ||
          _notCompilable.contains(name) ||
          _outputNotComparable.contains(name) ||
          // Saisie au clavier ou fichier à préparer.
          code.contains('ACCEPT') ||
          code.contains('OPEN INPUT') ||
          // Sous-programme : il n'a rien à afficher seul.
          !code.contains('STOP RUN')) {
        continue;
      }
      count++;
      for (final file in _textFiles(dir)) {
        file.deleteSync();
      }
      _compile(dir, code);
      final run = Process.runSync(
        '${dir.path}/programme',
        const [],
        workingDirectory: dir.path,
      );
      final output = _trimLines(run.stdout as String);
      // Un texte entre accents graves est affiché, ou écrit dans un fichier.
      final written = [
        output,
        for (final f in _textFiles(dir)) f.readAsStringSync(),
      ].join('\n');
      final matches = expected.contains('`')
          ? RegExp('`([^`]+)`')
                .allMatches(expected)
                .every((m) => written.contains(m.group(1)!))
          : output == _trimLines(expected.split('\n(').first);
      if (!matches) {
        failures.add('$name\n  attendu : $expected\n  obtenu : $output');
      }
    }
    expect(count, greaterThan(40));
    expect(failures, isEmpty, reason: failures.join('\n'));
  }, skip: skip);

  group('COBOL Doctor', () {
    for (final guide in kErrorGuides) {
      test('${guide.id} : le message est bien celui du compilateur', () {
        final isFormat = guide.message.startsWith('invalid indicator');
        final isRuntime = guide.message.contains('not numeric');

        final bad = _compile(
          dir,
          guide.badCode,
          // Format fixe explicite : la 3.2 détecte sinon le format libre.
          format: isFormat ? '-fixed' : '-free',
          debug: isRuntime,
        );
        if (isRuntime) {
          expect(bad.exitCode, 0, reason: '${bad.stderr}');
          final run = Process.runSync('${dir.path}/programme', const []);
          expect(run.stderr, contains(guide.message));
        } else if (bad.exitCode == 0 &&
            '${bad.stderr}'.contains('optional period used')) {
          // GnuCOBOL 3.2 tolère l'oubli du dernier point (fiche err1).
          expect(guide.id, 'err1');
        } else {
          expect(bad.exitCode, isNot(0), reason: 'le code erroné compile');
          expect(bad.stderr, contains(guide.message));
        }

        final fixed = _compile(
          dir,
          guide.fixedCode,
          format: isFormat ? null : '-free',
        );
        expect(fixed.exitCode, 0, reason: '${fixed.stderr}');
      }, skip: skip);
    }
  });
}

List<File> _textFiles(Directory dir) => dir
    .listSync()
    .whereType<File>()
    .where((f) => f.path.endsWith('.txt'))
    .toList();

bool _cobcAvailable() {
  try {
    return Process.runSync(_cobc, const ['-V']).exitCode == 0;
  } on ProcessException {
    return false;
  }
}

bool _isProgram(String code) =>
    code.contains('PROGRAM-ID') && code.contains('PROCEDURE DIVISION');

Map<String, String> _programs() {
  final all = <String, String?>{
    for (final l in allLessons) ...{
      '${l.id} exemple': l.example,
      '${l.id} solution': l.solution,
    },
    for (final e in kExercises) ...{
      '${e.id} départ': e.starterCode,
      '${e.id} solution': e.solution,
    },
    for (final p in kProjects) ...{
      // Le copybook est à créer par l'élève : on prend celui de la solution.
      '${p.id} départ': '${p.starterCode}\n${_copybooksOf(p.solution)}',
      '${p.id} solution': p.solution,
    },
    for (final g in kInstallGuides)
      for (final s in g.steps) '${g.id} ${s.title}': s.code,
  };
  return {
    for (final entry in all.entries)
      if (entry.value != null && _isProgram(entry.value!))
        entry.key: entry.value!,
  };
}

String _copybooksOf(String? code) {
  final start = code?.indexOf(_copybookTitle) ?? -1;
  return start < 0 ? '' : code!.substring(start);
}

/// Compile comme l'application l'enseigne : `cobc -x -free programme.cob`.
/// Un sous-programme (USING sans appelant) est compilé en module (`-m`).
ProcessResult _compile(
  Directory dir,
  String code, {
  String? format = '-free',
  bool debug = false,
}) {
  final parts = code.split(_copybookTitle);
  final names = _copybookTitle.allMatches(code).map((m) => m.group(1)!);
  for (final (i, name) in names.indexed) {
    File('${dir.path}/$name').writeAsStringSync('${parts[i + 1]}\n');
  }
  File('${dir.path}/programme.cob').writeAsStringSync('${parts.first}\n');

  final firstProcedure = RegExp(r'PROCEDURE DIVISION( USING)?')
      .firstMatch(code);
  final isModule = firstProcedure?.group(1) != null;
  return Process.runSync(_cobc, [
    isModule ? '-m' : '-x',
    ?format,
    if (debug) '-debug',
    'programme.cob',
  ], workingDirectory: dir.path);
}

String _trimLines(String text) =>
    text.split('\n').map((l) => l.trimRight()).join('\n').trim();
