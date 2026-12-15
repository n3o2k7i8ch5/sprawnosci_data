import 'package:drift/wasm.dart';
import 'package:sqlite3/wasm.dart';
import 'package:typed_data/typed_buffers.dart';

import '../sprawnosci_asset.dart';
import 'sprawnosci_db.dart';

/// The database in a browser: the bundled file opened in memory by SQLite in
/// WebAssembly (`web/sqlite3.wasm`). No copy is kept, so it is always current.
Future<SprawnosciDb> openSprawnosciDb(
  BundledDbAsset asset, {
  String? path,
}) async {
  const String file = '/sprawnosci.db';
  final WasmSqlite3 sqlite3 = await WasmSqlite3.loadFromUrl(
    Uri.parse('sqlite3.wasm'),
  );
  final InMemoryFileSystem fs = InMemoryFileSystem();
  fs.fileData[file] = Uint8Buffer()..addAll(await asset.load());
  sqlite3.registerVirtualFileSystem(fs, makeDefault: true);
  return SprawnosciDb(WasmDatabase(sqlite3: sqlite3, path: file));
}

/// The web keeps no copy — see the native [openSprawnosciDbCopy].
Future<SprawnosciDb> openSprawnosciDbCopy(String path) =>
    throw UnsupportedError('No database copy on the web.');
