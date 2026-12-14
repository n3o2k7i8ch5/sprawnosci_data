import 'dart:io';

import 'package:yaml/yaml.dart';

class SprawBook {
  final int id;
  final String slug; // e.g. zhr_harc_c_sim_2023
  final String name; // human readable
  final String? source;
  final bool male;
  final bool female;
  final bool? iconsMonochrome;

  final List<SprawGroup> groups;

  SprawBook({
    required this.id,
    required this.slug,
    required this.name,
    this.source,
    required this.male,
    required this.female,
    this.iconsMonochrome,
    List<SprawGroup>? groups,
  }) : groups = groups ?? [];

  static const Map<String, String> _taskLabels = {
    'zhr_harc_c_sim_2023': 'Wymaganie',
    'zhr_harc_d_sim_2023': 'Wymaganie',
  };

  String get taskLabel => _taskLabels[slug] ?? 'Zadanie';

  Iterable<Spraw> get allSpraws =>
      groups.expand((g) => g.families.expand((f) => f.spraws));

  List<String> get allSprawUniqNames =>
      allSpraws.map((s) => s.uniqName).toList();
}

class SprawGroup {
  final int id;
  final String slug; // e.g. obozownictwo_i_przyroda
  final String name; // human readable
  final String? description;
  final List<String> tags;
  final bool? iconsMonochrome;
  final int sortIndex;

  late final SprawBook sprawBook;
  final List<SprawFamily> families;

  SprawGroup({
    required this.id,
    required this.slug,
    required this.name,
    this.description,
    required this.tags,
    this.iconsMonochrome,
    required this.sortIndex,
    List<SprawFamily>? families,
  }) : families = families ?? [];

  Iterable<Spraw> get allSpraws => families.expand((f) => f.spraws);

  List<String> get allSprawUniqNames =>
      allSpraws.map((s) => s.uniqName).toList();
}

class SprawFamily {
  final int id;
  final String slug; // e.g. rozpalanie_ognia
  final String name;
  final List<String> tags;
  final String? fragment;
  final String? fragmentAuthor;
  final List<String> requirements;
  final List<String> notesForLeaders;
  final bool? iconsMonochrome;
  final int sortIndex;

  late final SprawGroup group;
  final List<Spraw> spraws;

  SprawFamily({
    required this.id,
    required this.slug,
    required this.name,
    required this.tags,
    this.fragment,
    this.fragmentAuthor,
    required this.requirements,
    required this.notesForLeaders,
    this.iconsMonochrome,
    required this.sortIndex,
    List<Spraw>? spraws,
  }) : spraws = spraws ?? [];
}

class Spraw {
  static const String uniqNameSepChar = '\$';

  final int id;
  final String slug; // e.g. plomien_1 (not unique across books)
  final String uniqName; // book_slug$group_slug$family_slug$spraw_slug
  final String? iconPath;
  final bool iconMonochrome;
  final String name;
  final String nameRaw;
  final List<String> hiddenNames;
  final int level;
  final String? comment;
  final String? commentRaw;
  final bool tasksAreExamples;
  final int sortIndex;

  late final SprawFamily family;
  final List<SprawTask> tasks;
  SprawExternal? external;

  Spraw({
    required this.id,
    required this.slug,
    required this.uniqName,
    this.iconPath,
    required this.iconMonochrome,
    required this.name,
    required this.nameRaw,
    required this.hiddenNames,
    required this.level,
    this.comment,
    this.commentRaw,
    required this.tasksAreExamples,
    required this.sortIndex,
    List<SprawTask>? tasks,
    this.external,
  }) : tasks = tasks ?? [];

  SprawBook get sprawBook => group.sprawBook;

  SprawGroup get group => family.group;
}

class SprawExternal {
  final int id;
  final String yamlContent;
  late final Spraw spraw;

  Map<String, dynamic>? _cachedData;

  SprawExternal({
    required this.id,
    required this.yamlContent,
  });

  static SprawExternal? fromFile(File file) {
    try {
      if (!file.existsSync()) return null;

      final content = file.readAsStringSync();
      // Validate that it's valid YAML by trying to parse it
      loadYaml(content);

      return SprawExternal(id: 0, yamlContent: content);
    } catch (e) {
      print('Error loading external.yaml: $e');
      return null;
    }
  }

  Map<String, dynamic> get data =>
      _cachedData ??= Map<String, dynamic>.from(loadYaml(yamlContent));
}

class SprawTask {
  static const String uniqNameSepChar = '@';

  final int id;
  final String uniqName; // spraw.uniqName@index
  final String text;
  final String textRaw;
  final int index;

  late final Spraw spraw;

  SprawTask({
    required this.id,
    required this.uniqName,
    required this.text,
    required this.textRaw,
    required this.index,
  });

  SprawBook get sprawBook => group.sprawBook;

  SprawGroup get group => family.group;

  SprawFamily get family => spraw.family;
}
