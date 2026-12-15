# Sprawności (Scout Proficiency Badges)

This module manages sprawności (scout proficiency badges) data for HarcApp. It provides a hierarchical database structure for storing and querying badge information across different scouting organizations and versions.

## Data Structure

The sprawności data is organized in a hierarchical structure:

```
SprawBook (e.g., "ZHR Harcerze 2023")
  └── SprawGroup (e.g., "Obozownictwo i przyroda")
      └── SprawFamily (e.g., "Rozpalanie ognia")
          └── Spraw (e.g., "Płomień - Level 1")
              └── SprawTask (individual requirements)
```

### Models

- **`SprawBook`** - A collection of badges from a specific organization and version (e.g., ZHR, ZHP)
- **`SprawGroup`** - A thematic grouping of badge families (e.g., camping, sports, arts)
- **`SprawFamily`** - A family of related badges at different difficulty levels
- **`Spraw`** - A specific badge at a particular level with its requirements
- **`SprawTask`** - An individual requirement/task for earning a badge

### Key Fields

- **`slug`** - A URL-friendly identifier (not globally unique, can repeat across books)
- **`uniqName`** - A globally unique identifier combining the full hierarchy path
  - Format: `book_slug$group_slug$family_slug$spraw_slug`
  - Example: `zhr_harc_c_sim_2023$obozownictwo$rozpalanie_ognia$plomien_1`

## Source Data

Sprawności data is stored in YAML files under `assets/sprawnosci/`:

```
assets/sprawnosci/
├── zhp_harc_sim_2022/          # Book directory
│   ├── _data.yaml              # Book metadata
│   └── group1@wyrobienie/      # Group directory
│       ├── _data.yaml          # Group metadata
│       └── family1@harcerz/    # Family directory
│           ├── _data.yaml      # Family metadata
│           └── 1@harcerz$1/    # Spraw directory (level 1)
│               └── _data.yaml  # Spraw data with tasks
└── common/                     # Shared resources (excluded from import)
```

## Importing Data

### Quick Start

To rebuild the database from the YAMLs:

```bash
make import_spraw_books
```

This will:
1. Load all book directories from `assets/sprawnosci/` (except `common/`)
2. Build a fresh SQLite file next to `assets/sprawnosci.db`
3. Version it by its content (a hash of its schema and rows)
4. Replace `assets/sprawnosci.db` and `assets/sprawnosci.version` only when that version changed
5. Display statistics about the imported data

To check that the committed database matches the YAMLs:

```bash
make check_spraw_books
```

### Import Process

1. **`SprawnosciYaml.read()`** / **`SprawBookDraft.fromDir()`** (`lib/src/tooling/sprawnosci_yaml.dart`) - reads every book and its hierarchy from the filesystem into drafts (computes unique names and search fields, validates `external.yaml`)
2. **`SprawnosciDbFile.update()`** (`lib/src/tooling/sprawnosci_db_file.dart`) - writes the drafts to the Drift schema and versions the file (`BundledDbFile` from `harcapp_core`, shared with the song book)

### After Import

When the database changed, the generator displays statistics:

```
Written assets/sprawnosci.db (4484.0 KB)
Version:   5911ba71e5842af1
Books:     7
Groups:    81
Families:  635
Spraws:    1960
Tasks:     8634
Externals: 743
```

## Code Organization

- **`lib/src/models.dart`** - plain domain models (no loading logic)
- **`lib/src/db/`** - Drift schema and how the app (copy of the bundled file) or the web (in memory) opens it
- **`lib/src/sprawnosci_store.dart`** - `SprawnosciStore`: the read API the app uses
- **`lib/src/tooling/`** - YAML → drafts → database file (generator and tests only)
- **`bin/generate_db.dart`** - CLI: `build` and `check`

## Querying Data

The app opens the store once and reads everything synchronously:

```dart
final store = DriftSprawnosciStore.bundled(path: '<documents>/sprawnosci.db');
await store.open();

store.sprawByUniqName('zhr_harc_c_sim_2023\$obozownictwo\$rozpalanie_ognia\$plomien_1');
store.bookBySlug('zhp_harc_sim_2022')?.allSpraws;  // book → group → family → spraw
store.sprawsByMinLevel(2);                          // level >= 2 or level 0
store.search('zhp_harc_sim_2022', 'płomień');       // name → hidden names → tasks
```

## Development

### Regenerate Drift code

After modifying `lib/src/db/sprawnosci_db.dart`:

```bash
make generate
```

### Add New Book

1. Create a new directory under `assets/sprawnosci/`
2. Add `_data.yaml` with book metadata (slug, name, male, female)
3. Organize groups, families, and spraws in subdirectories
4. Follow the naming convention: `groupN@slug`, `familyN@slug`, `N@slug$level`
5. Run `make import_spraw_books`

## Important Notes

- The `common/` directory is excluded from imports (used for shared icons/resources)
- Slugs are made unique per family by appending the level (e.g., `plomien_1`, `plomien_2`)
- The same sprawność can appear in multiple books with different requirements
- Names and task texts have `*Raw` search forms (`searchableString`: lower case, no Polish diacritics)
