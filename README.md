# sprawnosci_data

Sprawności (scout proficiency badges) data, Drift models and import scripts for HarcApp.

This package was extracted from `harcapp_core` to keep the data layer separate from UI widgets. Widgets and screens continue to live in `harcapp/` and `harcapp_web/`.

## Contents

- `assets/sprawnosci/` — source data: YAML files + SVG icons per book
- `assets/sprawnosci.db` + `assets/sprawnosci.version` — compiled SQLite/Drift database and its content/schema version hash
- `lib/src/db/` — Drift schema (`SprawnosciDb`) and how it is opened in the app (copy of the bundled file) and on the web (in memory)
- `lib/src/models.dart` — domain data models (`SprawBook`, `SprawGroup`, `SprawFamily`, `Spraw`, `SprawTask`, `SprawExternal`)
- `lib/src/sprawnosci_store.dart` — `SprawnosciStore` interface + `DriftSprawnosciStore`
- `lib/src/tooling/` — YAML → drafts (`SprawBookDraft`) → database file (`SprawnosciDbFile`); generator and tests only
- `lib/src/all_spraw_book_slugs.dart` — `SprawBookSlug` enum mapping book slugs to colors/icons/org
- `bin/generate_db.dart` — CLI to rebuild (`build`) or verify (`check`) `assets/sprawnosci.db` (+ `.version`) against the YAMLs
- `bin/generate_assets_list.dart` — CLI to update the asset list in `pubspec.yaml`
- `tools/sprawnosci_converter.py` — Python tool that converts legacy Dart book data to YAML

## Public API

Import the barrel:

```dart
import 'package:sprawnosci_data/sprawnosci_data.dart';
```

## Common tasks

```bash
make install              # flutter pub get + install scripts/pre-commit
make generate             # regenerate Drift code after editing lib/src/db/sprawnosci_db.dart
make import_spraw_books   # rebuild assets/sprawnosci.db from YAMLs (only replaced when its content changes)
make check_spraw_books    # verify assets/sprawnosci.db matches the YAMLs
make generate_assets      # update the asset list in pubspec.yaml
```

`make install` also drops `scripts/pre-commit` into `.git/hooks/`. The
hook auto-rebuilds `assets/sprawnosci.db` (and re-stages it)
whenever a commit touches `assets/sprawnosci/`, the Drift schema/models, or the
importer — so the shipped DB never drifts from the source YAMLs. The database
is versioned by its content (`BundledDbFile` in `harcapp_core`, shared with the
song book) and stored in git LFS (`git lfs install`).

For the data structure and conventions, see the original notes preserved from `harcapp_core/lib/sprawnosci/README.md` (also reproduced as `DATA.md`).
