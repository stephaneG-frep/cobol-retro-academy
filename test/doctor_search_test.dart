import 'package:flutter_test/flutter_test.dart';

import 'package:cobol_retro_academy/features/doctor/error_search.dart';

void main() {
  List<String> ids(String query) =>
      searchErrorGuides(query).map((g) => g.id).toList();

  test('retrouve la fiche depuis un message collé du terminal', () {
    expect(ids("hello.cob:1: error: invalid indicator 'F' at column 7"), [
      'err15',
    ]);
    expect(ids("hello.cob:2: error: invalid indicator 'M' at column 7"), [
      'err15',
    ]);
    expect(ids("paie.cob:12: error: 'TOTAL' is not defined"), contains('err5'));
    expect(ids('a.cob:3: error: PROGRAM-ID header missing'), contains('err2'));
  });

  test('cherche aussi par mot-clé et ignore les textes inconnus', () {
    expect(ids('guillemet'), contains('err7'));
    expect(ids('un message totalement inconnu'), isEmpty);
  });
}
