import 'dart:io';

import 'package:harcapp_core/comm_classes/text_utils.dart';
import 'package:path/path.dart' as p;
import 'package:yaml/yaml.dart';

import '../models.dart';

// The sprawności source tree (`assets/sprawnosci/<book>/group*/family*/…`)
// read into drafts — what `SprawnosciDbFile` writes to the database. Pure
// Dart with `dart:io`: generator and tests only.

Map _readYaml(File file) {
  final yaml = loadYaml(file.readAsStringSync());
  if (yaml is Map) return Map.from(yaml);
  throw StateError('Invalid YAML in ${file.path}');
}

/// Natural sort comparator that extracts numbers after a given prefix and compares them numerically.
/// Equal numbers (e.g. two `1@…` sprawności in one family) fall back to the
/// whole name, so the order does not depend on the file system's listing.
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

  final numA = int.tryParse(
    RegExp(r'^\d+').firstMatch(remainA)?.group(0) ?? '',
  );
  final numB = int.tryParse(
    RegExp(r'^\d+').firstMatch(remainB)?.group(0) ?? '',
  );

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

  final byNumber = numA.compareTo(numB);
  return byNumber != 0 ? byNumber : a.compareTo(b);
}

/// All sprawności books read from the source tree, in a fixed order (by
/// directory name) — what the generator writes to the database.
class SprawnosciYaml {
  /// Source tree, relative to the package root.
  static const String root = 'assets/sprawnosci';

  /// Shared icons and resources, not a book.
  static const String _commonDir = 'common';

  final List<SprawBookDraft> books;

  const SprawnosciYaml(this.books);

  /// Reads every book directory (one with `_data.yaml`) under [root] in
  /// [packageRoot].
  static SprawnosciYaml read(String packageRoot) {
    final rootDir = Directory(p.join(packageRoot, root));
    if (!rootDir.existsSync()) {
      throw StateError(
        'Sprawności root directory does not exist: ${rootDir.path}',
      );
    }
    final bookDirs =
        rootDir
            .listSync()
            .whereType<Directory>()
            .where((d) => p.basename(d.path) != _commonDir)
            .where((d) => File(p.join(d.path, '_data.yaml')).existsSync())
            .toList()
          ..sort((a, b) => p.basename(a.path).compareTo(p.basename(b.path)));
    return SprawnosciYaml([
      for (final dir in bookDirs) SprawBookDraft.fromDir(dir),
    ]);
  }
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

    final data = Map<String, dynamic>.from(_readYaml(dataFile));
    final bookSlug = (data['slug'] ?? p.basename(dir.path)).toString();
    final bookIconsMonochrome = data['iconsMonochrome'] as bool?;

    final groupDirs =
        dir
            .listSync()
            .whereType<Directory>()
            .where((d) => p.basename(d.path).startsWith('group'))
            .toList()
          ..sort(
            (a, b) =>
                _naturalSort(p.basename(a.path), p.basename(b.path), 'group'),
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

    final data = Map<String, dynamic>.from(_readYaml(dataFile));
    final groupSlug = data['slug'] as String;
    final groupIconsMonochrome = data['iconsMonochrome'] as bool?;

    final familyDirs =
        dir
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

    final data = Map<String, dynamic>.from(_readYaml(dataFile));
    final familySlug = data['slug'] as String;
    final familyIconsMonochrome = data['iconsMonochrome'] as bool?;

    final sprawDirs =
        dir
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
}

class SprawDraft {
  final String slug;
  final String uniqName;
  final String? iconPath;
  final bool iconMonochrome;
  final String name;
  final String nameRaw;
  final List<String> hiddenNames;
  final int level;
  final String? comment;
  final bool tasksAreExamples;
  final int sortIndex;
  final List<SprawTaskDraft> tasks;
  final String? externalYaml;

  SprawDraft({
    required this.slug,
    required this.uniqName,
    this.iconPath,
    required this.iconMonochrome,
    required this.name,
    required this.nameRaw,
    required this.hiddenNames,
    required this.level,
    this.comment,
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

    final data = Map<String, dynamic>.from(_readYaml(dataFile));

    final String? iconPath =
        iconLinkFile.existsSync()
            ? 'packages/sprawnosci_data/assets/sprawnosci/${_readYaml(iconLinkFile)['link']}'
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
      final comment = data['comment'] as String?;

      // Parsed only to fail the build on broken YAML; stored as text.
      final String? externalYaml =
          externalFile.existsSync() ? externalFile.readAsStringSync() : null;
      if (externalYaml != null) loadYaml(externalYaml);

      final tasksList = (data['tasks'] as List<dynamic>?)?.cast<String>() ?? [];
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
        slug: uniqueSlug,
        uniqName: uniqName,
        iconPath: iconPath,
        iconMonochrome:
            (data['iconMonochrome'] as bool?) ??
            inheritedIconsMonochrome ??
            false,
        name: name,
        nameRaw: searchableString(name),
        hiddenNames: hiddenNames,
        level: level,
        comment: comment,
        tasksAreExamples: (data['tasksAreExamples'] as bool?) ?? false,
        sortIndex: sortIndex,
        tasks: tasks,
        externalYaml: externalYaml,
      );
    } catch (e) {
      throw StateError('Error parsing spraw data in ${dir.path}: $e');
    }
  }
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
