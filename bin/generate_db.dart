// Sprawności: YAML sources (assets/sprawnosci) → the bundled database.
//
//   dart run bin/generate_db.dart build   YAML → assets/sprawnosci.db (+ .version), when its content changed
//   dart run bin/generate_db.dart check   whether the bundled database matches the YAMLs
//
// Run from the sprawnosci_data root. The database file is in git LFS.

import 'dart:io';

import 'package:sqlite3/sqlite3.dart';
// Import individual src files (not the barrel) so this script stays pure-Dart
// and can run under the plain `dart` CLI.
import 'package:sprawnosci_data/src/tooling/sprawnosci_db_file.dart';
import 'package:sprawnosci_data/src/tooling/sprawnosci_yaml.dart';

Future<void> main(List<String> args) async {
  if (args.length != 1 || !const {'build', 'check'}.contains(args.single)) {
    stderr.writeln('Usage: dart run bin/generate_db.dart build | check');
    exit(64);
  }
  try {
    switch (args.single) {
      case 'build':
        await _build();
      case 'check':
        await _check();
    }
  } on StateError catch (e) {
    stderr.writeln(e.message);
    exit(1);
  }
}

String get _dbPath => SprawnosciDbFile.bundled.dbPath;

SprawnosciYaml _read() {
  final yaml = SprawnosciYaml.read('.');
  stdout.writeln('Books: ${[for (final b in yaml.books) b.slug].join(', ')}');
  return yaml;
}

/// Without content changes the database file stays untouched — every write is
/// a new LFS object.
Future<void> _build() async {
  if (!await SprawnosciDbFile.update(_read())) {
    stdout.writeln('$_dbPath is already up-to-date.');
    return;
  }
  _printStats(_dbPath);
}

Future<void> _check() async {
  if (!await SprawnosciDbFile.isUpToDate(_read())) {
    throw StateError(
      '$_dbPath does not match the YAMLs — run: dart run bin/generate_db.dart build',
    );
  }
  stdout.writeln('$_dbPath matches the YAMLs.');
}

void _printStats(String dbPath) {
  final db = sqlite3.open(dbPath, mode: OpenMode.readOnly);
  try {
    int count(String table) =>
        db.select('SELECT COUNT(*) AS c FROM $table').first['c'] as int;
    final sizeKb = (File(dbPath).lengthSync() / 1024).toStringAsFixed(1);
    stdout.writeln('''
Written $dbPath ($sizeKb KB)
Version:   ${SprawnosciDbFile.versionIn(dbPath)}
Books:     ${count('spraw_books')}
Groups:    ${count('spraw_groups')}
Families:  ${count('spraw_families')}
Spraws:    ${count('spraws')}
Tasks:     ${count('spraw_tasks')}
Externals: ${count('spraw_externals')}''');
  } finally {
    db.close();
  }
}
