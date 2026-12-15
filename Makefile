.PHONY: install
install:
	@flutter pub get
	@cp scripts/pre-commit .git/hooks/pre-commit
	@chmod +x .git/hooks/pre-commit
	@echo "Git hook installed."

# Regenerate Drift code (after editing lib/src/db/sprawnosci_db.dart)
.PHONY: generate
generate:
	@flutter pub get
	dart run build_runner build --delete-conflicting-outputs

# Import all sprawnosci books from assets/sprawnosci into assets/sprawnosci.db
.PHONY: import_spraw_books
import_spraw_books:
	@echo "Importing all sprawnosci books -> assets/sprawnosci.db"
	dart run bin/generate_db.dart build

# Verify assets/sprawnosci.db matches the YAMLs
.PHONY: check_spraw_books
check_spraw_books:
	dart run bin/generate_db.dart check

# Regenerate the asset directory list and update pubspec.yaml in place.
.PHONY: generate_assets
generate_assets:
	dart run bin/generate_assets_list.dart --update-pubspec
