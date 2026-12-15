// Sprawności: YAML sources (assets/sprawnosci) → the bundled database.
//
//   dart run bin/generate_db.dart [build] [--force]  YAML → assets/sprawnosci.db (+ .version), when its content changed
//   dart run bin/generate_db.dart check              whether the bundled database matches the YAMLs
//
// Run from the sprawnosci_data root. The database file is in git LFS.

import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:sqlite3/sqlite3.dart';
// Import individual src files (not the barrel) so this script stays pure-Dart
// and can run under the plain `dart` CLI.
import 'package:sprawnosci_data/src/tooling/sprawnosci_db_file.dart';
import 'package:sprawnosci_data/src/tooling/sprawnosci_yaml.dart';

const _sprawRootPath = 'assets/sprawnosci';
const _commonDirName = 'common';
const _dataFileName = '_data.yaml';

Future<void> main(List<String> args) async {
  final force = args.contains('--force');
  final commands = args.where((a) => !a.startsWith('--')).toList();
  final command = commands.isEmpty ? 'build' : commands.single;
  if (command != 'build' && command != 'check') {
    _exitWithError('Usage: dart run bin/generate_db.dart [build|check] [--force]');
  }
  final bookDirs = await _findBookDirectories();

  if (bookDirs.isEmpty) {
    _exitWithError(
      'No valid sprawnosci book directories found in: $_sprawRootPath',
    );
  }

  bookDirs.sort((a, b) => p.basename(a.path).compareTo(p.basename(b.path)));
  stdout.writeln('Found ${bookDirs.length} sprawnosci book(s) to import:');
  for (final dir in bookDirs) {
    stdout.writeln('  - ${p.basename(dir.path)}');
  }
  stdout.writeln('');

  final books = <SprawBookDraft>[];
  for (final bookDir in bookDirs) {
    final bookName = p.basename(bookDir.path);
    stdout.writeln('Reading: $bookName');
    books.add(SprawBookDraft.fromDir(bookDir));
  }

  final outputPath = SprawnosciDbFile.bundled.dbPath;
  if (command == 'check') {
    if (!await SprawnosciDbFile.isUpToDate(books)) {
      _exitWithError(
        '\n$outputPath does not match the YAMLs — run: dart run bin/generate_db.dart',
      );
    }
    stdout.writeln('\n$outputPath matches the YAMLs.');
    return;
  }

  stdout.writeln('\nBuilding $outputPath...');
  if (!await SprawnosciDbFile.update(books, force: force)) {
    stdout.writeln('$outputPath is already up-to-date.');
    return;
  }

  _validate(outputPath);
  stdout.writeln(
    '\nImport completed. Processed ${books.length} book(s) -> $outputPath',
  );
}

Future<List<Directory>> _findBookDirectories() async {
  final sprawRootDir = Directory(_sprawRootPath);

  if (!sprawRootDir.existsSync()) {
    _exitWithError(
      'Sprawnosci root directory does not exist: ${sprawRootDir.path}',
    );
  }

  final bookDirs = <Directory>[];
  await for (final entity in sprawRootDir.list()) {
    if (entity is! Directory) continue;
    if (p.basename(entity.path) == _commonDirName) continue;
    if (!File(p.join(entity.path, _dataFileName)).existsSync()) continue;
    bookDirs.add(entity);
  }

  return bookDirs;
}

void _validate(String dbPath) {
  final file = File(dbPath);
  if (!file.existsSync()) {
    throw StateError('Database file missing at $dbPath');
  }

  final db = sqlite3.open(dbPath, mode: OpenMode.readOnly);
  try {
    int count(String table) =>
        db.select('SELECT COUNT(*) AS c FROM $table').first['c'] as int;

    final version = SprawnosciDbFile.versionIn(dbPath);

    final sizeKb = (file.lengthSync() / 1024).toStringAsFixed(1);
    stdout.writeln('');
    stdout.writeln('=== Database Statistics ($sizeKb KB) ===');
    stdout.writeln('Version:   $version');
    stdout.writeln('Books:     ${count('spraw_books')}');
    stdout.writeln('Groups:    ${count('spraw_groups')}');
    stdout.writeln('Families:  ${count('spraw_families')}');
    stdout.writeln('Spraws:    ${count('spraws')}');
    stdout.writeln('Tasks:     ${count('spraw_tasks')}');
    stdout.writeln('Externals: ${count('spraw_externals')}');
  } finally {
    db.close();
  }
}

Never _exitWithError(String message) {
  stderr.writeln(message);
  exit(2);
}
