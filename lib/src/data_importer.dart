import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:harcapp_core/comm_classes/text_utils.dart';
import 'package:path/path.dart' as p;
import 'package:sqlite3/sqlite3.dart';

import 'db/sprawnosci_db.dart';
import 'models.dart';
import 'utils.dart';

/// Natural sort comparator that extracts numbers after a given prefix and compares them numerically.
/// e.g., for prefix "group", "group2" vs "group11" will compare 2 vs 11.
int _naturalSort(String a, String b, String prefix) {
  if (!a.startsWith(prefix)) {
    throw FormatException(
      'String "$a" does not start with expected prefix "$prefix"',
    );
  }
  if (!b.startsWith(prefix)) {
    throw FormatException(
      'String "$b" does not start with expected prefix "$prefix"',
    );
  }

  final remainA = a.substring(prefix.length);
  final remainB = b.substring(prefix.length);

  final numA = int.tryParse(RegExp(r'^\d+').firstMatch(remainA)?.group(0) ?? '');
  final numB = int.tryParse(RegExp(r'^\d+').firstMatch(remainB)?.group(0) ?? '');

  if (numA == null) {
    throw FormatException(
      'String "$a" does not have a number after prefix "$prefix"',
    );
  }
  if (numB == null) {
    throw FormatException(
      'String "$b" does not have a number after prefix "$prefix"',
    );
  }

  return numA.compareTo(numB);
}

class SprawBookDraft {
  final String slug;
  final String name;
  final String? source;
  final bool male;
  final bool female;
  final bool? iconsMonochrome;
  final List<SprawGroupDraft> groups;

  SprawBookDraft({
    required this.slug,
    required this.name,
    this.source,
    required this.male,
    required this.female,
    this.iconsMonochrome,
    required this.groups,
  });

  static SprawBookDraft fromDir(Directory dir) {
    final dataFile = File(p.join(dir.path, '_data.yaml'));
    if (!dataFile.existsSync()) {
      throw StateError('Missing book _data.yaml in: ${dir.path}');
    }

    final data = Map<String, dynamic>.from(readYaml(dataFile));
    final bookSlug = (data['slug'] ?? p.basename(dir.path)).toString();
    final bookIconsMonochrome = data['iconsMonochrome'] as bool?;

    final groupDirs = dir
        .listSync()
        .whereType<Directory>()
        .where((d) => p.basename(d.path).startsWith('group'))
        .toList()
      ..sort(
        (a, b) => _naturalSort(p.basename(a.path), p.basename(b.path), 'group'),
      );

    final groups = <SprawGroupDraft>[];
    for (int i = 0; i < groupDirs.length; i++) {
      groups.add(
        SprawGroupDraft.fromDir(
          groupDirs[i],
          bookSlug: bookSlug,
          bookIconsMonochrome: bookIconsMonochrome,
          sortIndex: i,
        ),
      );
    }

    return SprawBookDraft(
      slug: bookSlug,
      name: (data['name'] ?? '').toString(),
      source: data['source'] as String?,
      male: data['male'] as bool,
      female: data['female'] as bool,
      iconsMonochrome: bookIconsMonochrome,
      groups: groups,
    );
  }

  Map<String, Object?> toVersionJson() => {
        'slug': slug,
        'name': name,
        'source': source,
        'male': male,
        'female': female,
        'iconsMonochrome': iconsMonochrome,
        'groups': [for (final g in groups) g.toVersionJson()],
      };
}

class SprawGroupDraft {
  final String slug;
  final String name;
  final String? description;
  final List<String> tags;
  final bool? iconsMonochrome;
  final int sortIndex;
  final List<SprawFamilyDraft> families;

  SprawGroupDraft({
    required this.slug,
    required this.name,
    this.description,
    required this.tags,
    this.iconsMonochrome,
    required this.sortIndex,
    required this.families,
  });

  static SprawGroupDraft fromDir(
    Directory dir, {
    required String bookSlug,
    required bool? bookIconsMonochrome,
    required int sortIndex,
  }) {
    final dataFile = File(p.join(dir.path, '_data.yaml'));
    if (!dataFile.existsSync()) {
      throw StateError('Missing _data.yaml in: ${dir.path}');
    }

    final data = Map<String, dynamic>.from(readYaml(dataFile));
    final groupSlug = data['slug'] as String;
    final groupIconsMonochrome = data['iconsMonochrome'] as bool?;

    final familyDirs = dir
        .listSync()
        .whereType<Directory>()
        .where((d) => p.basename(d.path).startsWith('family'))
        .toList()
      ..sort(
        (a, b) =>
            _naturalSort(p.basename(a.path), p.basename(b.path), 'family'),
      );

    final families = <SprawFamilyDraft>[];
    for (int i = 0; i < familyDirs.length; i++) {
      families.add(
        SprawFamilyDraft.fromDir(
          familyDirs[i],
          bookSlug: bookSlug,
          groupSlug: groupSlug,
          inheritedIconsMonochrome: groupIconsMonochrome ?? bookIconsMonochrome,
          sortIndex: i,
        ),
      );
    }

    return SprawGroupDraft(
      slug: groupSlug,
      name: data['name'] as String,
      description: data['description'] as String?,
      tags: (data['tags'] as List<dynamic>?)?.cast<String>() ?? [],
      iconsMonochrome: groupIconsMonochrome,
      sortIndex: sortIndex,
      families: families,
    );
  }

  Map<String, Object?> toVersionJson() => {
        'slug': slug,
        'name': name,
        'description': description,
        'tags': tags,
        'iconsMonochrome': iconsMonochrome,
        'sortIndex': sortIndex,
        'families': [for (final f in families) f.toVersionJson()],
      };
}

class SprawFamilyDraft {
  final String slug;
  final String name;
  final List<String> tags;
  final String? fragment;
  final String? fragmentAuthor;
  final List<String> requirements;
  final List<String> notesForLeaders;
  final bool? iconsMonochrome;
  final int sortIndex;
  final List<SprawDraft> spraws;

  SprawFamilyDraft({
    required this.slug,
    required this.name,
    required this.tags,
    this.fragment,
    this.fragmentAuthor,
    required this.requirements,
    required this.notesForLeaders,
    this.iconsMonochrome,
    required this.sortIndex,
    required this.spraws,
  });

  static SprawFamilyDraft fromDir(
    Directory dir, {
    required String bookSlug,
    required String groupSlug,
    required bool? inheritedIconsMonochrome,
    required int sortIndex,
  }) {
    final dataFile = File(p.join(dir.path, '_data.yaml'));
    if (!dataFile.existsSync()) {
      throw StateError('Missing _data.yaml in family directory: ${dir.path}');
    }

    final data = Map<String, dynamic>.from(readYaml(dataFile));
    final familySlug = data['slug'] as String;
    final familyIconsMonochrome = data['iconsMonochrome'] as bool?;

    final sprawDirs = dir
        .listSync()
        .whereType<Directory>()
        .where((d) => RegExp(r'^[0-9]+@').hasMatch(p.basename(d.path)))
        .toList()
      ..sort(
        (a, b) => _naturalSort(p.basename(a.path), p.basename(b.path), ''),
      );

    final spraws = <SprawDraft>[];
    for (int i = 0; i < sprawDirs.length; i++) {
      spraws.add(
        SprawDraft.fromDir(
          sprawDirs[i],
          bookSlug: bookSlug,
          groupSlug: groupSlug,
          familySlug: familySlug,
          inheritedIconsMonochrome:
              familyIconsMonochrome ?? inheritedIconsMonochrome,
          sortIndex: i,
        ),
      );
    }

    return SprawFamilyDraft(
      slug: familySlug,
      name: data['name'] as String,
      tags: (data['tags'] as List<dynamic>?)?.cast<String>() ?? [],
      fragment: data['fragment'] as String?,
      fragmentAuthor: data['fragmentAuthor'] as String?,
      requirements:
          (data['requirements'] as List<dynamic>?)?.cast<String>() ?? [],
      notesForLeaders:
          (data['notesForLeaders'] as List<dynamic>?)?.cast<String>() ?? [],
      iconsMonochrome: familyIconsMonochrome,
      sortIndex: sortIndex,
      spraws: spraws,
    );
  }

  Map<String, Object?> toVersionJson() => {
        'slug': slug,
        'name': name,
        'tags': tags,
        'fragment': fragment,
        'fragmentAuthor': fragmentAuthor,
        'requirements': requirements,
        'notesForLeaders': notesForLeaders,
        'iconsMonochrome': iconsMonochrome,
        'sortIndex': sortIndex,
        'spraws': [for (final s in spraws) s.toVersionJson()],
      };
}

class SprawDraft {
  final String bookSlug;
  final String slug;
  final String uniqName;
  final String? iconPath;
  final bool iconMonochrome;
  final String name;
  final String nameRaw;
  final List<String> hiddenNames;
  final String hiddenNamesSearch;
  final int level;
  final String? comment;
  final String? commentRaw;
  final bool tasksAreExamples;
  final int sortIndex;
  final List<SprawTaskDraft> tasks;
  final String? externalYaml;

  SprawDraft({
    required this.bookSlug,
    required this.slug,
    required this.uniqName,
    this.iconPath,
    required this.iconMonochrome,
    required this.name,
    required this.nameRaw,
    required this.hiddenNames,
    required this.hiddenNamesSearch,
    required this.level,
    this.comment,
    this.commentRaw,
    required this.tasksAreExamples,
    required this.sortIndex,
    required this.tasks,
    this.externalYaml,
  });

  static SprawDraft fromDir(
    Directory dir, {
    required String bookSlug,
    required String groupSlug,
    required String familySlug,
    required bool? inheritedIconsMonochrome,
    required int sortIndex,
  }) {
    final dataFile = File(p.join(dir.path, '_data.yaml'));
    final iconFile = File(p.join(dir.path, 'icon.svg'));
    final iconLinkFile = File(p.join(dir.path, 'icon.yaml'));
    final externalFile = File(p.join(dir.path, 'external.yaml'));

    if (!dataFile.existsSync()) {
      throw StateError('Missing _data.yaml in spraw directory: ${dir.path}');
    }

    final data = Map<String, dynamic>.from(readYaml(dataFile));

    final String? iconPath = iconLinkFile.existsSync()
        ? 'packages/sprawnosci_data/assets/sprawnosci/${readYaml(iconLinkFile)['link']}'
        : iconFile.existsSync()
            ? 'packages/sprawnosci_data/${iconFile.path}'
            : null;

    try {
      final level = data['level'] as int;
      final baseSlug = data['slug'] as String;
      final uniqueSlug = '${baseSlug}_$level';
      final uniqName =
          '$bookSlug${Spraw.uniqNameSepChar}$groupSlug${Spraw.uniqNameSepChar}$familySlug${Spraw.uniqNameSepChar}$uniqueSlug';

      final name = data['name'] as String;
      final hiddenNames =
          (data['hiddenNames'] as List<dynamic>?)?.cast<String>() ?? [];
      final hiddenNamesSearch =
          hiddenNames.map(searchableString).join('\n');
      final comment = data['comment'] as String?;

      final external = SprawExternal.fromFile(externalFile);

      final tasksList =
          (data['tasks'] as List<dynamic>?)?.cast<String>() ?? [];
      final tasks = <SprawTaskDraft>[
        for (int i = 0; i < tasksList.length; i++)
          SprawTaskDraft(
            uniqName: '$uniqName${SprawTask.uniqNameSepChar}$i',
            text: tasksList[i],
            textRaw: searchableString(tasksList[i]),
            index: i,
          ),
      ];

      return SprawDraft(
        bookSlug: bookSlug,
        slug: uniqueSlug,
        uniqName: uniqName,
        iconPath: iconPath,
        iconMonochrome: (data['iconMonochrome'] as bool?) ??
            inheritedIconsMonochrome ??
            false,
        name: name,
        nameRaw: searchableString(name),
        hiddenNames: hiddenNames,
        hiddenNamesSearch: hiddenNamesSearch,
        level: level,
        comment: comment,
        commentRaw: comment == null ? null : searchableString(comment),
        tasksAreExamples: (data['tasksAreExamples'] as bool?) ?? false,
        sortIndex: sortIndex,
        tasks: tasks,
        externalYaml: external?.yamlContent,
      );
    } catch (e) {
      throw StateError('Error parsing spraw data in ${dir.path}: $e');
    }
  }

  Map<String, Object?> toVersionJson() => {
        'slug': slug,
        'uniqName': uniqName,
        'iconPath': iconPath,
        'iconMonochrome': iconMonochrome,
        'name': name,
        'hiddenNames': hiddenNames,
        'level': level,
        'comment': comment,
        'tasksAreExamples': tasksAreExamples,
        'sortIndex': sortIndex,
        'tasks': [for (final t in tasks) t.text],
        'externalYaml': externalYaml,
      };
}

class SprawTaskDraft {
  final String uniqName;
  final String text;
  final String textRaw;
  final int index;

  SprawTaskDraft({
    required this.uniqName,
    required this.text,
    required this.textRaw,
    required this.index,
  });
}

/// Budowanie i sprawdzanie pliku bazy SQLite/Drift sprawności (czysty Dart).
class SprawnosciDbFile {
  SprawnosciDbFile._();

  static String versionOf(List<SprawBookDraft> books) {
    final sorted = [...books]..sort((a, b) => a.slug.compareTo(b.slug));
    final content = jsonEncode({
      'schema': SprawnosciDb.schema,
      'books': [for (final b in sorted) b.toVersionJson()],
    });
    return sha256.convert(utf8.encode(content)).toString().substring(0, 16);
  }

  static String? versionIn(String path) {
    if (!File(path).existsSync()) return null;
    try {
      final db = sqlite3.open(path, mode: OpenMode.readOnly);
      try {
        final rows = db.select(
          'SELECT value FROM sprawnosci_db_info WHERE key = ?',
          [SprawnosciDb.versionKey],
        );
        return rows.isEmpty ? null : rows.first['value'] as String;
      } finally {
        db.close();
      }
    } on SqliteException {
      return null;
    }
  }

  static Future<String> build(List<SprawBookDraft> books, String path) async {
    final version = versionOf(books);
    final file = File(path);
    if (file.existsSync()) file.deleteSync();
    file.parent.createSync(recursive: true);

    final db = SprawnosciDb(NativeDatabase(file));
    try {
      await db.transaction(() async {
        final taskRows = <SprawTasksCompanion>[];
        final externalRows = <SprawExternalsCompanion>[];

        for (final book in books) {
          final bookId = await db.into(db.sprawBooks).insert(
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
            final groupId = await db.into(db.sprawGroups).insert(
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
              final familyId = await db.into(db.sprawFamilies).insert(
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
                final sprawId = await db.into(db.spraws).insert(
                      SprawsCompanion.insert(
                        familyId: familyId,
                        bookSlug: spraw.bookSlug,
                        slug: spraw.slug,
                        uniqName: spraw.uniqName,
                        iconPath: Value(spraw.iconPath),
                        iconMonochrome: spraw.iconMonochrome,
                        name: spraw.name,
                        nameRaw: spraw.nameRaw,
                        hiddenNames: jsonEncode(spraw.hiddenNames),
                        hiddenNamesSearch: spraw.hiddenNamesSearch,
                        level: spraw.level,
                        comment: Value(spraw.comment),
                        commentRaw: Value(spraw.commentRaw),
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
        await db.writeInfo(SprawnosciDb.versionKey, version);
      });
      await db.customStatement('VACUUM');
    } finally {
      await db.close();
    }

    return version;
  }
}
