import 'package:flutter/services.dart';

/// Źródło gotowego pliku bazy sprawności (`assets/sprawnosci.db`) i jej
/// wersji (`assets/sprawnosci.version`).
class SprawnosciDbAsset {
  static const String bundledDbPath =
      'packages/sprawnosci_data/assets/sprawnosci.db';
  static const String bundledVersionPath =
      'packages/sprawnosci_data/assets/sprawnosci.version';

  final Future<String?> Function() version;
  final Future<Uint8List> Function() load;

  const SprawnosciDbAsset({required this.version, required this.load});

  /// Baza wbudowana w paczkę `sprawnosci_data`.
  factory SprawnosciDbAsset.bundled({AssetBundle? bundle}) {
    final AssetBundle source = bundle ?? rootBundle;
    return SprawnosciDbAsset(
      version: () async =>
          (await source.loadString(bundledVersionPath, cache: false)).trim(),
      load: () async =>
          (await source.load(bundledDbPath)).buffer.asUint8List(),
    );
  }

  /// Baza z bajtów w pamięci (do testów).
  factory SprawnosciDbAsset.fromBytes(Uint8List bytes, {String? version}) =>
      SprawnosciDbAsset(
        version: () async => version,
        load: () async => bytes,
      );
}
