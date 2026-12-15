import 'dart:io';

import 'package:drift/native.dart';
import 'package:harcapp_core/comm_classes/bundled_db/bundled_db_copy.dart';

import '../sprawnosci_asset.dart';
import 'sprawnosci_db.dart';

/// The app's database: a copy of the bundled file at [path], replaced when the
/// bundled version changes ([copyBundledDbIfStale]).
Future<SprawnosciDb> openSprawnosciDb(BundledDbAsset asset, {String? path}) async {
  if (path == null) throw ArgumentError.notNull('path');
  await copyBundledDbIfStale(asset, path);
  return SprawnosciDb(NativeDatabase.createInBackground(File(path)));
}
