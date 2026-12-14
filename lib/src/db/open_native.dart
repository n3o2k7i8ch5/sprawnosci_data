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

  if (!skipUpdate) {
    final String? version = await asset.version();
    final String? copied =
        versionFile.existsSync() ? versionFile.readAsStringSync().trim() : null;
    if (forceUpdate ||
        (version != null && (version != copied || !file.existsSync()))) {
      file.parent.createSync(recursive: true);
      final File tmp = File('$path.tmp');
      await tmp.writeAsBytes(await asset.load(), flush: true);
      await tmp.rename(path);
      if (version != null) {
        await versionFile.writeAsString(version, flush: true);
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
