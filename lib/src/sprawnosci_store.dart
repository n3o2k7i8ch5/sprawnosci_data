import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:harcapp_core/comm_classes/text_utils.dart';

import 'db/open_native.dart' if (dart.library.js_interop) 'db/open_web.dart';
import 'db/sprawnosci_db.dart';
import 'models.dart';
import 'sprawnosci_asset.dart';

/// Read access to the sprawności catalogue, independent of the database
/// technology. The whole catalogue (about two thousand sprawności) is kept in
/// memory once opened, so every lookup and search is synchronous.
abstract class SprawnosciStore {
  Future<void> open();
  Future<void> close();

  bool get isOpen;

  SprawBook? bookBySlug(String slug);
  List<SprawBook> booksBySlugs(List<String> slugs);
  Spraw? sprawByUniqName(String uniqName);
  SprawTask? taskByUniqName(String uniqName);

  /// All sprawności in tree order: book → group → family → sprawność.
  Iterable<Spraw> get allSpraws;

  /// Sprawności of the book [bookSlug] matching [phrase] (case and Polish
  /// diacritics ignored), in tree order within each phase: name → hidden
  /// names → tasks. An empty phrase returns the whole book.
  List<Spraw> search(String bookSlug, String phrase);

  /// Sprawności of level >= [minLevel] or level 0, in [allSpraws] order.
  List<Spraw> sprawsByMinLevel(int minLevel);
}

/// [SprawnosciStore] reading a SQLite file through Drift (on the web: SQLite
/// in WebAssembly). The file is built by `bin/generate_db.dart`; the store
/// reads it whole at [open] and closes the connection right away.
class DriftSprawnosciStore implements SprawnosciStore {
  final Future<SprawnosciDb> Function() _openDb;

  bool _isOpen = false;
  Future<void>? _opening;
  Map<String, SprawBook> _booksBySlug = const {};
  Map<String, Spraw> _sprawsByUniqName = const {};
  Map<String, SprawTask> _tasksByUniqName = const {};
  Map<Spraw, List<String>> _searchableHiddenNames = const {};
  List<Spraw> _allSpraws = const [];

  DriftSprawnosciStore(this._openDb);

  /// The catalogue bundled in this package. In the app a copy at [path],
  /// replaced when the bundled version changes; on the web in memory ([path]
  /// unused; needs `sqlite3.wasm` in `web/`).
  factory DriftSprawnosciStore.bundled({String? path}) =>
      DriftSprawnosciStore.fromAsset(sprawnosciAsset(), path: path);

  /// The catalogue from [asset] (e.g. bytes in tests).
  factory DriftSprawnosciStore.fromAsset(
    BundledDbAsset asset, {
    String? path,
  }) => DriftSprawnosciStore(() => openSprawnosciDb(asset, path: path));

  /// The copy at [path] made earlier by [DriftSprawnosciStore.bundled], without
  /// touching the assets — for background isolates, which have no asset
  /// bundle. [open] throws when there is no copy yet.
  factory DriftSprawnosciStore.copy(String path) =>
      DriftSprawnosciStore(() => openSprawnosciDbCopy(path));

  @override
  bool get isOpen => _isOpen;

  /// Concurrent calls share one load.
  @override
  Future<void> open() {
    if (_isOpen) return Future.value();
    return _opening ??= _load().whenComplete(() => _opening = null);
  }

  Future<void> _load() async {
    final db = await _openDb();
    try {
      final results = await Future.wait([
        db.select(db.sprawBooks).get(),
        (db.select(db.sprawGroups)
          ..orderBy([(t) => OrderingTerm.asc(t.sortIndex)])).get(),
        (db.select(db.sprawFamilies)
          ..orderBy([(t) => OrderingTerm.asc(t.sortIndex)])).get(),
        // By id: the generator inserts depth-first, so id order is tree
        // order (within a family the same as sortIndex).
        (db.select(db.spraws)..orderBy([(t) => OrderingTerm.asc(t.id)])).get(),
        (db.select(db.sprawTasks)
          ..orderBy([(t) => OrderingTerm.asc(t.taskIndex)])).get(),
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

      final externalsBySprawId = {
        for (final r in externalRows)
          r.sprawId: SprawExternal(id: r.id, yamlContent: r.yamlContent),
      };

      final sprawsById = <int, Spraw>{};
      final sprawsByUniqName = <String, Spraw>{};
      final searchableHiddenNames = <Spraw, List<String>>{};
      final allSpraws = <Spraw>[];
      for (final r in sprawRows) {
        final family = familiesById[r.familyId];
        if (family == null) continue;
        final hiddenNames = _decodeStringList(r.hiddenNames);
        final spraw = Spraw(
          id: r.id,
          slug: r.slug,
          uniqName: r.uniqName,
          iconPath: r.iconPath,
          iconMonochrome: r.iconMonochrome,
          name: r.name,
          nameRaw: r.nameRaw,
          hiddenNames: hiddenNames,
          level: r.level,
          comment: r.comment,
          tasksAreExamples: r.tasksAreExamples,
          sortIndex: r.sortIndex,
          external: externalsBySprawId[r.id],
        )..family = family;
        spraw.external?.spraw = spraw;
        searchableHiddenNames[spraw] = [
          for (final name in hiddenNames) searchableString(name),
        ];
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

      _booksBySlug = booksBySlug;
      _sprawsByUniqName = sprawsByUniqName;
      _searchableHiddenNames = searchableHiddenNames;
      _tasksByUniqName = tasksByUniqName;
      _allSpraws = allSpraws;
      _isOpen = true;
    } finally {
      await db.close();
    }
  }

  @override
  Future<void> close() async {
    _isOpen = false;
    _booksBySlug = const {};
    _sprawsByUniqName = const {};
    _searchableHiddenNames = const {};
    _tasksByUniqName = const {};
    _allSpraws = const [];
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
  List<Spraw> search(String bookSlug, String phrase) {
    final spraws = bookBySlug(bookSlug)?.allSpraws.toList() ?? [];
    final query = searchableString(phrase);
    if (query.isEmpty) return spraws;

    final byName = spraws.where((s) => s.nameRaw.contains(query)).toSet();
    final byHiddenName =
        spraws
            .where((s) => !byName.contains(s))
            .where(
              (s) => _searchableHiddenNames[s]!.any(
                (name) => name.contains(query),
              ),
            )
            .toSet();
    final byTask = spraws
        .where((s) => !byName.contains(s) && !byHiddenName.contains(s))
        .where((s) => s.tasks.any((t) => t.textRaw.contains(query)));
    return [...byName, ...byHiddenName, ...byTask];
  }

  @override
  List<Spraw> sprawsByMinLevel(int minLevel) => [
    for (final spraw in _allSpraws)
      if (spraw.level >= minLevel || spraw.level == 0) spraw,
  ];
}

List<String> _decodeStringList(String raw) =>
    (jsonDecode(raw) as List).cast<String>();
