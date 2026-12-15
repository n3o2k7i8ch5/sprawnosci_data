import 'dart:io';

import 'package:harcapp_core/comm_classes/text_utils.dart';
import 'package:path/path.dart' as p;
import 'package:sprawnosci_data/src/data_importer.dart';
import 'package:sprawnosci_data/src/models.dart';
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
    final minLevelResults = store.sprawsByMinLevel(2);
    expect(minLevelResults, isNotEmpty);
    expect(
      minLevelResults.every((s) => s.level >= 2 || s.level == 0),
      isTrue,
    );

    // Copy + version file written
    expect(File(copyPath).existsSync(), isTrue);
    expect(File('$copyPath.version').readAsStringSync().trim(), version);

    await store.close();
    expect(store.isOpen, isFalse);
  });

  group('order', () {
    late DriftSprawnosciStore store;
    late Directory tempDir;

    setUpAll(() async {
      tempDir = Directory.systemTemp.createTempSync('sprawnosci_test_');
      store = DriftSprawnosciStore.fromAsset(
        SprawnosciDbAsset.fromBytes(
          File(dbPath).readAsBytesSync(),
          version: File(versionPath).readAsStringSync().trim(),
        ),
        path: p.join(tempDir.path, 'sprawnosci.db'),
      );
      await store.open();
    });

    tearDownAll(() async {
      await store.close();
      tempDir.deleteSync(recursive: true);
    });

    test('allSpraws follow the tree (book → group → family → spraw)', () {
      final books = {for (final s in store.allSpraws) s.sprawBook}.toList();
      final tree = [
        for (final book in books)
          for (final group in book.groups)
            for (final family in group.families) ...family.spraws,
      ];
      expect(
        store.allSpraws.map((s) => s.uniqName).toList(),
        tree.map((s) => s.uniqName).toList(),
      );
    });

    test('spraws in a family keep their sortIndex order', () {
      for (final spraw in store.allSpraws) {
        final indexes = [for (final s in spraw.family.spraws) s.sortIndex];
        expect(indexes, [...indexes]..sort());
      }
    });

    test('sprawsByMinLevel keeps the allSpraws order', () {
      final expected = [
        for (final s in store.allSpraws)
          if (s.level >= 3 || s.level == 0) s.uniqName,
      ];
      expect(store.sprawsByMinLevel(3).map((s) => s.uniqName), expected);
    });

    test('search returns each phase in tree order', () async {
      final book = store.allSpraws.first.sprawBook;
      final results = await store.search(book.slug, 'a');
      final position = {
        for (final (i, s) in book.allSpraws.indexed) s.uniqName: i,
      };
      final byName = results
          .where((s) => s.nameRaw.contains('a'))
          .map((s) => position[s.uniqName]!)
          .toList();
      expect(byName, [...byName]..sort());
    });
  });

  group('copy', () {
    late Directory tempDir;
    late String path;
    final bytes = File(dbPath).readAsBytesSync();

    setUp(() {
      tempDir = Directory.systemTemp.createTempSync('sprawnosci_test_');
      path = p.join(tempDir.path, 'sprawnosci.db');
    });
    tearDown(() => tempDir.deleteSync(recursive: true));

    test('skipUpdate still copies a missing database', () async {
      final store = DriftSprawnosciStore.fromAsset(
        SprawnosciDbAsset.fromBytes(bytes, version: 'v1'),
        path: path,
      );
      await store.open(skipUpdate: true);
      expect(store.allSpraws, isNotEmpty);
      await store.close();
    });

    test('an asset without a version keeps the existing copy', () async {
      final first = DriftSprawnosciStore.fromAsset(
        SprawnosciDbAsset.fromBytes(bytes, version: 'v1'),
        path: path,
      );
      await first.open();
      await first.close();
      final modified = File(path).lastModifiedSync();

      final second = DriftSprawnosciStore.fromAsset(
        SprawnosciDbAsset(
          version: () async => null,
          load: () async => throw StateError('should not copy'),
        ),
        path: path,
      );
      await second.open();
      expect(second.allSpraws, isNotEmpty);
      expect(File(path).lastModifiedSync(), modified);
      await second.close();
    });

    test('no temporary files are left behind', () async {
      final store = DriftSprawnosciStore.fromAsset(
        SprawnosciDbAsset.fromBytes(bytes, version: 'v1'),
        path: path,
      );
      await store.open();
      await store.close();
      expect(
        tempDir.listSync().where((f) => f.path.endsWith('.tmp')),
        isEmpty,
      );
    });
  });
}
