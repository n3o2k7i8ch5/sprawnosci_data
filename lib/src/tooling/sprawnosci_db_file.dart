import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:harcapp_core/comm_classes/bundled_db/bundled_db_file.dart';

import '../db/sprawnosci_db.dart';
import 'sprawnosci_yaml.dart';

/// The sprawności database file on disk: built from the YAML drafts by the
/// generator, versioned by its content ([BundledDbFile]). The app opens the
/// same file from the assets through `DriftSprawnosciStore`.
///
/// Pure Dart with `dart:io` — not for the web.
class SprawnosciDbFile {
  SprawnosciDbFile._();

  /// The bundled database file and its version.
  static const BundledDbFile bundled = BundledDbFile(
    dbPath: 'assets/sprawnosci.db',
    versionPath: 'assets/sprawnosci.version',
    infoTable: SprawnosciDb.infoTable,
  );

  /// Builds the database from [yaml] and replaces the bundled file when its
  /// content changed ([BundledDbFile.update]). Returns whether it did.
  static Future<bool> update(SprawnosciYaml yaml) =>
      bundled.update((path) => build(yaml.books, path));

  /// Whether the bundled file matches [yaml].
  static Future<bool> isUpToDate(SprawnosciYaml yaml) =>
      bundled.isUpToDate((path) => build(yaml.books, path));

  /// Version stored in the database file at [path]; `null` when there is no
  /// such file or it is not this database.
  static String? versionIn(String path) =>
      BundledDbFile.readVersion(path, infoTable: SprawnosciDb.infoTable);

  /// Writes [books] into a new database at [path], without a version — that
  /// is added by [BundledDbFile].
  static Future<void> build(List<SprawBookDraft> books, String path) async {
    final file = File(path);
    if (file.existsSync()) file.deleteSync();
    file.parent.createSync(recursive: true);

    final db = SprawnosciDb(NativeDatabase(file));
    try {
      await db.transaction(() async {
        final taskRows = <SprawTasksCompanion>[];
        final externalRows = <SprawExternalsCompanion>[];

        for (final book in books) {
          final bookId = await db
              .into(db.sprawBooks)
              .insert(
                SprawBooksCompanion.insert(
                  slug: book.slug,
                  name: book.name,
                  source: Value(book.source),
                  male: book.male,
                  female: book.female,
                  iconsMonochrome: Value(book.iconsMonochrome),
                ),
              );

          for (final group in book.groups) {
            final groupId = await db
                .into(db.sprawGroups)
                .insert(
                  SprawGroupsCompanion.insert(
                    bookId: bookId,
                    slug: group.slug,
                    name: group.name,
                    description: Value(group.description),
                    tags: jsonEncode(group.tags),
                    iconsMonochrome: Value(group.iconsMonochrome),
                    sortIndex: group.sortIndex,
                  ),
                );

            for (final family in group.families) {
              final familyId = await db
                  .into(db.sprawFamilies)
                  .insert(
                    SprawFamiliesCompanion.insert(
                      groupId: groupId,
                      slug: family.slug,
                      name: family.name,
                      tags: jsonEncode(family.tags),
                      fragment: Value(family.fragment),
                      fragmentAuthor: Value(family.fragmentAuthor),
                      requirements: jsonEncode(family.requirements),
                      notesForLeaders: jsonEncode(family.notesForLeaders),
                      iconsMonochrome: Value(family.iconsMonochrome),
                      sortIndex: family.sortIndex,
                    ),
                  );

              for (final spraw in family.spraws) {
                final sprawId = await db
                    .into(db.spraws)
                    .insert(
                      SprawsCompanion.insert(
                        familyId: familyId,
                        slug: spraw.slug,
                        uniqName: spraw.uniqName,
                        iconPath: Value(spraw.iconPath),
                        iconMonochrome: spraw.iconMonochrome,
                        name: spraw.name,
                        nameRaw: spraw.nameRaw,
                        hiddenNames: jsonEncode(spraw.hiddenNames),
                        level: spraw.level,
                        comment: Value(spraw.comment),
                        tasksAreExamples: spraw.tasksAreExamples,
                        sortIndex: spraw.sortIndex,
                      ),
                    );

                for (final task in spraw.tasks) {
                  taskRows.add(
                    SprawTasksCompanion.insert(
                      sprawId: sprawId,
                      uniqName: task.uniqName,
                      textContent: task.text,
                      textRaw: task.textRaw,
                      taskIndex: task.index,
                    ),
                  );
                }

                if (spraw.externalYaml != null) {
                  externalRows.add(
                    SprawExternalsCompanion.insert(
                      sprawId: sprawId,
                      yamlContent: spraw.externalYaml!,
                    ),
                  );
                }
              }
            }
          }
        }

        await db.batch((b) {
          b.insertAll(db.sprawTasks, taskRows);
          b.insertAll(db.sprawExternals, externalRows);
        });
      });
    } finally {
      await db.close();
    }
  }
}
