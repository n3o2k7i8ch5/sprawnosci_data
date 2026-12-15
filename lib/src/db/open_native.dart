import 'dart:io';

import 'package:drift/native.dart';
import 'package:path/path.dart' as p;

import '../sprawnosci_asset.dart';
import 'sprawnosci_db.dart';

/// Otwiera bazę sprawności pod [path], kopiując plik z assetów gdy wersja w
/// `[path].version` się różni lub pliku jeszcze nie ma.
Future<SprawnosciDb> openSprawnosciDb(
  SprawnosciDbAsset asset, {
  required String path,
  bool skipUpdate = false,
  bool forceUpdate = false,
}) async {
  assert(
    !(skipUpdate && forceUpdate),
    'skipUpdate and forceUpdate cannot both be true',
  );

  final File file = File(path);
  final File versionFile = File('$path.version');
  final bool exists = file.existsSync();

  // Bez pliku kopiujemy zawsze — także przy [skipUpdate] — inaczej SQLite
  // utworzyłby pustą bazę i katalog byłby pusty bez żadnego błędu.
  if (!exists || !skipUpdate) {
    final String? version = await asset.version();
    final String? copied =
        versionFile.existsSync() ? versionFile.readAsStringSync().trim() : null;
    if (!exists || forceUpdate || (version != null && version != copied)) {
      file.parent.createSync(recursive: true);
      // Osobny plik tymczasowy na każde kopiowanie: apka i wątek
      // synchronizacji mogą kopiować jednocześnie.
      final File tmp =
          File('$path.${DateTime.now().microsecondsSinceEpoch}.tmp');
      try {
        await tmp.writeAsBytes(await asset.load(), flush: true);
        await tmp.rename(path);
      } catch (_) {
        if (tmp.existsSync()) await tmp.delete();
        rethrow;
      }
      if (version != null) {
        await versionFile.writeAsString(version, flush: true);
      } else if (versionFile.existsSync()) {
        await versionFile.delete();
      }
      // Usuń stary katalog bazy Isara, jeśli został po poprzedniej wersji apki.
      final Directory legacyIsarDir =
          Directory(p.join(file.parent.path, 'sprawnosci_db.isar'));
      if (legacyIsarDir.existsSync()) {
        try {
          await legacyIsarDir.delete(recursive: true);
        } catch (_) {}
      }
    }
  }

  return SprawnosciDb(NativeDatabase.createInBackground(file));
}
