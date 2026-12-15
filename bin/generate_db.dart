import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:sqlite3/sqlite3.dart';
// Import individual src files (not the barrel) so this script stays pure-Dart
// and can run under the plain `dart` CLI.
import 'package:sprawnosci_data/src/data_importer.dart';

const _sprawRootPath = 'assets/sprawnosci';
const _commonDirName = 'common';
const _dataFileName = '_data.yaml';
const _outputDbPath = 'assets/sprawnosci.db';
const _outputVersionPath = 'assets/sprawnosci.version';

Future<void> main(List<String> args) async {
  final force = args.contains('--force');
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

  // Wersja to skrót zawartości gotowej bazy, więc baza powstaje zawsze —
  // a plik w repo jest podmieniany tylko, gdy zawartość się zmieniła.
  const tmpPath = '$_outputDbPath.tmp';
  stdout.writeln('\nBuilding $tmpPath...');
  final String expectedVersion;
  try {
    expectedVersion = await SprawnosciDbFile.build(books, tmpPath);
  } catch (_) {
    if (File(tmpPath).existsSync()) File(tmpPath).deleteSync();
    rethrow;
  }

  final existingDbVersion = SprawnosciDbFile.versionIn(_outputDbPath);
  final versionFile = File(_outputVersionPath);
  final existingFileVersion = versionFile.existsSync()
      ? versionFile.readAsStringSync().trim()
      : null;

  if (!force &&
      existingDbVersion == expectedVersion &&
      existingFileVersion == expectedVersion) {
    File(tmpPath).deleteSync();
    stdout.writeln(
      '\n$_outputDbPath is already up-to-date (version $expectedVersion).',
    );
    return;
  }

  File(tmpPath).renameSync(_outputDbPath);
  await versionFile.writeAsString('$expectedVersion\n', flush: true);

  _validate(_outputDbPath, expectedVersion);
  stdout.writeln(
    '\nImport completed. Processed ${books.length} book(s) -> $_outputDbPath',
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

void _validate(String dbPath, String expectedVersion) {
  final file = File(dbPath);
  if (!file.existsSync()) {
    throw StateError('Database file missing at $dbPath');
  }

  final db = sqlite3.open(dbPath, mode: OpenMode.readOnly);
  try {
    int count(String table) =>
        db.select('SELECT COUNT(*) AS c FROM $table').first['c'] as int;

    final version = SprawnosciDbFile.versionIn(dbPath);
    if (version != expectedVersion) {
      throw StateError(
        'Version mismatch: expected $expectedVersion, got $version',
      );
    }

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
