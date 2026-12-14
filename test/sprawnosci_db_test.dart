import 'dart:io';

import 'package:harcapp_core/comm_classes/text_utils.dart';
import 'package:path/path.dart' as p;
import 'package:sprawnosci_data/src/data_importer.dart';
import 'package:sprawnosci_data/src/sprawnosci_asset.dart';
import 'package:sprawnosci_data/src/sprawnosci_store.dart';
import 'package:test/test.dart';

void main() {
  const dbPath = 'assets/sprawnosci.db';
  const versionPath = 'assets/sprawnosci.version';

  test('generated sprawnosci.db opens, hydrates tree, searches, and closes', () async {
    final dbFile = File(dbPath);
    final versionFile = File(versionPath);
    expect(dbFile.existsSync(), isTrue);
    expect(versionFile.existsSync(), isTrue);

    final version = versionFile.readAsStringSync().trim();
    expect(SprawnosciDbFile.versionIn(dbPath), version);

    final tempDir = Directory.systemTemp.createTempSync('sprawnosci_test_');
    addTearDown(() {
      if (tempDir.existsSync()) tempDir.deleteSync(recursive: true);
    });

    final copyPath = p.join(tempDir.path, 'sprawnosci.db');
    final store = DriftSprawnosciStore.fromAsset(
      SprawnosciDbAsset.fromBytes(dbFile.readAsBytesSync(), version: version),
      path: copyPath,
    );

    await store.open();
    expect(store.isOpen, isTrue);

    final books = store.booksBySlugs([
      'zhr_harc_c_sim_2023',
      'zhr_harc_d_sim_2023',
      'zhp_harc_sim_2022',
    ]);
    expect(books.length, 3);

    final firstBook = books.first;
    expect(firstBook.groups, isNotEmpty);
    expect(firstBook.allSpraws, isNotEmpty);

    final sampleSpraw = firstBook.allSpraws.first;
    expect(store.sprawByUniqName(sampleSpraw.uniqName), same(sampleSpraw));
    expect(sampleSpraw.sprawBook, same(firstBook));
    expect(sampleSpraw.group.sprawBook, same(firstBook));
    expect(sampleSpraw.family.group, same(sampleSpraw.group));

    if (sampleSpraw.tasks.isNotEmpty) {
      final sampleTask = sampleSpraw.tasks.first;
      expect(store.taskByUniqName(sampleTask.uniqName), same(sampleTask));
      expect(sampleTask.spraw, same(sampleSpraw));
      expect(sampleTask.sprawBook, same(firstBook));
    }

    // Search by exact normalized name should return the spraw first (no duplicates)
    final phrase = searchableString(sampleSpraw.name);
    final searchResults = await store.search(firstBook.slug, phrase);
    expect(searchResults.map((s) => s.uniqName), contains(sampleSpraw.uniqName));
    expect(searchResults.map((s) => s.id).toSet().length, searchResults.length);

    // Search by minLevel
    final minLevelResults = await store.sprawsByMinLevel(2);
    expect(minLevelResults, isNotEmpty);
    expect(
      minLevelResults.every((s) => s.level >= 2 || s.level == 0),
      isTrue,
    );

    // Copy + version file written atomically
    expect(File(copyPath).existsSync(), isTrue);
    expect(File('$copyPath.version').readAsStringSync().trim(), version);

    await store.close();
    expect(store.isOpen, isFalse);
  });
}
