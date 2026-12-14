import 'package:drift/drift.dart';

part 'sprawnosci_db.g.dart';

@DataClassName('SprawBookRow')
class SprawBooks extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get slug => text().unique()();
  TextColumn get name => text()();
  TextColumn get source => text().nullable()();
  BoolColumn get male => boolean()();
  BoolColumn get female => boolean()();
  BoolColumn get iconsMonochrome => boolean().nullable()();
}

@DataClassName('SprawGroupRow')
@TableIndex(name: 'idx_spraw_groups_book', columns: {#bookId, #sortIndex})
class SprawGroups extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get bookId => integer().references(SprawBooks, #id)();
  TextColumn get slug => text()();
  TextColumn get name => text()();
  TextColumn get description => text().nullable()();
  /// JSON-encoded `List<String>`.
  TextColumn get tags => text()();
  BoolColumn get iconsMonochrome => boolean().nullable()();
  IntColumn get sortIndex => integer()();
}

@DataClassName('SprawFamilyRow')
@TableIndex(name: 'idx_spraw_families_group', columns: {#groupId, #sortIndex})
class SprawFamilies extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get groupId => integer().references(SprawGroups, #id)();
  TextColumn get slug => text()();
  TextColumn get name => text()();
  /// JSON-encoded `List<String>`.
  TextColumn get tags => text()();
  TextColumn get fragment => text().nullable()();
  TextColumn get fragmentAuthor => text().nullable()();
  /// JSON-encoded `List<String>`.
  TextColumn get requirements => text()();
  /// JSON-encoded `List<String>`.
  TextColumn get notesForLeaders => text()();
  BoolColumn get iconsMonochrome => boolean().nullable()();
  IntColumn get sortIndex => integer()();
}

@DataClassName('SprawRow')
@TableIndex(name: 'idx_spraws_family', columns: {#familyId, #sortIndex})
@TableIndex(name: 'idx_spraws_book_slug', columns: {#bookSlug})
@TableIndex(name: 'idx_spraws_level', columns: {#level})
class Spraws extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get familyId => integer().references(SprawFamilies, #id)();
  TextColumn get bookSlug => text()();
  TextColumn get slug => text()();
  TextColumn get uniqName => text().unique()();
  TextColumn get iconPath => text().nullable()();
  BoolColumn get iconMonochrome => boolean()();
  TextColumn get name => text()();
  TextColumn get nameRaw => text()();
  /// JSON-encoded `List<String>`.
  TextColumn get hiddenNames => text()();
  /// Newline-joined `searchableString` values of [hiddenNames] for SQL search.
  TextColumn get hiddenNamesSearch => text()();
  IntColumn get level => integer()();
  TextColumn get comment => text().nullable()();
  TextColumn get commentRaw => text().nullable()();
  BoolColumn get tasksAreExamples => boolean()();
  IntColumn get sortIndex => integer()();
}

@DataClassName('SprawTaskRow')
@TableIndex(name: 'idx_spraw_tasks_spraw', columns: {#sprawId, #taskIndex})
class SprawTasks extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get sprawId => integer().references(Spraws, #id)();
  TextColumn get uniqName => text().unique()();
  TextColumn get textContent => text()();
  TextColumn get textRaw => text()();
  IntColumn get taskIndex => integer()();
}

@DataClassName('SprawExternalRow')
class SprawExternals extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get sprawId => integer().unique().references(Spraws, #id)();
  TextColumn get yamlContent => text()();
}

@DataClassName('SprawnosciDbInfoRow')
class SprawnosciDbInfo extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column> get primaryKey => {key};
}

@DriftDatabase(
  tables: [
    SprawBooks,
    SprawGroups,
    SprawFamilies,
    Spraws,
    SprawTasks,
    SprawExternals,
    SprawnosciDbInfo,
  ],
)
class SprawnosciDb extends _$SprawnosciDb {
  static const String versionKey = 'version';
  static const int schema = 1;

  SprawnosciDb(super.executor);

  @override
  int get schemaVersion => schema;

  Future<String?> readInfo(String key) async =>
      (await (select(sprawnosciDbInfo)..where((r) => r.key.equals(key)))
              .getSingleOrNull())
          ?.value;

  Future<void> writeInfo(String key, String value) =>
      into(sprawnosciDbInfo).insertOnConflictUpdate(
        SprawnosciDbInfoCompanion.insert(key: key, value: value),
      );
}
