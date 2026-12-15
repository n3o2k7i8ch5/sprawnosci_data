import 'package:yaml/yaml.dart';

/// Sprawności read straight from this package's YAML assets (no database, so
/// it also works without SQLite). Shared by HarcApp Web, which shows them, and its
/// deploy-time page generator, which writes them as text for search engines —
/// both must see the same books, order and content.

/// Where the assets live, as an app's asset bundle names them.
const String sprawAssetsBase = 'packages/sprawnosci_data/assets/sprawnosci';

const String sprawBookZhrHarcC2023 = 'zhr_harc_c_sim_2023';
const String sprawBookZhrHarcD2023 = 'zhr_harc_d_sim_2023';

/// The books HarcApp Web shows, in its order; the first is the default.
const List<String> sprawWebBookSlugs = [
  sprawBookZhrHarcC2023,
  sprawBookZhrHarcD2023,
];

/// Loads an asset's text by its path (e.g. `$sprawAssetsBase/...`).
typedef SprawAssetLoader = Future<String> Function(String path);

class SprawAssets {
  /// All asset paths available (an app's asset manifest, or files on disk).
  final Set<String> assets;
  final SprawAssetLoader load;

  const SprawAssets(this.assets, this.load);

  Future<SprawAssetBook> loadBook(String bookSlug) =>
      SprawAssetBook._load(this, '$sprawAssetsBase/$bookSlug');

  Future<YamlMap> _yaml(String path) async {
    if (!assets.contains(path)) throw StateError('Asset not found: $path');
    final parsed = loadYaml(await load(path));
    if (parsed is YamlMap) return parsed;
    throw StateError('YAML at $path is not a map');
  }

  /// Subdirectories of [dir] holding a _data.yaml whose name passes
  /// [accept], sorted by path.
  List<String> _subdirs(String dir, bool Function(String name) accept) {
    final depth = dir.split('/').length;
    return assets
        .where((p) {
          if (!p.startsWith('$dir/') || !p.endsWith('/_data.yaml')) return false;
          final parts = p.split('/');
          return parts.length == depth + 2 && accept(parts[depth]);
        })
        .map((p) => p.substring(0, p.length - '/_data.yaml'.length))
        .toList()
      ..sort();
  }
}

String _slug(YamlMap data, String dir) =>
    data['id'] ?? data['slug'] ?? (throw StateError('Missing id in: $dir'));

String _name(YamlMap data, String dir) =>
    data['name'] ?? (throw StateError('Missing name in: $dir'));

class SprawAssetBook {
  final String slug;
  final String name;
  final String? source;
  final List<SprawAssetGroup> groups;

  SprawAssetBook({
    required this.slug,
    required this.name,
    this.source,
    required this.groups,
  });

  static Future<SprawAssetBook> _load(SprawAssets a, String dir) async {
    final data = await a._yaml('$dir/_data.yaml');
    final groups = await Future.wait(a
        ._subdirs(dir, (n) => n.startsWith('group'))
        .map((d) => SprawAssetGroup._load(a, d)));
    return SprawAssetBook(
      slug: _slug(data, dir),
      name: _name(data, dir),
      source: data['source'] as String?,
      groups: groups,
    );
  }
}

class SprawAssetGroup {
  final String slug;
  final String name;
  final List<SprawAssetFamily> families;

  SprawAssetGroup({
    required this.slug,
    required this.name,
    required this.families,
  });

  static Future<SprawAssetGroup> _load(SprawAssets a, String dir) async {
    final data = await a._yaml('$dir/_data.yaml');
    final families = await Future.wait(a
        ._subdirs(dir, (n) => n.startsWith('family'))
        .map((d) => SprawAssetFamily._load(a, d)));
    return SprawAssetGroup(
      slug: _slug(data, dir),
      name: _name(data, dir),
      families: families,
    );
  }
}

class SprawAssetFamily {
  final String slug;
  final String name;
  final List<String> tags;
  final String fragment;
  final String fragmentAuthor;
  final List<SprawAssetItem> items;

  SprawAssetFamily({
    required this.slug,
    required this.name,
    required this.tags,
    required this.fragment,
    required this.fragmentAuthor,
    required this.items,
  });

  /// The items as shown: by level, then by name.
  List<SprawAssetItem> get itemsByLevel => [...items]
    ..sort((a, b) {
      final byLevel = a.level.compareTo(b.level);
      if (byLevel != 0) return byLevel;
      return a.name.compareTo(b.name);
    });

  static Future<SprawAssetFamily> _load(SprawAssets a, String dir) async {
    final data = await a._yaml('$dir/_data.yaml');
    final items = await Future.wait(a
        ._subdirs(dir, (n) => RegExp(r'^\d+@').hasMatch(n))
        .map((d) => SprawAssetItem._load(a, d)));
    return SprawAssetFamily(
      slug: _slug(data, dir),
      name: data['name'],
      tags: data['tags'].toList().cast<String>(),
      fragment: data['fragment'] ?? '',
      fragmentAuthor: data['fragmentAuthor'] ?? '',
      items: items,
    );
  }
}

class SprawAssetItem {
  final String slug;
  final String iconPath; // asset path
  final String name;
  final int level;
  final List<String> tasks;

  SprawAssetItem({
    required this.slug,
    required this.iconPath,
    required this.name,
    required this.level,
    required this.tasks,
  });

  static Future<SprawAssetItem> _load(SprawAssets a, String dir) async {
    final data = await a._yaml('$dir/_data.yaml');

    // The icon comes from icon.yaml -> link, or is icon.svg.
    final iconYamlPath = '$dir/icon.yaml';
    final iconSvgPath = '$dir/icon.svg';
    final String iconPath;
    if (a.assets.contains(iconYamlPath)) {
      final iconYaml = await a._yaml(iconYamlPath);
      iconPath = _normalizeIconLink((iconYaml['link'] ?? '').toString());
    } else if (a.assets.contains(iconSvgPath)) {
      iconPath = iconSvgPath;
    } else {
      throw StateError('Missing icon file in: $dir');
    }

    return SprawAssetItem(
      slug: _slug(data, dir),
      iconPath: iconPath,
      name: _name(data, dir),
      level: data['level'],
      tasks: data['tasks'].toList().cast<String>(),
    );
  }
}

String _normalizeIconLink(String link) {
  if (link.isEmpty) return '';
  // Some content uses common_new/ — normalize to common/.
  if (link.startsWith('common_new/')) {
    link = link.replaceFirst('common_new/', 'common/');
  }
  // Already an asset path.
  if (link.startsWith('packages/') || link.startsWith('assets/')) return link;
  // Otherwise relative to the sprawności root.
  return '$sprawAssetsBase/$link';
}
