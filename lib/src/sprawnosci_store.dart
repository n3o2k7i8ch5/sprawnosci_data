import 'dart:convert';

import 'package:drift/drift.dart';

import 'db/open_native.dart';
import 'db/sprawnosci_db.dart';
import 'models.dart';
import 'sprawnosci_asset.dart';

/// Interfejs dostępu do katalogu sprawności niezależny od technologii bazy.
abstract class SprawnosciStore {
  Future<void> open({bool skipUpdate = false, bool forceUpdate = false});
  Future<void> close();

  bool get isOpen;

  SprawBook? bookBySlug(String slug);
  List<SprawBook> booksBySlugs(List<String> slugs);
  Spraw? sprawByUniqName(String uniqName);
  SprawTask? taskByUniqName(String uniqName);
  Iterable<Spraw> get allSpraws;

  /// Szuka sprawności w podanej książce po znormalizowanej frazie
  /// (`searchableString`), w kolejności: nazwa → ukryte nazwy → zadania.
  Future<List<Spraw>> search(String bookSlug, String searchablePhrase);

  /// Zwraca sprawności o poziomie >= [minLevel] lub poziomie 0.
  Future<List<Spraw>> sprawsByMinLevel(int minLevel);
}

/// Implementacja [SprawnosciStore] oparta na SQLite / Drift.
class DriftSprawnosciStore implements SprawnosciStore {
  final Future<SprawnosciDb> Function({
    required bool skipUpdate,
    required bool forceUpdate,
  }) _opener;

  SprawnosciDb? _db;
  Map<String, SprawBook> _booksBySlug = const {};
  Map<int, Spraw> _sprawsById = const {};
  Map<String, Spraw> _sprawsByUniqName = const {};
  Map<String, SprawTask> _tasksByUniqName = const {};
  List<Spraw> _allSpraws = const [];

  DriftSprawnosciStore._(this._opener);

  factory DriftSprawnosciStore.bundled({required String path}) =>
      DriftSprawnosciStore.fromAsset(SprawnosciDbAsset.bundled(), path: path);

  factory DriftSprawnosciStore.fromAsset(
    SprawnosciDbAsset asset, {
    required String path,
  }) =>
      DriftSprawnosciStore._(
        ({required skipUpdate, required forceUpdate}) => openSprawnosciDb(
          asset,
          path: path,
          skipUpdate: skipUpdate,
          forceUpdate: forceUpdate,
        ),
      );

  /// Do testów z gotowym [SprawnosciDb] (np. w pamięci).
  factory DriftSprawnosciStore.fromDatabase(SprawnosciDb db) =>
      DriftSprawnosciStore._(({required skipUpdate, required forceUpdate}) async => db);

  @override
  bool get isOpen => _db != null;

  SprawnosciDb _requireDb() {
    final db = _db;
    if (db == null) {
      throw StateError('SprawnosciStore is not open. Call open() first.');
    }
    return db;
  }

  @override
  Future<void> open({bool skipUpdate = false, bool forceUpdate = false}) async {
    if (_db != null) return;

    final db = await _opener(skipUpdate: skipUpdate, forceUpdate: forceUpdate);
    try {
      final results = await Future.wait([
        db.select(db.sprawBooks).get(),
        (db.select(db.sprawGroups)
              ..orderBy([(t) => OrderingTerm.asc(t.sortIndex)]))
            .get(),
        (db.select(db.sprawFamilies)
              ..orderBy([(t) => OrderingTerm.asc(t.sortIndex)]))
            .get(),
        (db.select(db.spraws)
              ..orderBy([(t) => OrderingTerm.asc(t.sortIndex)]))
            .get(),
        (db.select(db.sprawTasks)
              ..orderBy([(t) => OrderingTerm.asc(t.taskIndex)]))
            .get(),
        db.select(db.sprawExternals).get(),
      ]);

      final bookRows = results[0] as List<SprawBookRow>;
      final groupRows = results[1] as List<SprawGroupRow>;
      final familyRows = results[2] as List<SprawFamilyRow>;
      final sprawRows = results[3] as List<SprawRow>;
      final taskRows = results[4] as List<SprawTaskRow>;
      final externalRows = results[5] as List<SprawExternalRow>;

      final booksById = <int, SprawBook>{};
      final booksBySlug = <String, SprawBook>{};
      for (final r in bookRows) {
        final book = SprawBook(
          id: r.id,
          slug: r.slug,
          name: r.name,
          source: r.source,
          male: r.male,
          female: r.female,
          iconsMonochrome: r.iconsMonochrome,
        );
        booksById[r.id] = book;
        booksBySlug[r.slug] = book;
      }

      final groupsById = <int, SprawGroup>{};
      for (final r in groupRows) {
        final book = booksById[r.bookId];
        if (book == null) continue;
        final group = SprawGroup(
          id: r.id,
          slug: r.slug,
          name: r.name,
          description: r.description,
          tags: _decodeStringList(r.tags),
          iconsMonochrome: r.iconsMonochrome,
          sortIndex: r.sortIndex,
        )..sprawBook = book;
        book.groups.add(group);
        groupsById[r.id] = group;
      }

      final familiesById = <int, SprawFamily>{};
      for (final r in familyRows) {
        final group = groupsById[r.groupId];
        if (group == null) continue;
        final family = SprawFamily(
          id: r.id,
          slug: r.slug,
          name: r.name,
          tags: _decodeStringList(r.tags),
          fragment: r.fragment,
          fragmentAuthor: r.fragmentAuthor,
          requirements: _decodeStringList(r.requirements),
          notesForLeaders: _decodeStringList(r.notesForLeaders),
          iconsMonochrome: r.iconsMonochrome,
          sortIndex: r.sortIndex,
        )..group = group;
        group.families.add(family);
        familiesById[r.id] = family;
      }

      final sprawsById = <int, Spraw>{};
      final sprawsByUniqName = <String, Spraw>{};
      final allSpraws = <Spraw>[];
      for (final r in sprawRows) {
        final family = familiesById[r.familyId];
        if (family == null) continue;
        final spraw = Spraw(
          id: r.id,
          slug: r.slug,
          uniqName: r.uniqName,
          iconPath: r.iconPath,
          iconMonochrome: r.iconMonochrome,
          name: r.name,
          nameRaw: r.nameRaw,
          hiddenNames: _decodeStringList(r.hiddenNames),
          level: r.level,
          comment: r.comment,
          commentRaw: r.commentRaw,
          tasksAreExamples: r.tasksAreExamples,
          sortIndex: r.sortIndex,
        )..family = family;
        family.spraws.add(spraw);
        sprawsById[r.id] = spraw;
        sprawsByUniqName[r.uniqName] = spraw;
        allSpraws.add(spraw);
      }

      final tasksByUniqName = <String, SprawTask>{};
      for (final r in taskRows) {
        final spraw = sprawsById[r.sprawId];
        if (spraw == null) continue;
        final task = SprawTask(
          id: r.id,
          uniqName: r.uniqName,
          text: r.textContent,
          textRaw: r.textRaw,
          index: r.taskIndex,
        )..spraw = spraw;
        spraw.tasks.add(task);
        tasksByUniqName[r.uniqName] = task;
      }

      for (final r in externalRows) {
        final spraw = sprawsById[r.sprawId];
        if (spraw == null) continue;
        final ext = SprawExternal(id: r.id, yamlContent: r.yamlContent)
          ..spraw = spraw;
        spraw.external = ext;
      }

      _booksBySlug = booksBySlug;
      _sprawsById = sprawsById;
      _sprawsByUniqName = sprawsByUniqName;
      _tasksByUniqName = tasksByUniqName;
      _allSpraws = allSpraws;
      _db = db;
    } catch (_) {
      await db.close();
      rethrow;
    }
  }

  @override
  Future<void> close() async {
    final db = _db;
    _db = null;
    _booksBySlug = const {};
    _sprawsById = const {};
    _sprawsByUniqName = const {};
    _tasksByUniqName = const {};
    _allSpraws = const [];
    if (db != null) await db.close();
  }

  @override
  SprawBook? bookBySlug(String slug) => _booksBySlug[slug];

  @override
  List<SprawBook> booksBySlugs(List<String> slugs) => [
        for (final slug in slugs)
          if (_booksBySlug[slug] != null) _booksBySlug[slug]!,
      ];

  @override
  Spraw? sprawByUniqName(String uniqName) => _sprawsByUniqName[uniqName];

  @override
  SprawTask? taskByUniqName(String uniqName) => _tasksByUniqName[uniqName];

  @override
  Iterable<Spraw> get allSpraws => _allSpraws;

  @override
  Future<List<Spraw>> search(String bookSlug, String searchablePhrase) async {
    final db = _requireDb();
    if (searchablePhrase.isEmpty) {
      return bookBySlug(bookSlug)?.allSpraws.toList() ?? [];
    }

    final results = await Future.wait([
      db.customSelect(
        'SELECT id FROM spraws WHERE book_slug = ? AND instr(name_raw, ?) > 0',
        variables: [
          Variable.withString(bookSlug),
          Variable.withString(searchablePhrase),
        ],
        readsFrom: {db.spraws},
      ).get(),
      db.customSelect(
        'SELECT id FROM spraws WHERE book_slug = ? AND instr(hidden_names_search, ?) > 0',
        variables: [
          Variable.withString(bookSlug),
          Variable.withString(searchablePhrase),
        ],
        readsFrom: {db.spraws},
      ).get(),
      db.customSelect(
        'SELECT DISTINCT s.id FROM spraws s '
        'INNER JOIN spraw_tasks t ON t.spraw_id = s.id '
        'WHERE s.book_slug = ? AND instr(t.text_raw, ?) > 0',
        variables: [
          Variable.withString(bookSlug),
          Variable.withString(searchablePhrase),
        ],
        readsFrom: {db.spraws, db.sprawTasks},
      ).get(),
    ]);

    final seen = <int>{};
    final matched = <Spraw>[];
    for (final rows in results) {
      for (final row in rows) {
        final id = row.read<int>('id');
        if (!seen.add(id)) continue;
        final spraw = _sprawsById[id];
        if (spraw != null) matched.add(spraw);
      }
    }
    return matched;
  }

  @override
  Future<List<Spraw>> sprawsByMinLevel(int minLevel) async {
    final db = _requireDb();
    final rows = await db.customSelect(
      'SELECT id FROM spraws WHERE level >= ? OR level = 0',
      variables: [Variable.withInt(minLevel)],
      readsFrom: {db.spraws},
    ).get();
    return [
      for (final row in rows)
        if (_sprawsById[row.read<int>('id')] != null)
          _sprawsById[row.read<int>('id')]!,
    ];
  }
}

List<String> _decodeStringList(String raw) =>
    (jsonDecode(raw) as List).cast<String>();
