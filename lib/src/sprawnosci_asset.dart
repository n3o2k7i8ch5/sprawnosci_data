import 'package:harcapp_core/comm_classes/bundled_db/bundled_db_asset.dart';

export 'package:harcapp_core/comm_classes/bundled_db/bundled_db_asset.dart';

/// The sprawności database file bundled in this package (built from the YAMLs
/// by `bin/generate_db.dart`) and its version.
BundledDbAsset sprawnosciAsset() => BundledDbAsset.bundled(
      dbPath: 'packages/sprawnosci_data/assets/sprawnosci.db',
      versionPath: 'packages/sprawnosci_data/assets/sprawnosci.version',
    );
