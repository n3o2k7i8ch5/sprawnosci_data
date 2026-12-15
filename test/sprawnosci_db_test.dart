import 'dart:io';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:path/path.dart' as p;
import 'package:sprawnosci_data/src/db/open_native.dart';
import 'package:sprawnosci_data/src/models.dart';
import 'package:sprawnosci_data/src/sprawnosci_asset.dart';
import 'package:sprawnosci_data/src/sprawnosci_store.dart';
import 'package:sprawnosci_data/src/tooling/sprawnosci_db_file.dart';
import 'package:sprawnosci_data/src/tooling/sprawnosci_yaml.dart';
import 'package:test/test.dart';

void main() {
  final bundled = SprawnosciDbFile.bundled;

  late Directory tempDir;
  late DriftSprawnosciStore store;

  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  setUpAll(() async {
    tempDir = Directory.systemTemp.createTempSync('sprawnosci_test_');
    store = DriftSprawnosciStore.fromAsset(
      BundledDbAsset.fromBytes(
        File(bundled.dbPath).readAsBytesSync(),
        version: File(bundled.versionPath).readAsStringSync().trim(),
      ),
      path: p.join(tempDir.path, 'sprawnosci.db'),
    );
    await store.open();
  });

  tearDownAll(() async {
    await store.close();
    tempDir.deleteSync(recursive: true);
  });

  test(
    'the bundled database matches the YAMLs (else: dart run bin/generate_db.dart build)',
    () async {
      expect(
        await SprawnosciDbFile.isUpToDate(SprawnosciYaml.read('.')),
        isTrue,
      );
    },
  );

  test('opens the whole tree with lookups and back references', () {
    final sprawBook = store.bookBySlug(book)!;
    expect(sprawBook.groups, isNotEmpty);

    final spraw = sprawBook.allSpraws.first;
    expect(store.sprawByUniqName(spraw.uniqName), same(spraw));
    expect(spraw.sprawBook, same(sprawBook));
    expect(spraw.family.group, same(spraw.group));

    final task =
        store.allSpraws.firstWhere((s) => s.tasks.isNotEmpty).tasks.first;
    expect(store.taskByUniqName(task.uniqName), same(task));

    final withExternal = store.allSpraws.firstWhere((s) => s.external != null);
    expect(withExternal.external!.spraw, same(withExternal));
    expect(withExternal.external!.data, isA<Map>());
  });

  group('order', () {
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
  });

  group('search', () {
    List<Spraw> inBook() => store.bookBySlug(book)!.allSpraws.toList();

    test('an empty phrase returns the whole book', () {
      expect(store.search(book, ' '), inBook());
    });

    test('ignores case and Polish diacritics, without duplicates', () {
      final spraw = inBook().firstWhere(
        (s) => s.name.contains(RegExp('[ąćęłńóśźż]')),
      );
      final results = store.search(
        book,
        spraw.name.toUpperCase().replaceAll('Ł', 'L'),
      );
      expect(results, contains(spraw));
      expect(results.toSet().length, results.length);
    });

    test(
      'name matches first, then hidden names, then tasks, each in tree order',
      () {
        final results = store.search(book, 'a');
        final position = {for (final (i, s) in inBook().indexed) s: i};
        final byName =
            results.takeWhile((s) => s.nameRaw.contains('a')).toList();
        expect(byName, isNotEmpty);
        expect(
          byName.map((s) => position[s]!).toList(),
          [...byName.map((s) => position[s]!)]..sort(),
        );
        expect(
          results.skip(byName.length).where((s) => s.nameRaw.contains('a')),
          isEmpty,
        );
      },
    );

    test('finds a sprawność by a hidden name', () {
      final spraw = store.allSpraws.firstWhere((s) => s.hiddenNames.isNotEmpty);
      expect(
        store.search(spraw.sprawBook.slug, spraw.hiddenNames.first),
        contains(spraw),
      );
    });
  });

  group('opening', () {
    BundledDbAsset asset() => BundledDbAsset.fromBytes(
      File(bundled.dbPath).readAsBytesSync(),
      version: 'v',
    );

    test('concurrent opens share one load', () async {
      var opens = 0;
      final path = p.join(tempDir.path, 'concurrent.db');
      final shared = DriftSprawnosciStore(() {
        opens++;
        return openSprawnosciDb(asset(), path: path);
      });
      await Future.wait([shared.open(), shared.open()]);
      expect(opens, 1);
      expect(shared.allSpraws, isNotEmpty);
      await shared.close();
    });

    test(
      'a copy opens without the asset; a missing copy throws, creating nothing',
      () async {
        final path = p.join(tempDir.path, 'copy.db');
        final missing = DriftSprawnosciStore.copy(path);
        await expectLater(missing.open(), throwsA(isA<FileSystemException>()));
        expect(File(path).existsSync(), isFalse);

        final app = DriftSprawnosciStore.fromAsset(asset(), path: path);
        await app.open();
        final copy = DriftSprawnosciStore.copy(path);
        await copy.open();
        expect(copy.allSpraws.length, app.allSpraws.length);
        await app.close();
        await copy.close();
      },
    );
  });

  test('a closed store answers empty', () async {
    final closed = DriftSprawnosciStore.fromAsset(
      BundledDbAsset.fromBytes(
        File(bundled.dbPath).readAsBytesSync(),
        version: 'v',
      ),
      path: p.join(tempDir.path, 'closed.db'),
    );
    expect(closed.isOpen, isFalse);
    expect(closed.allSpraws, isEmpty);
    expect(closed.search(book, 'a'), isEmpty);
    expect(closed.sprawsByMinLevel(0), isEmpty);
  });
}

const book = 'zhp_harc_sim_2022';
