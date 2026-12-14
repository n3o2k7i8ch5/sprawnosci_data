// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sprawnosci_db.dart';

// ignore_for_file: type=lint
class $SprawBooksTable extends SprawBooks
    with TableInfo<$SprawBooksTable, SprawBookRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SprawBooksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _slugMeta = const VerificationMeta('slug');
  @override
  late final GeneratedColumn<String> slug = GeneratedColumn<String>(
    'slug',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _maleMeta = const VerificationMeta('male');
  @override
  late final GeneratedColumn<bool> male = GeneratedColumn<bool>(
    'male',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("male" IN (0, 1))',
    ),
  );
  static const VerificationMeta _femaleMeta = const VerificationMeta('female');
  @override
  late final GeneratedColumn<bool> female = GeneratedColumn<bool>(
    'female',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("female" IN (0, 1))',
    ),
  );
  static const VerificationMeta _iconsMonochromeMeta = const VerificationMeta(
    'iconsMonochrome',
  );
  @override
  late final GeneratedColumn<bool> iconsMonochrome = GeneratedColumn<bool>(
    'icons_monochrome',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("icons_monochrome" IN (0, 1))',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    slug,
    name,
    source,
    male,
    female,
    iconsMonochrome,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'spraw_books';
  @override
  VerificationContext validateIntegrity(
    Insertable<SprawBookRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('slug')) {
      context.handle(
        _slugMeta,
        slug.isAcceptableOrUnknown(data['slug']!, _slugMeta),
      );
    } else if (isInserting) {
      context.missing(_slugMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    if (data.containsKey('male')) {
      context.handle(
        _maleMeta,
        male.isAcceptableOrUnknown(data['male']!, _maleMeta),
      );
    } else if (isInserting) {
      context.missing(_maleMeta);
    }
    if (data.containsKey('female')) {
      context.handle(
        _femaleMeta,
        female.isAcceptableOrUnknown(data['female']!, _femaleMeta),
      );
    } else if (isInserting) {
      context.missing(_femaleMeta);
    }
    if (data.containsKey('icons_monochrome')) {
      context.handle(
        _iconsMonochromeMeta,
        iconsMonochrome.isAcceptableOrUnknown(
          data['icons_monochrome']!,
          _iconsMonochromeMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SprawBookRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SprawBookRow(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      slug:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}slug'],
          )!,
      name:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}name'],
          )!,
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      ),
      male:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}male'],
          )!,
      female:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}female'],
          )!,
      iconsMonochrome: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}icons_monochrome'],
      ),
    );
  }

  @override
  $SprawBooksTable createAlias(String alias) {
    return $SprawBooksTable(attachedDatabase, alias);
  }
}

class SprawBookRow extends DataClass implements Insertable<SprawBookRow> {
  final int id;
  final String slug;
  final String name;
  final String? source;
  final bool male;
  final bool female;
  final bool? iconsMonochrome;
  const SprawBookRow({
    required this.id,
    required this.slug,
    required this.name,
    this.source,
    required this.male,
    required this.female,
    this.iconsMonochrome,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['slug'] = Variable<String>(slug);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || source != null) {
      map['source'] = Variable<String>(source);
    }
    map['male'] = Variable<bool>(male);
    map['female'] = Variable<bool>(female);
    if (!nullToAbsent || iconsMonochrome != null) {
      map['icons_monochrome'] = Variable<bool>(iconsMonochrome);
    }
    return map;
  }

  SprawBooksCompanion toCompanion(bool nullToAbsent) {
    return SprawBooksCompanion(
      id: Value(id),
      slug: Value(slug),
      name: Value(name),
      source:
          source == null && nullToAbsent ? const Value.absent() : Value(source),
      male: Value(male),
      female: Value(female),
      iconsMonochrome:
          iconsMonochrome == null && nullToAbsent
              ? const Value.absent()
              : Value(iconsMonochrome),
    );
  }

  factory SprawBookRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SprawBookRow(
      id: serializer.fromJson<int>(json['id']),
      slug: serializer.fromJson<String>(json['slug']),
      name: serializer.fromJson<String>(json['name']),
      source: serializer.fromJson<String?>(json['source']),
      male: serializer.fromJson<bool>(json['male']),
      female: serializer.fromJson<bool>(json['female']),
      iconsMonochrome: serializer.fromJson<bool?>(json['iconsMonochrome']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'slug': serializer.toJson<String>(slug),
      'name': serializer.toJson<String>(name),
      'source': serializer.toJson<String?>(source),
      'male': serializer.toJson<bool>(male),
      'female': serializer.toJson<bool>(female),
      'iconsMonochrome': serializer.toJson<bool?>(iconsMonochrome),
    };
  }

  SprawBookRow copyWith({
    int? id,
    String? slug,
    String? name,
    Value<String?> source = const Value.absent(),
    bool? male,
    bool? female,
    Value<bool?> iconsMonochrome = const Value.absent(),
  }) => SprawBookRow(
    id: id ?? this.id,
    slug: slug ?? this.slug,
    name: name ?? this.name,
    source: source.present ? source.value : this.source,
    male: male ?? this.male,
    female: female ?? this.female,
    iconsMonochrome:
        iconsMonochrome.present ? iconsMonochrome.value : this.iconsMonochrome,
  );
  SprawBookRow copyWithCompanion(SprawBooksCompanion data) {
    return SprawBookRow(
      id: data.id.present ? data.id.value : this.id,
      slug: data.slug.present ? data.slug.value : this.slug,
      name: data.name.present ? data.name.value : this.name,
      source: data.source.present ? data.source.value : this.source,
      male: data.male.present ? data.male.value : this.male,
      female: data.female.present ? data.female.value : this.female,
      iconsMonochrome:
          data.iconsMonochrome.present
              ? data.iconsMonochrome.value
              : this.iconsMonochrome,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SprawBookRow(')
          ..write('id: $id, ')
          ..write('slug: $slug, ')
          ..write('name: $name, ')
          ..write('source: $source, ')
          ..write('male: $male, ')
          ..write('female: $female, ')
          ..write('iconsMonochrome: $iconsMonochrome')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, slug, name, source, male, female, iconsMonochrome);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SprawBookRow &&
          other.id == this.id &&
          other.slug == this.slug &&
          other.name == this.name &&
          other.source == this.source &&
          other.male == this.male &&
          other.female == this.female &&
          other.iconsMonochrome == this.iconsMonochrome);
}

class SprawBooksCompanion extends UpdateCompanion<SprawBookRow> {
  final Value<int> id;
  final Value<String> slug;
  final Value<String> name;
  final Value<String?> source;
  final Value<bool> male;
  final Value<bool> female;
  final Value<bool?> iconsMonochrome;
  const SprawBooksCompanion({
    this.id = const Value.absent(),
    this.slug = const Value.absent(),
    this.name = const Value.absent(),
    this.source = const Value.absent(),
    this.male = const Value.absent(),
    this.female = const Value.absent(),
    this.iconsMonochrome = const Value.absent(),
  });
  SprawBooksCompanion.insert({
    this.id = const Value.absent(),
    required String slug,
    required String name,
    this.source = const Value.absent(),
    required bool male,
    required bool female,
    this.iconsMonochrome = const Value.absent(),
  }) : slug = Value(slug),
       name = Value(name),
       male = Value(male),
       female = Value(female);
  static Insertable<SprawBookRow> custom({
    Expression<int>? id,
    Expression<String>? slug,
    Expression<String>? name,
    Expression<String>? source,
    Expression<bool>? male,
    Expression<bool>? female,
    Expression<bool>? iconsMonochrome,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (slug != null) 'slug': slug,
      if (name != null) 'name': name,
      if (source != null) 'source': source,
      if (male != null) 'male': male,
      if (female != null) 'female': female,
      if (iconsMonochrome != null) 'icons_monochrome': iconsMonochrome,
    });
  }

  SprawBooksCompanion copyWith({
    Value<int>? id,
    Value<String>? slug,
    Value<String>? name,
    Value<String?>? source,
    Value<bool>? male,
    Value<bool>? female,
    Value<bool?>? iconsMonochrome,
  }) {
    return SprawBooksCompanion(
      id: id ?? this.id,
      slug: slug ?? this.slug,
      name: name ?? this.name,
      source: source ?? this.source,
      male: male ?? this.male,
      female: female ?? this.female,
      iconsMonochrome: iconsMonochrome ?? this.iconsMonochrome,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (slug.present) {
      map['slug'] = Variable<String>(slug.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (male.present) {
      map['male'] = Variable<bool>(male.value);
    }
    if (female.present) {
      map['female'] = Variable<bool>(female.value);
    }
    if (iconsMonochrome.present) {
      map['icons_monochrome'] = Variable<bool>(iconsMonochrome.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SprawBooksCompanion(')
          ..write('id: $id, ')
          ..write('slug: $slug, ')
          ..write('name: $name, ')
          ..write('source: $source, ')
          ..write('male: $male, ')
          ..write('female: $female, ')
          ..write('iconsMonochrome: $iconsMonochrome')
          ..write(')'))
        .toString();
  }
}

class $SprawGroupsTable extends SprawGroups
    with TableInfo<$SprawGroupsTable, SprawGroupRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SprawGroupsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _bookIdMeta = const VerificationMeta('bookId');
  @override
  late final GeneratedColumn<int> bookId = GeneratedColumn<int>(
    'book_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES spraw_books (id)',
    ),
  );
  static const VerificationMeta _slugMeta = const VerificationMeta('slug');
  @override
  late final GeneratedColumn<String> slug = GeneratedColumn<String>(
    'slug',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tagsMeta = const VerificationMeta('tags');
  @override
  late final GeneratedColumn<String> tags = GeneratedColumn<String>(
    'tags',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _iconsMonochromeMeta = const VerificationMeta(
    'iconsMonochrome',
  );
  @override
  late final GeneratedColumn<bool> iconsMonochrome = GeneratedColumn<bool>(
    'icons_monochrome',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("icons_monochrome" IN (0, 1))',
    ),
  );
  static const VerificationMeta _sortIndexMeta = const VerificationMeta(
    'sortIndex',
  );
  @override
  late final GeneratedColumn<int> sortIndex = GeneratedColumn<int>(
    'sort_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    bookId,
    slug,
    name,
    description,
    tags,
    iconsMonochrome,
    sortIndex,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'spraw_groups';
  @override
  VerificationContext validateIntegrity(
    Insertable<SprawGroupRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('book_id')) {
      context.handle(
        _bookIdMeta,
        bookId.isAcceptableOrUnknown(data['book_id']!, _bookIdMeta),
      );
    } else if (isInserting) {
      context.missing(_bookIdMeta);
    }
    if (data.containsKey('slug')) {
      context.handle(
        _slugMeta,
        slug.isAcceptableOrUnknown(data['slug']!, _slugMeta),
      );
    } else if (isInserting) {
      context.missing(_slugMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('tags')) {
      context.handle(
        _tagsMeta,
        tags.isAcceptableOrUnknown(data['tags']!, _tagsMeta),
      );
    } else if (isInserting) {
      context.missing(_tagsMeta);
    }
    if (data.containsKey('icons_monochrome')) {
      context.handle(
        _iconsMonochromeMeta,
        iconsMonochrome.isAcceptableOrUnknown(
          data['icons_monochrome']!,
          _iconsMonochromeMeta,
        ),
      );
    }
    if (data.containsKey('sort_index')) {
      context.handle(
        _sortIndexMeta,
        sortIndex.isAcceptableOrUnknown(data['sort_index']!, _sortIndexMeta),
      );
    } else if (isInserting) {
      context.missing(_sortIndexMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SprawGroupRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SprawGroupRow(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      bookId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}book_id'],
          )!,
      slug:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}slug'],
          )!,
      name:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}name'],
          )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      tags:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}tags'],
          )!,
      iconsMonochrome: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}icons_monochrome'],
      ),
      sortIndex:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}sort_index'],
          )!,
    );
  }

  @override
  $SprawGroupsTable createAlias(String alias) {
    return $SprawGroupsTable(attachedDatabase, alias);
  }
}

class SprawGroupRow extends DataClass implements Insertable<SprawGroupRow> {
  final int id;
  final int bookId;
  final String slug;
  final String name;
  final String? description;

  /// JSON-encoded `List<String>`.
  final String tags;
  final bool? iconsMonochrome;
  final int sortIndex;
  const SprawGroupRow({
    required this.id,
    required this.bookId,
    required this.slug,
    required this.name,
    this.description,
    required this.tags,
    this.iconsMonochrome,
    required this.sortIndex,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['book_id'] = Variable<int>(bookId);
    map['slug'] = Variable<String>(slug);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['tags'] = Variable<String>(tags);
    if (!nullToAbsent || iconsMonochrome != null) {
      map['icons_monochrome'] = Variable<bool>(iconsMonochrome);
    }
    map['sort_index'] = Variable<int>(sortIndex);
    return map;
  }

  SprawGroupsCompanion toCompanion(bool nullToAbsent) {
    return SprawGroupsCompanion(
      id: Value(id),
      bookId: Value(bookId),
      slug: Value(slug),
      name: Value(name),
      description:
          description == null && nullToAbsent
              ? const Value.absent()
              : Value(description),
      tags: Value(tags),
      iconsMonochrome:
          iconsMonochrome == null && nullToAbsent
              ? const Value.absent()
              : Value(iconsMonochrome),
      sortIndex: Value(sortIndex),
    );
  }

  factory SprawGroupRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SprawGroupRow(
      id: serializer.fromJson<int>(json['id']),
      bookId: serializer.fromJson<int>(json['bookId']),
      slug: serializer.fromJson<String>(json['slug']),
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String?>(json['description']),
      tags: serializer.fromJson<String>(json['tags']),
      iconsMonochrome: serializer.fromJson<bool?>(json['iconsMonochrome']),
      sortIndex: serializer.fromJson<int>(json['sortIndex']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'bookId': serializer.toJson<int>(bookId),
      'slug': serializer.toJson<String>(slug),
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String?>(description),
      'tags': serializer.toJson<String>(tags),
      'iconsMonochrome': serializer.toJson<bool?>(iconsMonochrome),
      'sortIndex': serializer.toJson<int>(sortIndex),
    };
  }

  SprawGroupRow copyWith({
    int? id,
    int? bookId,
    String? slug,
    String? name,
    Value<String?> description = const Value.absent(),
    String? tags,
    Value<bool?> iconsMonochrome = const Value.absent(),
    int? sortIndex,
  }) => SprawGroupRow(
    id: id ?? this.id,
    bookId: bookId ?? this.bookId,
    slug: slug ?? this.slug,
    name: name ?? this.name,
    description: description.present ? description.value : this.description,
    tags: tags ?? this.tags,
    iconsMonochrome:
        iconsMonochrome.present ? iconsMonochrome.value : this.iconsMonochrome,
    sortIndex: sortIndex ?? this.sortIndex,
  );
  SprawGroupRow copyWithCompanion(SprawGroupsCompanion data) {
    return SprawGroupRow(
      id: data.id.present ? data.id.value : this.id,
      bookId: data.bookId.present ? data.bookId.value : this.bookId,
      slug: data.slug.present ? data.slug.value : this.slug,
      name: data.name.present ? data.name.value : this.name,
      description:
          data.description.present ? data.description.value : this.description,
      tags: data.tags.present ? data.tags.value : this.tags,
      iconsMonochrome:
          data.iconsMonochrome.present
              ? data.iconsMonochrome.value
              : this.iconsMonochrome,
      sortIndex: data.sortIndex.present ? data.sortIndex.value : this.sortIndex,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SprawGroupRow(')
          ..write('id: $id, ')
          ..write('bookId: $bookId, ')
          ..write('slug: $slug, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('tags: $tags, ')
          ..write('iconsMonochrome: $iconsMonochrome, ')
          ..write('sortIndex: $sortIndex')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    bookId,
    slug,
    name,
    description,
    tags,
    iconsMonochrome,
    sortIndex,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SprawGroupRow &&
          other.id == this.id &&
          other.bookId == this.bookId &&
          other.slug == this.slug &&
          other.name == this.name &&
          other.description == this.description &&
          other.tags == this.tags &&
          other.iconsMonochrome == this.iconsMonochrome &&
          other.sortIndex == this.sortIndex);
}

class SprawGroupsCompanion extends UpdateCompanion<SprawGroupRow> {
  final Value<int> id;
  final Value<int> bookId;
  final Value<String> slug;
  final Value<String> name;
  final Value<String?> description;
  final Value<String> tags;
  final Value<bool?> iconsMonochrome;
  final Value<int> sortIndex;
  const SprawGroupsCompanion({
    this.id = const Value.absent(),
    this.bookId = const Value.absent(),
    this.slug = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.tags = const Value.absent(),
    this.iconsMonochrome = const Value.absent(),
    this.sortIndex = const Value.absent(),
  });
  SprawGroupsCompanion.insert({
    this.id = const Value.absent(),
    required int bookId,
    required String slug,
    required String name,
    this.description = const Value.absent(),
    required String tags,
    this.iconsMonochrome = const Value.absent(),
    required int sortIndex,
  }) : bookId = Value(bookId),
       slug = Value(slug),
       name = Value(name),
       tags = Value(tags),
       sortIndex = Value(sortIndex);
  static Insertable<SprawGroupRow> custom({
    Expression<int>? id,
    Expression<int>? bookId,
    Expression<String>? slug,
    Expression<String>? name,
    Expression<String>? description,
    Expression<String>? tags,
    Expression<bool>? iconsMonochrome,
    Expression<int>? sortIndex,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (bookId != null) 'book_id': bookId,
      if (slug != null) 'slug': slug,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (tags != null) 'tags': tags,
      if (iconsMonochrome != null) 'icons_monochrome': iconsMonochrome,
      if (sortIndex != null) 'sort_index': sortIndex,
    });
  }

  SprawGroupsCompanion copyWith({
    Value<int>? id,
    Value<int>? bookId,
    Value<String>? slug,
    Value<String>? name,
    Value<String?>? description,
    Value<String>? tags,
    Value<bool?>? iconsMonochrome,
    Value<int>? sortIndex,
  }) {
    return SprawGroupsCompanion(
      id: id ?? this.id,
      bookId: bookId ?? this.bookId,
      slug: slug ?? this.slug,
      name: name ?? this.name,
      description: description ?? this.description,
      tags: tags ?? this.tags,
      iconsMonochrome: iconsMonochrome ?? this.iconsMonochrome,
      sortIndex: sortIndex ?? this.sortIndex,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (bookId.present) {
      map['book_id'] = Variable<int>(bookId.value);
    }
    if (slug.present) {
      map['slug'] = Variable<String>(slug.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (tags.present) {
      map['tags'] = Variable<String>(tags.value);
    }
    if (iconsMonochrome.present) {
      map['icons_monochrome'] = Variable<bool>(iconsMonochrome.value);
    }
    if (sortIndex.present) {
      map['sort_index'] = Variable<int>(sortIndex.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SprawGroupsCompanion(')
          ..write('id: $id, ')
          ..write('bookId: $bookId, ')
          ..write('slug: $slug, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('tags: $tags, ')
          ..write('iconsMonochrome: $iconsMonochrome, ')
          ..write('sortIndex: $sortIndex')
          ..write(')'))
        .toString();
  }
}

class $SprawFamiliesTable extends SprawFamilies
    with TableInfo<$SprawFamiliesTable, SprawFamilyRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SprawFamiliesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _groupIdMeta = const VerificationMeta(
    'groupId',
  );
  @override
  late final GeneratedColumn<int> groupId = GeneratedColumn<int>(
    'group_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES spraw_groups (id)',
    ),
  );
  static const VerificationMeta _slugMeta = const VerificationMeta('slug');
  @override
  late final GeneratedColumn<String> slug = GeneratedColumn<String>(
    'slug',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tagsMeta = const VerificationMeta('tags');
  @override
  late final GeneratedColumn<String> tags = GeneratedColumn<String>(
    'tags',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fragmentMeta = const VerificationMeta(
    'fragment',
  );
  @override
  late final GeneratedColumn<String> fragment = GeneratedColumn<String>(
    'fragment',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fragmentAuthorMeta = const VerificationMeta(
    'fragmentAuthor',
  );
  @override
  late final GeneratedColumn<String> fragmentAuthor = GeneratedColumn<String>(
    'fragment_author',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _requirementsMeta = const VerificationMeta(
    'requirements',
  );
  @override
  late final GeneratedColumn<String> requirements = GeneratedColumn<String>(
    'requirements',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notesForLeadersMeta = const VerificationMeta(
    'notesForLeaders',
  );
  @override
  late final GeneratedColumn<String> notesForLeaders = GeneratedColumn<String>(
    'notes_for_leaders',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _iconsMonochromeMeta = const VerificationMeta(
    'iconsMonochrome',
  );
  @override
  late final GeneratedColumn<bool> iconsMonochrome = GeneratedColumn<bool>(
    'icons_monochrome',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("icons_monochrome" IN (0, 1))',
    ),
  );
  static const VerificationMeta _sortIndexMeta = const VerificationMeta(
    'sortIndex',
  );
  @override
  late final GeneratedColumn<int> sortIndex = GeneratedColumn<int>(
    'sort_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    groupId,
    slug,
    name,
    tags,
    fragment,
    fragmentAuthor,
    requirements,
    notesForLeaders,
    iconsMonochrome,
    sortIndex,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'spraw_families';
  @override
  VerificationContext validateIntegrity(
    Insertable<SprawFamilyRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('group_id')) {
      context.handle(
        _groupIdMeta,
        groupId.isAcceptableOrUnknown(data['group_id']!, _groupIdMeta),
      );
    } else if (isInserting) {
      context.missing(_groupIdMeta);
    }
    if (data.containsKey('slug')) {
      context.handle(
        _slugMeta,
        slug.isAcceptableOrUnknown(data['slug']!, _slugMeta),
      );
    } else if (isInserting) {
      context.missing(_slugMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('tags')) {
      context.handle(
        _tagsMeta,
        tags.isAcceptableOrUnknown(data['tags']!, _tagsMeta),
      );
    } else if (isInserting) {
      context.missing(_tagsMeta);
    }
    if (data.containsKey('fragment')) {
      context.handle(
        _fragmentMeta,
        fragment.isAcceptableOrUnknown(data['fragment']!, _fragmentMeta),
      );
    }
    if (data.containsKey('fragment_author')) {
      context.handle(
        _fragmentAuthorMeta,
        fragmentAuthor.isAcceptableOrUnknown(
          data['fragment_author']!,
          _fragmentAuthorMeta,
        ),
      );
    }
    if (data.containsKey('requirements')) {
      context.handle(
        _requirementsMeta,
        requirements.isAcceptableOrUnknown(
          data['requirements']!,
          _requirementsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_requirementsMeta);
    }
    if (data.containsKey('notes_for_leaders')) {
      context.handle(
        _notesForLeadersMeta,
        notesForLeaders.isAcceptableOrUnknown(
          data['notes_for_leaders']!,
          _notesForLeadersMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_notesForLeadersMeta);
    }
    if (data.containsKey('icons_monochrome')) {
      context.handle(
        _iconsMonochromeMeta,
        iconsMonochrome.isAcceptableOrUnknown(
          data['icons_monochrome']!,
          _iconsMonochromeMeta,
        ),
      );
    }
    if (data.containsKey('sort_index')) {
      context.handle(
        _sortIndexMeta,
        sortIndex.isAcceptableOrUnknown(data['sort_index']!, _sortIndexMeta),
      );
    } else if (isInserting) {
      context.missing(_sortIndexMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SprawFamilyRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SprawFamilyRow(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      groupId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}group_id'],
          )!,
      slug:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}slug'],
          )!,
      name:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}name'],
          )!,
      tags:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}tags'],
          )!,
      fragment: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fragment'],
      ),
      fragmentAuthor: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fragment_author'],
      ),
      requirements:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}requirements'],
          )!,
      notesForLeaders:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}notes_for_leaders'],
          )!,
      iconsMonochrome: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}icons_monochrome'],
      ),
      sortIndex:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}sort_index'],
          )!,
    );
  }

  @override
  $SprawFamiliesTable createAlias(String alias) {
    return $SprawFamiliesTable(attachedDatabase, alias);
  }
}

class SprawFamilyRow extends DataClass implements Insertable<SprawFamilyRow> {
  final int id;
  final int groupId;
  final String slug;
  final String name;

  /// JSON-encoded `List<String>`.
  final String tags;
  final String? fragment;
  final String? fragmentAuthor;

  /// JSON-encoded `List<String>`.
  final String requirements;

  /// JSON-encoded `List<String>`.
  final String notesForLeaders;
  final bool? iconsMonochrome;
  final int sortIndex;
  const SprawFamilyRow({
    required this.id,
    required this.groupId,
    required this.slug,
    required this.name,
    required this.tags,
    this.fragment,
    this.fragmentAuthor,
    required this.requirements,
    required this.notesForLeaders,
    this.iconsMonochrome,
    required this.sortIndex,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['group_id'] = Variable<int>(groupId);
    map['slug'] = Variable<String>(slug);
    map['name'] = Variable<String>(name);
    map['tags'] = Variable<String>(tags);
    if (!nullToAbsent || fragment != null) {
      map['fragment'] = Variable<String>(fragment);
    }
    if (!nullToAbsent || fragmentAuthor != null) {
      map['fragment_author'] = Variable<String>(fragmentAuthor);
    }
    map['requirements'] = Variable<String>(requirements);
    map['notes_for_leaders'] = Variable<String>(notesForLeaders);
    if (!nullToAbsent || iconsMonochrome != null) {
      map['icons_monochrome'] = Variable<bool>(iconsMonochrome);
    }
    map['sort_index'] = Variable<int>(sortIndex);
    return map;
  }

  SprawFamiliesCompanion toCompanion(bool nullToAbsent) {
    return SprawFamiliesCompanion(
      id: Value(id),
      groupId: Value(groupId),
      slug: Value(slug),
      name: Value(name),
      tags: Value(tags),
      fragment:
          fragment == null && nullToAbsent
              ? const Value.absent()
              : Value(fragment),
      fragmentAuthor:
          fragmentAuthor == null && nullToAbsent
              ? const Value.absent()
              : Value(fragmentAuthor),
      requirements: Value(requirements),
      notesForLeaders: Value(notesForLeaders),
      iconsMonochrome:
          iconsMonochrome == null && nullToAbsent
              ? const Value.absent()
              : Value(iconsMonochrome),
      sortIndex: Value(sortIndex),
    );
  }

  factory SprawFamilyRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SprawFamilyRow(
      id: serializer.fromJson<int>(json['id']),
      groupId: serializer.fromJson<int>(json['groupId']),
      slug: serializer.fromJson<String>(json['slug']),
      name: serializer.fromJson<String>(json['name']),
      tags: serializer.fromJson<String>(json['tags']),
      fragment: serializer.fromJson<String?>(json['fragment']),
      fragmentAuthor: serializer.fromJson<String?>(json['fragmentAuthor']),
      requirements: serializer.fromJson<String>(json['requirements']),
      notesForLeaders: serializer.fromJson<String>(json['notesForLeaders']),
      iconsMonochrome: serializer.fromJson<bool?>(json['iconsMonochrome']),
      sortIndex: serializer.fromJson<int>(json['sortIndex']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'groupId': serializer.toJson<int>(groupId),
      'slug': serializer.toJson<String>(slug),
      'name': serializer.toJson<String>(name),
      'tags': serializer.toJson<String>(tags),
      'fragment': serializer.toJson<String?>(fragment),
      'fragmentAuthor': serializer.toJson<String?>(fragmentAuthor),
      'requirements': serializer.toJson<String>(requirements),
      'notesForLeaders': serializer.toJson<String>(notesForLeaders),
      'iconsMonochrome': serializer.toJson<bool?>(iconsMonochrome),
      'sortIndex': serializer.toJson<int>(sortIndex),
    };
  }

  SprawFamilyRow copyWith({
    int? id,
    int? groupId,
    String? slug,
    String? name,
    String? tags,
    Value<String?> fragment = const Value.absent(),
    Value<String?> fragmentAuthor = const Value.absent(),
    String? requirements,
    String? notesForLeaders,
    Value<bool?> iconsMonochrome = const Value.absent(),
    int? sortIndex,
  }) => SprawFamilyRow(
    id: id ?? this.id,
    groupId: groupId ?? this.groupId,
    slug: slug ?? this.slug,
    name: name ?? this.name,
    tags: tags ?? this.tags,
    fragment: fragment.present ? fragment.value : this.fragment,
    fragmentAuthor:
        fragmentAuthor.present ? fragmentAuthor.value : this.fragmentAuthor,
    requirements: requirements ?? this.requirements,
    notesForLeaders: notesForLeaders ?? this.notesForLeaders,
    iconsMonochrome:
        iconsMonochrome.present ? iconsMonochrome.value : this.iconsMonochrome,
    sortIndex: sortIndex ?? this.sortIndex,
  );
  SprawFamilyRow copyWithCompanion(SprawFamiliesCompanion data) {
    return SprawFamilyRow(
      id: data.id.present ? data.id.value : this.id,
      groupId: data.groupId.present ? data.groupId.value : this.groupId,
      slug: data.slug.present ? data.slug.value : this.slug,
      name: data.name.present ? data.name.value : this.name,
      tags: data.tags.present ? data.tags.value : this.tags,
      fragment: data.fragment.present ? data.fragment.value : this.fragment,
      fragmentAuthor:
          data.fragmentAuthor.present
              ? data.fragmentAuthor.value
              : this.fragmentAuthor,
      requirements:
          data.requirements.present
              ? data.requirements.value
              : this.requirements,
      notesForLeaders:
          data.notesForLeaders.present
              ? data.notesForLeaders.value
              : this.notesForLeaders,
      iconsMonochrome:
          data.iconsMonochrome.present
              ? data.iconsMonochrome.value
              : this.iconsMonochrome,
      sortIndex: data.sortIndex.present ? data.sortIndex.value : this.sortIndex,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SprawFamilyRow(')
          ..write('id: $id, ')
          ..write('groupId: $groupId, ')
          ..write('slug: $slug, ')
          ..write('name: $name, ')
          ..write('tags: $tags, ')
          ..write('fragment: $fragment, ')
          ..write('fragmentAuthor: $fragmentAuthor, ')
          ..write('requirements: $requirements, ')
          ..write('notesForLeaders: $notesForLeaders, ')
          ..write('iconsMonochrome: $iconsMonochrome, ')
          ..write('sortIndex: $sortIndex')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    groupId,
    slug,
    name,
    tags,
    fragment,
    fragmentAuthor,
    requirements,
    notesForLeaders,
    iconsMonochrome,
    sortIndex,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SprawFamilyRow &&
          other.id == this.id &&
          other.groupId == this.groupId &&
          other.slug == this.slug &&
          other.name == this.name &&
          other.tags == this.tags &&
          other.fragment == this.fragment &&
          other.fragmentAuthor == this.fragmentAuthor &&
          other.requirements == this.requirements &&
          other.notesForLeaders == this.notesForLeaders &&
          other.iconsMonochrome == this.iconsMonochrome &&
          other.sortIndex == this.sortIndex);
}

class SprawFamiliesCompanion extends UpdateCompanion<SprawFamilyRow> {
  final Value<int> id;
  final Value<int> groupId;
  final Value<String> slug;
  final Value<String> name;
  final Value<String> tags;
  final Value<String?> fragment;
  final Value<String?> fragmentAuthor;
  final Value<String> requirements;
  final Value<String> notesForLeaders;
  final Value<bool?> iconsMonochrome;
  final Value<int> sortIndex;
  const SprawFamiliesCompanion({
    this.id = const Value.absent(),
    this.groupId = const Value.absent(),
    this.slug = const Value.absent(),
    this.name = const Value.absent(),
    this.tags = const Value.absent(),
    this.fragment = const Value.absent(),
    this.fragmentAuthor = const Value.absent(),
    this.requirements = const Value.absent(),
    this.notesForLeaders = const Value.absent(),
    this.iconsMonochrome = const Value.absent(),
    this.sortIndex = const Value.absent(),
  });
  SprawFamiliesCompanion.insert({
    this.id = const Value.absent(),
    required int groupId,
    required String slug,
    required String name,
    required String tags,
    this.fragment = const Value.absent(),
    this.fragmentAuthor = const Value.absent(),
    required String requirements,
    required String notesForLeaders,
    this.iconsMonochrome = const Value.absent(),
    required int sortIndex,
  }) : groupId = Value(groupId),
       slug = Value(slug),
       name = Value(name),
       tags = Value(tags),
       requirements = Value(requirements),
       notesForLeaders = Value(notesForLeaders),
       sortIndex = Value(sortIndex);
  static Insertable<SprawFamilyRow> custom({
    Expression<int>? id,
    Expression<int>? groupId,
    Expression<String>? slug,
    Expression<String>? name,
    Expression<String>? tags,
    Expression<String>? fragment,
    Expression<String>? fragmentAuthor,
    Expression<String>? requirements,
    Expression<String>? notesForLeaders,
    Expression<bool>? iconsMonochrome,
    Expression<int>? sortIndex,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (groupId != null) 'group_id': groupId,
      if (slug != null) 'slug': slug,
      if (name != null) 'name': name,
      if (tags != null) 'tags': tags,
      if (fragment != null) 'fragment': fragment,
      if (fragmentAuthor != null) 'fragment_author': fragmentAuthor,
      if (requirements != null) 'requirements': requirements,
      if (notesForLeaders != null) 'notes_for_leaders': notesForLeaders,
      if (iconsMonochrome != null) 'icons_monochrome': iconsMonochrome,
      if (sortIndex != null) 'sort_index': sortIndex,
    });
  }

  SprawFamiliesCompanion copyWith({
    Value<int>? id,
    Value<int>? groupId,
    Value<String>? slug,
    Value<String>? name,
    Value<String>? tags,
    Value<String?>? fragment,
    Value<String?>? fragmentAuthor,
    Value<String>? requirements,
    Value<String>? notesForLeaders,
    Value<bool?>? iconsMonochrome,
    Value<int>? sortIndex,
  }) {
    return SprawFamiliesCompanion(
      id: id ?? this.id,
      groupId: groupId ?? this.groupId,
      slug: slug ?? this.slug,
      name: name ?? this.name,
      tags: tags ?? this.tags,
      fragment: fragment ?? this.fragment,
      fragmentAuthor: fragmentAuthor ?? this.fragmentAuthor,
      requirements: requirements ?? this.requirements,
      notesForLeaders: notesForLeaders ?? this.notesForLeaders,
      iconsMonochrome: iconsMonochrome ?? this.iconsMonochrome,
      sortIndex: sortIndex ?? this.sortIndex,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (groupId.present) {
      map['group_id'] = Variable<int>(groupId.value);
    }
    if (slug.present) {
      map['slug'] = Variable<String>(slug.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (tags.present) {
      map['tags'] = Variable<String>(tags.value);
    }
    if (fragment.present) {
      map['fragment'] = Variable<String>(fragment.value);
    }
    if (fragmentAuthor.present) {
      map['fragment_author'] = Variable<String>(fragmentAuthor.value);
    }
    if (requirements.present) {
      map['requirements'] = Variable<String>(requirements.value);
    }
    if (notesForLeaders.present) {
      map['notes_for_leaders'] = Variable<String>(notesForLeaders.value);
    }
    if (iconsMonochrome.present) {
      map['icons_monochrome'] = Variable<bool>(iconsMonochrome.value);
    }
    if (sortIndex.present) {
      map['sort_index'] = Variable<int>(sortIndex.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SprawFamiliesCompanion(')
          ..write('id: $id, ')
          ..write('groupId: $groupId, ')
          ..write('slug: $slug, ')
          ..write('name: $name, ')
          ..write('tags: $tags, ')
          ..write('fragment: $fragment, ')
          ..write('fragmentAuthor: $fragmentAuthor, ')
          ..write('requirements: $requirements, ')
          ..write('notesForLeaders: $notesForLeaders, ')
          ..write('iconsMonochrome: $iconsMonochrome, ')
          ..write('sortIndex: $sortIndex')
          ..write(')'))
        .toString();
  }
}

class $SprawsTable extends Spraws with TableInfo<$SprawsTable, SprawRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SprawsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _familyIdMeta = const VerificationMeta(
    'familyId',
  );
  @override
  late final GeneratedColumn<int> familyId = GeneratedColumn<int>(
    'family_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES spraw_families (id)',
    ),
  );
  static const VerificationMeta _bookSlugMeta = const VerificationMeta(
    'bookSlug',
  );
  @override
  late final GeneratedColumn<String> bookSlug = GeneratedColumn<String>(
    'book_slug',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _slugMeta = const VerificationMeta('slug');
  @override
  late final GeneratedColumn<String> slug = GeneratedColumn<String>(
    'slug',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _uniqNameMeta = const VerificationMeta(
    'uniqName',
  );
  @override
  late final GeneratedColumn<String> uniqName = GeneratedColumn<String>(
    'uniq_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _iconPathMeta = const VerificationMeta(
    'iconPath',
  );
  @override
  late final GeneratedColumn<String> iconPath = GeneratedColumn<String>(
    'icon_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _iconMonochromeMeta = const VerificationMeta(
    'iconMonochrome',
  );
  @override
  late final GeneratedColumn<bool> iconMonochrome = GeneratedColumn<bool>(
    'icon_monochrome',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("icon_monochrome" IN (0, 1))',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameRawMeta = const VerificationMeta(
    'nameRaw',
  );
  @override
  late final GeneratedColumn<String> nameRaw = GeneratedColumn<String>(
    'name_raw',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hiddenNamesMeta = const VerificationMeta(
    'hiddenNames',
  );
  @override
  late final GeneratedColumn<String> hiddenNames = GeneratedColumn<String>(
    'hidden_names',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hiddenNamesSearchMeta = const VerificationMeta(
    'hiddenNamesSearch',
  );
  @override
  late final GeneratedColumn<String> hiddenNamesSearch =
      GeneratedColumn<String>(
        'hidden_names_search',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _levelMeta = const VerificationMeta('level');
  @override
  late final GeneratedColumn<int> level = GeneratedColumn<int>(
    'level',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _commentMeta = const VerificationMeta(
    'comment',
  );
  @override
  late final GeneratedColumn<String> comment = GeneratedColumn<String>(
    'comment',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _commentRawMeta = const VerificationMeta(
    'commentRaw',
  );
  @override
  late final GeneratedColumn<String> commentRaw = GeneratedColumn<String>(
    'comment_raw',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tasksAreExamplesMeta = const VerificationMeta(
    'tasksAreExamples',
  );
  @override
  late final GeneratedColumn<bool> tasksAreExamples = GeneratedColumn<bool>(
    'tasks_are_examples',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("tasks_are_examples" IN (0, 1))',
    ),
  );
  static const VerificationMeta _sortIndexMeta = const VerificationMeta(
    'sortIndex',
  );
  @override
  late final GeneratedColumn<int> sortIndex = GeneratedColumn<int>(
    'sort_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    familyId,
    bookSlug,
    slug,
    uniqName,
    iconPath,
    iconMonochrome,
    name,
    nameRaw,
    hiddenNames,
    hiddenNamesSearch,
    level,
    comment,
    commentRaw,
    tasksAreExamples,
    sortIndex,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'spraws';
  @override
  VerificationContext validateIntegrity(
    Insertable<SprawRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('family_id')) {
      context.handle(
        _familyIdMeta,
        familyId.isAcceptableOrUnknown(data['family_id']!, _familyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_familyIdMeta);
    }
    if (data.containsKey('book_slug')) {
      context.handle(
        _bookSlugMeta,
        bookSlug.isAcceptableOrUnknown(data['book_slug']!, _bookSlugMeta),
      );
    } else if (isInserting) {
      context.missing(_bookSlugMeta);
    }
    if (data.containsKey('slug')) {
      context.handle(
        _slugMeta,
        slug.isAcceptableOrUnknown(data['slug']!, _slugMeta),
      );
    } else if (isInserting) {
      context.missing(_slugMeta);
    }
    if (data.containsKey('uniq_name')) {
      context.handle(
        _uniqNameMeta,
        uniqName.isAcceptableOrUnknown(data['uniq_name']!, _uniqNameMeta),
      );
    } else if (isInserting) {
      context.missing(_uniqNameMeta);
    }
    if (data.containsKey('icon_path')) {
      context.handle(
        _iconPathMeta,
        iconPath.isAcceptableOrUnknown(data['icon_path']!, _iconPathMeta),
      );
    }
    if (data.containsKey('icon_monochrome')) {
      context.handle(
        _iconMonochromeMeta,
        iconMonochrome.isAcceptableOrUnknown(
          data['icon_monochrome']!,
          _iconMonochromeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_iconMonochromeMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('name_raw')) {
      context.handle(
        _nameRawMeta,
        nameRaw.isAcceptableOrUnknown(data['name_raw']!, _nameRawMeta),
      );
    } else if (isInserting) {
      context.missing(_nameRawMeta);
    }
    if (data.containsKey('hidden_names')) {
      context.handle(
        _hiddenNamesMeta,
        hiddenNames.isAcceptableOrUnknown(
          data['hidden_names']!,
          _hiddenNamesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_hiddenNamesMeta);
    }
    if (data.containsKey('hidden_names_search')) {
      context.handle(
        _hiddenNamesSearchMeta,
        hiddenNamesSearch.isAcceptableOrUnknown(
          data['hidden_names_search']!,
          _hiddenNamesSearchMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_hiddenNamesSearchMeta);
    }
    if (data.containsKey('level')) {
      context.handle(
        _levelMeta,
        level.isAcceptableOrUnknown(data['level']!, _levelMeta),
      );
    } else if (isInserting) {
      context.missing(_levelMeta);
    }
    if (data.containsKey('comment')) {
      context.handle(
        _commentMeta,
        comment.isAcceptableOrUnknown(data['comment']!, _commentMeta),
      );
    }
    if (data.containsKey('comment_raw')) {
      context.handle(
        _commentRawMeta,
        commentRaw.isAcceptableOrUnknown(data['comment_raw']!, _commentRawMeta),
      );
    }
    if (data.containsKey('tasks_are_examples')) {
      context.handle(
        _tasksAreExamplesMeta,
        tasksAreExamples.isAcceptableOrUnknown(
          data['tasks_are_examples']!,
          _tasksAreExamplesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_tasksAreExamplesMeta);
    }
    if (data.containsKey('sort_index')) {
      context.handle(
        _sortIndexMeta,
        sortIndex.isAcceptableOrUnknown(data['sort_index']!, _sortIndexMeta),
      );
    } else if (isInserting) {
      context.missing(_sortIndexMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SprawRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SprawRow(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      familyId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}family_id'],
          )!,
      bookSlug:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}book_slug'],
          )!,
      slug:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}slug'],
          )!,
      uniqName:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}uniq_name'],
          )!,
      iconPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon_path'],
      ),
      iconMonochrome:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}icon_monochrome'],
          )!,
      name:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}name'],
          )!,
      nameRaw:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}name_raw'],
          )!,
      hiddenNames:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}hidden_names'],
          )!,
      hiddenNamesSearch:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}hidden_names_search'],
          )!,
      level:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}level'],
          )!,
      comment: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}comment'],
      ),
      commentRaw: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}comment_raw'],
      ),
      tasksAreExamples:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}tasks_are_examples'],
          )!,
      sortIndex:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}sort_index'],
          )!,
    );
  }

  @override
  $SprawsTable createAlias(String alias) {
    return $SprawsTable(attachedDatabase, alias);
  }
}

class SprawRow extends DataClass implements Insertable<SprawRow> {
  final int id;
  final int familyId;
  final String bookSlug;
  final String slug;
  final String uniqName;
  final String? iconPath;
  final bool iconMonochrome;
  final String name;
  final String nameRaw;

  /// JSON-encoded `List<String>`.
  final String hiddenNames;

  /// Newline-joined `searchableString` values of [hiddenNames] for SQL search.
  final String hiddenNamesSearch;
  final int level;
  final String? comment;
  final String? commentRaw;
  final bool tasksAreExamples;
  final int sortIndex;
  const SprawRow({
    required this.id,
    required this.familyId,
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
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['family_id'] = Variable<int>(familyId);
    map['book_slug'] = Variable<String>(bookSlug);
    map['slug'] = Variable<String>(slug);
    map['uniq_name'] = Variable<String>(uniqName);
    if (!nullToAbsent || iconPath != null) {
      map['icon_path'] = Variable<String>(iconPath);
    }
    map['icon_monochrome'] = Variable<bool>(iconMonochrome);
    map['name'] = Variable<String>(name);
    map['name_raw'] = Variable<String>(nameRaw);
    map['hidden_names'] = Variable<String>(hiddenNames);
    map['hidden_names_search'] = Variable<String>(hiddenNamesSearch);
    map['level'] = Variable<int>(level);
    if (!nullToAbsent || comment != null) {
      map['comment'] = Variable<String>(comment);
    }
    if (!nullToAbsent || commentRaw != null) {
      map['comment_raw'] = Variable<String>(commentRaw);
    }
    map['tasks_are_examples'] = Variable<bool>(tasksAreExamples);
    map['sort_index'] = Variable<int>(sortIndex);
    return map;
  }

  SprawsCompanion toCompanion(bool nullToAbsent) {
    return SprawsCompanion(
      id: Value(id),
      familyId: Value(familyId),
      bookSlug: Value(bookSlug),
      slug: Value(slug),
      uniqName: Value(uniqName),
      iconPath:
          iconPath == null && nullToAbsent
              ? const Value.absent()
              : Value(iconPath),
      iconMonochrome: Value(iconMonochrome),
      name: Value(name),
      nameRaw: Value(nameRaw),
      hiddenNames: Value(hiddenNames),
      hiddenNamesSearch: Value(hiddenNamesSearch),
      level: Value(level),
      comment:
          comment == null && nullToAbsent
              ? const Value.absent()
              : Value(comment),
      commentRaw:
          commentRaw == null && nullToAbsent
              ? const Value.absent()
              : Value(commentRaw),
      tasksAreExamples: Value(tasksAreExamples),
      sortIndex: Value(sortIndex),
    );
  }

  factory SprawRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SprawRow(
      id: serializer.fromJson<int>(json['id']),
      familyId: serializer.fromJson<int>(json['familyId']),
      bookSlug: serializer.fromJson<String>(json['bookSlug']),
      slug: serializer.fromJson<String>(json['slug']),
      uniqName: serializer.fromJson<String>(json['uniqName']),
      iconPath: serializer.fromJson<String?>(json['iconPath']),
      iconMonochrome: serializer.fromJson<bool>(json['iconMonochrome']),
      name: serializer.fromJson<String>(json['name']),
      nameRaw: serializer.fromJson<String>(json['nameRaw']),
      hiddenNames: serializer.fromJson<String>(json['hiddenNames']),
      hiddenNamesSearch: serializer.fromJson<String>(json['hiddenNamesSearch']),
      level: serializer.fromJson<int>(json['level']),
      comment: serializer.fromJson<String?>(json['comment']),
      commentRaw: serializer.fromJson<String?>(json['commentRaw']),
      tasksAreExamples: serializer.fromJson<bool>(json['tasksAreExamples']),
      sortIndex: serializer.fromJson<int>(json['sortIndex']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'familyId': serializer.toJson<int>(familyId),
      'bookSlug': serializer.toJson<String>(bookSlug),
      'slug': serializer.toJson<String>(slug),
      'uniqName': serializer.toJson<String>(uniqName),
      'iconPath': serializer.toJson<String?>(iconPath),
      'iconMonochrome': serializer.toJson<bool>(iconMonochrome),
      'name': serializer.toJson<String>(name),
      'nameRaw': serializer.toJson<String>(nameRaw),
      'hiddenNames': serializer.toJson<String>(hiddenNames),
      'hiddenNamesSearch': serializer.toJson<String>(hiddenNamesSearch),
      'level': serializer.toJson<int>(level),
      'comment': serializer.toJson<String?>(comment),
      'commentRaw': serializer.toJson<String?>(commentRaw),
      'tasksAreExamples': serializer.toJson<bool>(tasksAreExamples),
      'sortIndex': serializer.toJson<int>(sortIndex),
    };
  }

  SprawRow copyWith({
    int? id,
    int? familyId,
    String? bookSlug,
    String? slug,
    String? uniqName,
    Value<String?> iconPath = const Value.absent(),
    bool? iconMonochrome,
    String? name,
    String? nameRaw,
    String? hiddenNames,
    String? hiddenNamesSearch,
    int? level,
    Value<String?> comment = const Value.absent(),
    Value<String?> commentRaw = const Value.absent(),
    bool? tasksAreExamples,
    int? sortIndex,
  }) => SprawRow(
    id: id ?? this.id,
    familyId: familyId ?? this.familyId,
    bookSlug: bookSlug ?? this.bookSlug,
    slug: slug ?? this.slug,
    uniqName: uniqName ?? this.uniqName,
    iconPath: iconPath.present ? iconPath.value : this.iconPath,
    iconMonochrome: iconMonochrome ?? this.iconMonochrome,
    name: name ?? this.name,
    nameRaw: nameRaw ?? this.nameRaw,
    hiddenNames: hiddenNames ?? this.hiddenNames,
    hiddenNamesSearch: hiddenNamesSearch ?? this.hiddenNamesSearch,
    level: level ?? this.level,
    comment: comment.present ? comment.value : this.comment,
    commentRaw: commentRaw.present ? commentRaw.value : this.commentRaw,
    tasksAreExamples: tasksAreExamples ?? this.tasksAreExamples,
    sortIndex: sortIndex ?? this.sortIndex,
  );
  SprawRow copyWithCompanion(SprawsCompanion data) {
    return SprawRow(
      id: data.id.present ? data.id.value : this.id,
      familyId: data.familyId.present ? data.familyId.value : this.familyId,
      bookSlug: data.bookSlug.present ? data.bookSlug.value : this.bookSlug,
      slug: data.slug.present ? data.slug.value : this.slug,
      uniqName: data.uniqName.present ? data.uniqName.value : this.uniqName,
      iconPath: data.iconPath.present ? data.iconPath.value : this.iconPath,
      iconMonochrome:
          data.iconMonochrome.present
              ? data.iconMonochrome.value
              : this.iconMonochrome,
      name: data.name.present ? data.name.value : this.name,
      nameRaw: data.nameRaw.present ? data.nameRaw.value : this.nameRaw,
      hiddenNames:
          data.hiddenNames.present ? data.hiddenNames.value : this.hiddenNames,
      hiddenNamesSearch:
          data.hiddenNamesSearch.present
              ? data.hiddenNamesSearch.value
              : this.hiddenNamesSearch,
      level: data.level.present ? data.level.value : this.level,
      comment: data.comment.present ? data.comment.value : this.comment,
      commentRaw:
          data.commentRaw.present ? data.commentRaw.value : this.commentRaw,
      tasksAreExamples:
          data.tasksAreExamples.present
              ? data.tasksAreExamples.value
              : this.tasksAreExamples,
      sortIndex: data.sortIndex.present ? data.sortIndex.value : this.sortIndex,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SprawRow(')
          ..write('id: $id, ')
          ..write('familyId: $familyId, ')
          ..write('bookSlug: $bookSlug, ')
          ..write('slug: $slug, ')
          ..write('uniqName: $uniqName, ')
          ..write('iconPath: $iconPath, ')
          ..write('iconMonochrome: $iconMonochrome, ')
          ..write('name: $name, ')
          ..write('nameRaw: $nameRaw, ')
          ..write('hiddenNames: $hiddenNames, ')
          ..write('hiddenNamesSearch: $hiddenNamesSearch, ')
          ..write('level: $level, ')
          ..write('comment: $comment, ')
          ..write('commentRaw: $commentRaw, ')
          ..write('tasksAreExamples: $tasksAreExamples, ')
          ..write('sortIndex: $sortIndex')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    familyId,
    bookSlug,
    slug,
    uniqName,
    iconPath,
    iconMonochrome,
    name,
    nameRaw,
    hiddenNames,
    hiddenNamesSearch,
    level,
    comment,
    commentRaw,
    tasksAreExamples,
    sortIndex,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SprawRow &&
          other.id == this.id &&
          other.familyId == this.familyId &&
          other.bookSlug == this.bookSlug &&
          other.slug == this.slug &&
          other.uniqName == this.uniqName &&
          other.iconPath == this.iconPath &&
          other.iconMonochrome == this.iconMonochrome &&
          other.name == this.name &&
          other.nameRaw == this.nameRaw &&
          other.hiddenNames == this.hiddenNames &&
          other.hiddenNamesSearch == this.hiddenNamesSearch &&
          other.level == this.level &&
          other.comment == this.comment &&
          other.commentRaw == this.commentRaw &&
          other.tasksAreExamples == this.tasksAreExamples &&
          other.sortIndex == this.sortIndex);
}

class SprawsCompanion extends UpdateCompanion<SprawRow> {
  final Value<int> id;
  final Value<int> familyId;
  final Value<String> bookSlug;
  final Value<String> slug;
  final Value<String> uniqName;
  final Value<String?> iconPath;
  final Value<bool> iconMonochrome;
  final Value<String> name;
  final Value<String> nameRaw;
  final Value<String> hiddenNames;
  final Value<String> hiddenNamesSearch;
  final Value<int> level;
  final Value<String?> comment;
  final Value<String?> commentRaw;
  final Value<bool> tasksAreExamples;
  final Value<int> sortIndex;
  const SprawsCompanion({
    this.id = const Value.absent(),
    this.familyId = const Value.absent(),
    this.bookSlug = const Value.absent(),
    this.slug = const Value.absent(),
    this.uniqName = const Value.absent(),
    this.iconPath = const Value.absent(),
    this.iconMonochrome = const Value.absent(),
    this.name = const Value.absent(),
    this.nameRaw = const Value.absent(),
    this.hiddenNames = const Value.absent(),
    this.hiddenNamesSearch = const Value.absent(),
    this.level = const Value.absent(),
    this.comment = const Value.absent(),
    this.commentRaw = const Value.absent(),
    this.tasksAreExamples = const Value.absent(),
    this.sortIndex = const Value.absent(),
  });
  SprawsCompanion.insert({
    this.id = const Value.absent(),
    required int familyId,
    required String bookSlug,
    required String slug,
    required String uniqName,
    this.iconPath = const Value.absent(),
    required bool iconMonochrome,
    required String name,
    required String nameRaw,
    required String hiddenNames,
    required String hiddenNamesSearch,
    required int level,
    this.comment = const Value.absent(),
    this.commentRaw = const Value.absent(),
    required bool tasksAreExamples,
    required int sortIndex,
  }) : familyId = Value(familyId),
       bookSlug = Value(bookSlug),
       slug = Value(slug),
       uniqName = Value(uniqName),
       iconMonochrome = Value(iconMonochrome),
       name = Value(name),
       nameRaw = Value(nameRaw),
       hiddenNames = Value(hiddenNames),
       hiddenNamesSearch = Value(hiddenNamesSearch),
       level = Value(level),
       tasksAreExamples = Value(tasksAreExamples),
       sortIndex = Value(sortIndex);
  static Insertable<SprawRow> custom({
    Expression<int>? id,
    Expression<int>? familyId,
    Expression<String>? bookSlug,
    Expression<String>? slug,
    Expression<String>? uniqName,
    Expression<String>? iconPath,
    Expression<bool>? iconMonochrome,
    Expression<String>? name,
    Expression<String>? nameRaw,
    Expression<String>? hiddenNames,
    Expression<String>? hiddenNamesSearch,
    Expression<int>? level,
    Expression<String>? comment,
    Expression<String>? commentRaw,
    Expression<bool>? tasksAreExamples,
    Expression<int>? sortIndex,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (familyId != null) 'family_id': familyId,
      if (bookSlug != null) 'book_slug': bookSlug,
      if (slug != null) 'slug': slug,
      if (uniqName != null) 'uniq_name': uniqName,
      if (iconPath != null) 'icon_path': iconPath,
      if (iconMonochrome != null) 'icon_monochrome': iconMonochrome,
      if (name != null) 'name': name,
      if (nameRaw != null) 'name_raw': nameRaw,
      if (hiddenNames != null) 'hidden_names': hiddenNames,
      if (hiddenNamesSearch != null) 'hidden_names_search': hiddenNamesSearch,
      if (level != null) 'level': level,
      if (comment != null) 'comment': comment,
      if (commentRaw != null) 'comment_raw': commentRaw,
      if (tasksAreExamples != null) 'tasks_are_examples': tasksAreExamples,
      if (sortIndex != null) 'sort_index': sortIndex,
    });
  }

  SprawsCompanion copyWith({
    Value<int>? id,
    Value<int>? familyId,
    Value<String>? bookSlug,
    Value<String>? slug,
    Value<String>? uniqName,
    Value<String?>? iconPath,
    Value<bool>? iconMonochrome,
    Value<String>? name,
    Value<String>? nameRaw,
    Value<String>? hiddenNames,
    Value<String>? hiddenNamesSearch,
    Value<int>? level,
    Value<String?>? comment,
    Value<String?>? commentRaw,
    Value<bool>? tasksAreExamples,
    Value<int>? sortIndex,
  }) {
    return SprawsCompanion(
      id: id ?? this.id,
      familyId: familyId ?? this.familyId,
      bookSlug: bookSlug ?? this.bookSlug,
      slug: slug ?? this.slug,
      uniqName: uniqName ?? this.uniqName,
      iconPath: iconPath ?? this.iconPath,
      iconMonochrome: iconMonochrome ?? this.iconMonochrome,
      name: name ?? this.name,
      nameRaw: nameRaw ?? this.nameRaw,
      hiddenNames: hiddenNames ?? this.hiddenNames,
      hiddenNamesSearch: hiddenNamesSearch ?? this.hiddenNamesSearch,
      level: level ?? this.level,
      comment: comment ?? this.comment,
      commentRaw: commentRaw ?? this.commentRaw,
      tasksAreExamples: tasksAreExamples ?? this.tasksAreExamples,
      sortIndex: sortIndex ?? this.sortIndex,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (familyId.present) {
      map['family_id'] = Variable<int>(familyId.value);
    }
    if (bookSlug.present) {
      map['book_slug'] = Variable<String>(bookSlug.value);
    }
    if (slug.present) {
      map['slug'] = Variable<String>(slug.value);
    }
    if (uniqName.present) {
      map['uniq_name'] = Variable<String>(uniqName.value);
    }
    if (iconPath.present) {
      map['icon_path'] = Variable<String>(iconPath.value);
    }
    if (iconMonochrome.present) {
      map['icon_monochrome'] = Variable<bool>(iconMonochrome.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (nameRaw.present) {
      map['name_raw'] = Variable<String>(nameRaw.value);
    }
    if (hiddenNames.present) {
      map['hidden_names'] = Variable<String>(hiddenNames.value);
    }
    if (hiddenNamesSearch.present) {
      map['hidden_names_search'] = Variable<String>(hiddenNamesSearch.value);
    }
    if (level.present) {
      map['level'] = Variable<int>(level.value);
    }
    if (comment.present) {
      map['comment'] = Variable<String>(comment.value);
    }
    if (commentRaw.present) {
      map['comment_raw'] = Variable<String>(commentRaw.value);
    }
    if (tasksAreExamples.present) {
      map['tasks_are_examples'] = Variable<bool>(tasksAreExamples.value);
    }
    if (sortIndex.present) {
      map['sort_index'] = Variable<int>(sortIndex.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SprawsCompanion(')
          ..write('id: $id, ')
          ..write('familyId: $familyId, ')
          ..write('bookSlug: $bookSlug, ')
          ..write('slug: $slug, ')
          ..write('uniqName: $uniqName, ')
          ..write('iconPath: $iconPath, ')
          ..write('iconMonochrome: $iconMonochrome, ')
          ..write('name: $name, ')
          ..write('nameRaw: $nameRaw, ')
          ..write('hiddenNames: $hiddenNames, ')
          ..write('hiddenNamesSearch: $hiddenNamesSearch, ')
          ..write('level: $level, ')
          ..write('comment: $comment, ')
          ..write('commentRaw: $commentRaw, ')
          ..write('tasksAreExamples: $tasksAreExamples, ')
          ..write('sortIndex: $sortIndex')
          ..write(')'))
        .toString();
  }
}

class $SprawTasksTable extends SprawTasks
    with TableInfo<$SprawTasksTable, SprawTaskRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SprawTasksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _sprawIdMeta = const VerificationMeta(
    'sprawId',
  );
  @override
  late final GeneratedColumn<int> sprawId = GeneratedColumn<int>(
    'spraw_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES spraws (id)',
    ),
  );
  static const VerificationMeta _uniqNameMeta = const VerificationMeta(
    'uniqName',
  );
  @override
  late final GeneratedColumn<String> uniqName = GeneratedColumn<String>(
    'uniq_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _textContentMeta = const VerificationMeta(
    'textContent',
  );
  @override
  late final GeneratedColumn<String> textContent = GeneratedColumn<String>(
    'text_content',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _textRawMeta = const VerificationMeta(
    'textRaw',
  );
  @override
  late final GeneratedColumn<String> textRaw = GeneratedColumn<String>(
    'text_raw',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _taskIndexMeta = const VerificationMeta(
    'taskIndex',
  );
  @override
  late final GeneratedColumn<int> taskIndex = GeneratedColumn<int>(
    'task_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    sprawId,
    uniqName,
    textContent,
    textRaw,
    taskIndex,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'spraw_tasks';
  @override
  VerificationContext validateIntegrity(
    Insertable<SprawTaskRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('spraw_id')) {
      context.handle(
        _sprawIdMeta,
        sprawId.isAcceptableOrUnknown(data['spraw_id']!, _sprawIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sprawIdMeta);
    }
    if (data.containsKey('uniq_name')) {
      context.handle(
        _uniqNameMeta,
        uniqName.isAcceptableOrUnknown(data['uniq_name']!, _uniqNameMeta),
      );
    } else if (isInserting) {
      context.missing(_uniqNameMeta);
    }
    if (data.containsKey('text_content')) {
      context.handle(
        _textContentMeta,
        textContent.isAcceptableOrUnknown(
          data['text_content']!,
          _textContentMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_textContentMeta);
    }
    if (data.containsKey('text_raw')) {
      context.handle(
        _textRawMeta,
        textRaw.isAcceptableOrUnknown(data['text_raw']!, _textRawMeta),
      );
    } else if (isInserting) {
      context.missing(_textRawMeta);
    }
    if (data.containsKey('task_index')) {
      context.handle(
        _taskIndexMeta,
        taskIndex.isAcceptableOrUnknown(data['task_index']!, _taskIndexMeta),
      );
    } else if (isInserting) {
      context.missing(_taskIndexMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SprawTaskRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SprawTaskRow(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      sprawId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}spraw_id'],
          )!,
      uniqName:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}uniq_name'],
          )!,
      textContent:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}text_content'],
          )!,
      textRaw:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}text_raw'],
          )!,
      taskIndex:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}task_index'],
          )!,
    );
  }

  @override
  $SprawTasksTable createAlias(String alias) {
    return $SprawTasksTable(attachedDatabase, alias);
  }
}

class SprawTaskRow extends DataClass implements Insertable<SprawTaskRow> {
  final int id;
  final int sprawId;
  final String uniqName;
  final String textContent;
  final String textRaw;
  final int taskIndex;
  const SprawTaskRow({
    required this.id,
    required this.sprawId,
    required this.uniqName,
    required this.textContent,
    required this.textRaw,
    required this.taskIndex,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['spraw_id'] = Variable<int>(sprawId);
    map['uniq_name'] = Variable<String>(uniqName);
    map['text_content'] = Variable<String>(textContent);
    map['text_raw'] = Variable<String>(textRaw);
    map['task_index'] = Variable<int>(taskIndex);
    return map;
  }

  SprawTasksCompanion toCompanion(bool nullToAbsent) {
    return SprawTasksCompanion(
      id: Value(id),
      sprawId: Value(sprawId),
      uniqName: Value(uniqName),
      textContent: Value(textContent),
      textRaw: Value(textRaw),
      taskIndex: Value(taskIndex),
    );
  }

  factory SprawTaskRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SprawTaskRow(
      id: serializer.fromJson<int>(json['id']),
      sprawId: serializer.fromJson<int>(json['sprawId']),
      uniqName: serializer.fromJson<String>(json['uniqName']),
      textContent: serializer.fromJson<String>(json['textContent']),
      textRaw: serializer.fromJson<String>(json['textRaw']),
      taskIndex: serializer.fromJson<int>(json['taskIndex']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'sprawId': serializer.toJson<int>(sprawId),
      'uniqName': serializer.toJson<String>(uniqName),
      'textContent': serializer.toJson<String>(textContent),
      'textRaw': serializer.toJson<String>(textRaw),
      'taskIndex': serializer.toJson<int>(taskIndex),
    };
  }

  SprawTaskRow copyWith({
    int? id,
    int? sprawId,
    String? uniqName,
    String? textContent,
    String? textRaw,
    int? taskIndex,
  }) => SprawTaskRow(
    id: id ?? this.id,
    sprawId: sprawId ?? this.sprawId,
    uniqName: uniqName ?? this.uniqName,
    textContent: textContent ?? this.textContent,
    textRaw: textRaw ?? this.textRaw,
    taskIndex: taskIndex ?? this.taskIndex,
  );
  SprawTaskRow copyWithCompanion(SprawTasksCompanion data) {
    return SprawTaskRow(
      id: data.id.present ? data.id.value : this.id,
      sprawId: data.sprawId.present ? data.sprawId.value : this.sprawId,
      uniqName: data.uniqName.present ? data.uniqName.value : this.uniqName,
      textContent:
          data.textContent.present ? data.textContent.value : this.textContent,
      textRaw: data.textRaw.present ? data.textRaw.value : this.textRaw,
      taskIndex: data.taskIndex.present ? data.taskIndex.value : this.taskIndex,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SprawTaskRow(')
          ..write('id: $id, ')
          ..write('sprawId: $sprawId, ')
          ..write('uniqName: $uniqName, ')
          ..write('textContent: $textContent, ')
          ..write('textRaw: $textRaw, ')
          ..write('taskIndex: $taskIndex')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, sprawId, uniqName, textContent, textRaw, taskIndex);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SprawTaskRow &&
          other.id == this.id &&
          other.sprawId == this.sprawId &&
          other.uniqName == this.uniqName &&
          other.textContent == this.textContent &&
          other.textRaw == this.textRaw &&
          other.taskIndex == this.taskIndex);
}

class SprawTasksCompanion extends UpdateCompanion<SprawTaskRow> {
  final Value<int> id;
  final Value<int> sprawId;
  final Value<String> uniqName;
  final Value<String> textContent;
  final Value<String> textRaw;
  final Value<int> taskIndex;
  const SprawTasksCompanion({
    this.id = const Value.absent(),
    this.sprawId = const Value.absent(),
    this.uniqName = const Value.absent(),
    this.textContent = const Value.absent(),
    this.textRaw = const Value.absent(),
    this.taskIndex = const Value.absent(),
  });
  SprawTasksCompanion.insert({
    this.id = const Value.absent(),
    required int sprawId,
    required String uniqName,
    required String textContent,
    required String textRaw,
    required int taskIndex,
  }) : sprawId = Value(sprawId),
       uniqName = Value(uniqName),
       textContent = Value(textContent),
       textRaw = Value(textRaw),
       taskIndex = Value(taskIndex);
  static Insertable<SprawTaskRow> custom({
    Expression<int>? id,
    Expression<int>? sprawId,
    Expression<String>? uniqName,
    Expression<String>? textContent,
    Expression<String>? textRaw,
    Expression<int>? taskIndex,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sprawId != null) 'spraw_id': sprawId,
      if (uniqName != null) 'uniq_name': uniqName,
      if (textContent != null) 'text_content': textContent,
      if (textRaw != null) 'text_raw': textRaw,
      if (taskIndex != null) 'task_index': taskIndex,
    });
  }

  SprawTasksCompanion copyWith({
    Value<int>? id,
    Value<int>? sprawId,
    Value<String>? uniqName,
    Value<String>? textContent,
    Value<String>? textRaw,
    Value<int>? taskIndex,
  }) {
    return SprawTasksCompanion(
      id: id ?? this.id,
      sprawId: sprawId ?? this.sprawId,
      uniqName: uniqName ?? this.uniqName,
      textContent: textContent ?? this.textContent,
      textRaw: textRaw ?? this.textRaw,
      taskIndex: taskIndex ?? this.taskIndex,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (sprawId.present) {
      map['spraw_id'] = Variable<int>(sprawId.value);
    }
    if (uniqName.present) {
      map['uniq_name'] = Variable<String>(uniqName.value);
    }
    if (textContent.present) {
      map['text_content'] = Variable<String>(textContent.value);
    }
    if (textRaw.present) {
      map['text_raw'] = Variable<String>(textRaw.value);
    }
    if (taskIndex.present) {
      map['task_index'] = Variable<int>(taskIndex.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SprawTasksCompanion(')
          ..write('id: $id, ')
          ..write('sprawId: $sprawId, ')
          ..write('uniqName: $uniqName, ')
          ..write('textContent: $textContent, ')
          ..write('textRaw: $textRaw, ')
          ..write('taskIndex: $taskIndex')
          ..write(')'))
        .toString();
  }
}

class $SprawExternalsTable extends SprawExternals
    with TableInfo<$SprawExternalsTable, SprawExternalRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SprawExternalsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _sprawIdMeta = const VerificationMeta(
    'sprawId',
  );
  @override
  late final GeneratedColumn<int> sprawId = GeneratedColumn<int>(
    'spraw_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'UNIQUE REFERENCES spraws (id)',
    ),
  );
  static const VerificationMeta _yamlContentMeta = const VerificationMeta(
    'yamlContent',
  );
  @override
  late final GeneratedColumn<String> yamlContent = GeneratedColumn<String>(
    'yaml_content',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, sprawId, yamlContent];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'spraw_externals';
  @override
  VerificationContext validateIntegrity(
    Insertable<SprawExternalRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('spraw_id')) {
      context.handle(
        _sprawIdMeta,
        sprawId.isAcceptableOrUnknown(data['spraw_id']!, _sprawIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sprawIdMeta);
    }
    if (data.containsKey('yaml_content')) {
      context.handle(
        _yamlContentMeta,
        yamlContent.isAcceptableOrUnknown(
          data['yaml_content']!,
          _yamlContentMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_yamlContentMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SprawExternalRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SprawExternalRow(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      sprawId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}spraw_id'],
          )!,
      yamlContent:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}yaml_content'],
          )!,
    );
  }

  @override
  $SprawExternalsTable createAlias(String alias) {
    return $SprawExternalsTable(attachedDatabase, alias);
  }
}

class SprawExternalRow extends DataClass
    implements Insertable<SprawExternalRow> {
  final int id;
  final int sprawId;
  final String yamlContent;
  const SprawExternalRow({
    required this.id,
    required this.sprawId,
    required this.yamlContent,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['spraw_id'] = Variable<int>(sprawId);
    map['yaml_content'] = Variable<String>(yamlContent);
    return map;
  }

  SprawExternalsCompanion toCompanion(bool nullToAbsent) {
    return SprawExternalsCompanion(
      id: Value(id),
      sprawId: Value(sprawId),
      yamlContent: Value(yamlContent),
    );
  }

  factory SprawExternalRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SprawExternalRow(
      id: serializer.fromJson<int>(json['id']),
      sprawId: serializer.fromJson<int>(json['sprawId']),
      yamlContent: serializer.fromJson<String>(json['yamlContent']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'sprawId': serializer.toJson<int>(sprawId),
      'yamlContent': serializer.toJson<String>(yamlContent),
    };
  }

  SprawExternalRow copyWith({int? id, int? sprawId, String? yamlContent}) =>
      SprawExternalRow(
        id: id ?? this.id,
        sprawId: sprawId ?? this.sprawId,
        yamlContent: yamlContent ?? this.yamlContent,
      );
  SprawExternalRow copyWithCompanion(SprawExternalsCompanion data) {
    return SprawExternalRow(
      id: data.id.present ? data.id.value : this.id,
      sprawId: data.sprawId.present ? data.sprawId.value : this.sprawId,
      yamlContent:
          data.yamlContent.present ? data.yamlContent.value : this.yamlContent,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SprawExternalRow(')
          ..write('id: $id, ')
          ..write('sprawId: $sprawId, ')
          ..write('yamlContent: $yamlContent')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, sprawId, yamlContent);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SprawExternalRow &&
          other.id == this.id &&
          other.sprawId == this.sprawId &&
          other.yamlContent == this.yamlContent);
}

class SprawExternalsCompanion extends UpdateCompanion<SprawExternalRow> {
  final Value<int> id;
  final Value<int> sprawId;
  final Value<String> yamlContent;
  const SprawExternalsCompanion({
    this.id = const Value.absent(),
    this.sprawId = const Value.absent(),
    this.yamlContent = const Value.absent(),
  });
  SprawExternalsCompanion.insert({
    this.id = const Value.absent(),
    required int sprawId,
    required String yamlContent,
  }) : sprawId = Value(sprawId),
       yamlContent = Value(yamlContent);
  static Insertable<SprawExternalRow> custom({
    Expression<int>? id,
    Expression<int>? sprawId,
    Expression<String>? yamlContent,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sprawId != null) 'spraw_id': sprawId,
      if (yamlContent != null) 'yaml_content': yamlContent,
    });
  }

  SprawExternalsCompanion copyWith({
    Value<int>? id,
    Value<int>? sprawId,
    Value<String>? yamlContent,
  }) {
    return SprawExternalsCompanion(
      id: id ?? this.id,
      sprawId: sprawId ?? this.sprawId,
      yamlContent: yamlContent ?? this.yamlContent,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (sprawId.present) {
      map['spraw_id'] = Variable<int>(sprawId.value);
    }
    if (yamlContent.present) {
      map['yaml_content'] = Variable<String>(yamlContent.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SprawExternalsCompanion(')
          ..write('id: $id, ')
          ..write('sprawId: $sprawId, ')
          ..write('yamlContent: $yamlContent')
          ..write(')'))
        .toString();
  }
}

class $SprawnosciDbInfoTable extends SprawnosciDbInfo
    with TableInfo<$SprawnosciDbInfoTable, SprawnosciDbInfoRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SprawnosciDbInfoTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sprawnosci_db_info';
  @override
  VerificationContext validateIntegrity(
    Insertable<SprawnosciDbInfoRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  SprawnosciDbInfoRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SprawnosciDbInfoRow(
      key:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}key'],
          )!,
      value:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}value'],
          )!,
    );
  }

  @override
  $SprawnosciDbInfoTable createAlias(String alias) {
    return $SprawnosciDbInfoTable(attachedDatabase, alias);
  }
}

class SprawnosciDbInfoRow extends DataClass
    implements Insertable<SprawnosciDbInfoRow> {
  final String key;
  final String value;
  const SprawnosciDbInfoRow({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  SprawnosciDbInfoCompanion toCompanion(bool nullToAbsent) {
    return SprawnosciDbInfoCompanion(key: Value(key), value: Value(value));
  }

  factory SprawnosciDbInfoRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SprawnosciDbInfoRow(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  SprawnosciDbInfoRow copyWith({String? key, String? value}) =>
      SprawnosciDbInfoRow(key: key ?? this.key, value: value ?? this.value);
  SprawnosciDbInfoRow copyWithCompanion(SprawnosciDbInfoCompanion data) {
    return SprawnosciDbInfoRow(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SprawnosciDbInfoRow(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SprawnosciDbInfoRow &&
          other.key == this.key &&
          other.value == this.value);
}

class SprawnosciDbInfoCompanion extends UpdateCompanion<SprawnosciDbInfoRow> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const SprawnosciDbInfoCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SprawnosciDbInfoCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value);
  static Insertable<SprawnosciDbInfoRow> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SprawnosciDbInfoCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<int>? rowid,
  }) {
    return SprawnosciDbInfoCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SprawnosciDbInfoCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$SprawnosciDb extends GeneratedDatabase {
  _$SprawnosciDb(QueryExecutor e) : super(e);
  $SprawnosciDbManager get managers => $SprawnosciDbManager(this);
  late final $SprawBooksTable sprawBooks = $SprawBooksTable(this);
  late final $SprawGroupsTable sprawGroups = $SprawGroupsTable(this);
  late final $SprawFamiliesTable sprawFamilies = $SprawFamiliesTable(this);
  late final $SprawsTable spraws = $SprawsTable(this);
  late final $SprawTasksTable sprawTasks = $SprawTasksTable(this);
  late final $SprawExternalsTable sprawExternals = $SprawExternalsTable(this);
  late final $SprawnosciDbInfoTable sprawnosciDbInfo = $SprawnosciDbInfoTable(
    this,
  );
  late final Index idxSprawGroupsBook = Index(
    'idx_spraw_groups_book',
    'CREATE INDEX idx_spraw_groups_book ON spraw_groups (book_id, sort_index)',
  );
  late final Index idxSprawFamiliesGroup = Index(
    'idx_spraw_families_group',
    'CREATE INDEX idx_spraw_families_group ON spraw_families (group_id, sort_index)',
  );
  late final Index idxSprawsFamily = Index(
    'idx_spraws_family',
    'CREATE INDEX idx_spraws_family ON spraws (family_id, sort_index)',
  );
  late final Index idxSprawsBookSlug = Index(
    'idx_spraws_book_slug',
    'CREATE INDEX idx_spraws_book_slug ON spraws (book_slug)',
  );
  late final Index idxSprawsLevel = Index(
    'idx_spraws_level',
    'CREATE INDEX idx_spraws_level ON spraws (level)',
  );
  late final Index idxSprawTasksSpraw = Index(
    'idx_spraw_tasks_spraw',
    'CREATE INDEX idx_spraw_tasks_spraw ON spraw_tasks (spraw_id, task_index)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    sprawBooks,
    sprawGroups,
    sprawFamilies,
    spraws,
    sprawTasks,
    sprawExternals,
    sprawnosciDbInfo,
    idxSprawGroupsBook,
    idxSprawFamiliesGroup,
    idxSprawsFamily,
    idxSprawsBookSlug,
    idxSprawsLevel,
    idxSprawTasksSpraw,
  ];
}

typedef $$SprawBooksTableCreateCompanionBuilder =
    SprawBooksCompanion Function({
      Value<int> id,
      required String slug,
      required String name,
      Value<String?> source,
      required bool male,
      required bool female,
      Value<bool?> iconsMonochrome,
    });
typedef $$SprawBooksTableUpdateCompanionBuilder =
    SprawBooksCompanion Function({
      Value<int> id,
      Value<String> slug,
      Value<String> name,
      Value<String?> source,
      Value<bool> male,
      Value<bool> female,
      Value<bool?> iconsMonochrome,
    });

final class $$SprawBooksTableReferences
    extends BaseReferences<_$SprawnosciDb, $SprawBooksTable, SprawBookRow> {
  $$SprawBooksTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$SprawGroupsTable, List<SprawGroupRow>>
  _sprawGroupsRefsTable(_$SprawnosciDb db) => MultiTypedResultKey.fromTable(
    db.sprawGroups,
    aliasName: 'spraw_books__id__spraw_groups__book_id',
  );

  $$SprawGroupsTableProcessedTableManager get sprawGroupsRefs {
    final manager = $$SprawGroupsTableTableManager(
      $_db,
      $_db.sprawGroups,
    ).filter((f) => f.bookId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_sprawGroupsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SprawBooksTableFilterComposer
    extends Composer<_$SprawnosciDb, $SprawBooksTable> {
  $$SprawBooksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get male => $composableBuilder(
    column: $table.male,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get female => $composableBuilder(
    column: $table.female,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get iconsMonochrome => $composableBuilder(
    column: $table.iconsMonochrome,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> sprawGroupsRefs(
    Expression<bool> Function($$SprawGroupsTableFilterComposer f) f,
  ) {
    final $$SprawGroupsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sprawGroups,
      getReferencedColumn: (t) => t.bookId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SprawGroupsTableFilterComposer(
            $db: $db,
            $table: $db.sprawGroups,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SprawBooksTableOrderingComposer
    extends Composer<_$SprawnosciDb, $SprawBooksTable> {
  $$SprawBooksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get male => $composableBuilder(
    column: $table.male,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get female => $composableBuilder(
    column: $table.female,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get iconsMonochrome => $composableBuilder(
    column: $table.iconsMonochrome,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SprawBooksTableAnnotationComposer
    extends Composer<_$SprawnosciDb, $SprawBooksTable> {
  $$SprawBooksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get slug =>
      $composableBuilder(column: $table.slug, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<bool> get male =>
      $composableBuilder(column: $table.male, builder: (column) => column);

  GeneratedColumn<bool> get female =>
      $composableBuilder(column: $table.female, builder: (column) => column);

  GeneratedColumn<bool> get iconsMonochrome => $composableBuilder(
    column: $table.iconsMonochrome,
    builder: (column) => column,
  );

  Expression<T> sprawGroupsRefs<T extends Object>(
    Expression<T> Function($$SprawGroupsTableAnnotationComposer a) f,
  ) {
    final $$SprawGroupsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sprawGroups,
      getReferencedColumn: (t) => t.bookId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SprawGroupsTableAnnotationComposer(
            $db: $db,
            $table: $db.sprawGroups,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SprawBooksTableTableManager
    extends
        RootTableManager<
          _$SprawnosciDb,
          $SprawBooksTable,
          SprawBookRow,
          $$SprawBooksTableFilterComposer,
          $$SprawBooksTableOrderingComposer,
          $$SprawBooksTableAnnotationComposer,
          $$SprawBooksTableCreateCompanionBuilder,
          $$SprawBooksTableUpdateCompanionBuilder,
          (SprawBookRow, $$SprawBooksTableReferences),
          SprawBookRow,
          PrefetchHooks Function({bool sprawGroupsRefs})
        > {
  $$SprawBooksTableTableManager(_$SprawnosciDb db, $SprawBooksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$SprawBooksTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$SprawBooksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $$SprawBooksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> slug = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> source = const Value.absent(),
                Value<bool> male = const Value.absent(),
                Value<bool> female = const Value.absent(),
                Value<bool?> iconsMonochrome = const Value.absent(),
              }) => SprawBooksCompanion(
                id: id,
                slug: slug,
                name: name,
                source: source,
                male: male,
                female: female,
                iconsMonochrome: iconsMonochrome,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String slug,
                required String name,
                Value<String?> source = const Value.absent(),
                required bool male,
                required bool female,
                Value<bool?> iconsMonochrome = const Value.absent(),
              }) => SprawBooksCompanion.insert(
                id: id,
                slug: slug,
                name: name,
                source: source,
                male: male,
                female: female,
                iconsMonochrome: iconsMonochrome,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable<$SprawBooksTable, SprawBookRow>(table),
                          $$SprawBooksTableReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({sprawGroupsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (sprawGroupsRefs) db.sprawGroups],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (sprawGroupsRefs)
                    await $_getPrefetchedDataByColumns<
                      SprawBookRow,
                      $SprawBooksTable,
                      SprawGroupRow,
                      $SprawGroupsTable
                    >(
                      currentTable: table,
                      referencedTable: $$SprawBooksTableReferences
                          ._sprawGroupsRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$SprawBooksTableReferences(
                                db,
                                table,
                                p0,
                              ).sprawGroupsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'book_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$SprawBooksTableProcessedTableManager =
    ProcessedTableManager<
      _$SprawnosciDb,
      $SprawBooksTable,
      SprawBookRow,
      $$SprawBooksTableFilterComposer,
      $$SprawBooksTableOrderingComposer,
      $$SprawBooksTableAnnotationComposer,
      $$SprawBooksTableCreateCompanionBuilder,
      $$SprawBooksTableUpdateCompanionBuilder,
      (SprawBookRow, $$SprawBooksTableReferences),
      SprawBookRow,
      PrefetchHooks Function({bool sprawGroupsRefs})
    >;
typedef $$SprawGroupsTableCreateCompanionBuilder =
    SprawGroupsCompanion Function({
      Value<int> id,
      required int bookId,
      required String slug,
      required String name,
      Value<String?> description,
      required String tags,
      Value<bool?> iconsMonochrome,
      required int sortIndex,
    });
typedef $$SprawGroupsTableUpdateCompanionBuilder =
    SprawGroupsCompanion Function({
      Value<int> id,
      Value<int> bookId,
      Value<String> slug,
      Value<String> name,
      Value<String?> description,
      Value<String> tags,
      Value<bool?> iconsMonochrome,
      Value<int> sortIndex,
    });

final class $$SprawGroupsTableReferences
    extends BaseReferences<_$SprawnosciDb, $SprawGroupsTable, SprawGroupRow> {
  $$SprawGroupsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $SprawBooksTable _bookIdTable(_$SprawnosciDb db) =>
      db.sprawBooks.createAlias('spraw_groups__book_id__spraw_books__id');

  $$SprawBooksTableProcessedTableManager get bookId {
    final $_column = $_itemColumn<int>('book_id')!;

    final manager = $$SprawBooksTableTableManager(
      $_db,
      $_db.sprawBooks,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_bookIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$SprawFamiliesTable, List<SprawFamilyRow>>
  _sprawFamiliesRefsTable(_$SprawnosciDb db) => MultiTypedResultKey.fromTable(
    db.sprawFamilies,
    aliasName: 'spraw_groups__id__spraw_families__group_id',
  );

  $$SprawFamiliesTableProcessedTableManager get sprawFamiliesRefs {
    final manager = $$SprawFamiliesTableTableManager(
      $_db,
      $_db.sprawFamilies,
    ).filter((f) => f.groupId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_sprawFamiliesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SprawGroupsTableFilterComposer
    extends Composer<_$SprawnosciDb, $SprawGroupsTable> {
  $$SprawGroupsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tags => $composableBuilder(
    column: $table.tags,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get iconsMonochrome => $composableBuilder(
    column: $table.iconsMonochrome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortIndex => $composableBuilder(
    column: $table.sortIndex,
    builder: (column) => ColumnFilters(column),
  );

  $$SprawBooksTableFilterComposer get bookId {
    final $$SprawBooksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.bookId,
      referencedTable: $db.sprawBooks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SprawBooksTableFilterComposer(
            $db: $db,
            $table: $db.sprawBooks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> sprawFamiliesRefs(
    Expression<bool> Function($$SprawFamiliesTableFilterComposer f) f,
  ) {
    final $$SprawFamiliesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sprawFamilies,
      getReferencedColumn: (t) => t.groupId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SprawFamiliesTableFilterComposer(
            $db: $db,
            $table: $db.sprawFamilies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SprawGroupsTableOrderingComposer
    extends Composer<_$SprawnosciDb, $SprawGroupsTable> {
  $$SprawGroupsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tags => $composableBuilder(
    column: $table.tags,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get iconsMonochrome => $composableBuilder(
    column: $table.iconsMonochrome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortIndex => $composableBuilder(
    column: $table.sortIndex,
    builder: (column) => ColumnOrderings(column),
  );

  $$SprawBooksTableOrderingComposer get bookId {
    final $$SprawBooksTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.bookId,
      referencedTable: $db.sprawBooks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SprawBooksTableOrderingComposer(
            $db: $db,
            $table: $db.sprawBooks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SprawGroupsTableAnnotationComposer
    extends Composer<_$SprawnosciDb, $SprawGroupsTable> {
  $$SprawGroupsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get slug =>
      $composableBuilder(column: $table.slug, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tags =>
      $composableBuilder(column: $table.tags, builder: (column) => column);

  GeneratedColumn<bool> get iconsMonochrome => $composableBuilder(
    column: $table.iconsMonochrome,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sortIndex =>
      $composableBuilder(column: $table.sortIndex, builder: (column) => column);

  $$SprawBooksTableAnnotationComposer get bookId {
    final $$SprawBooksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.bookId,
      referencedTable: $db.sprawBooks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SprawBooksTableAnnotationComposer(
            $db: $db,
            $table: $db.sprawBooks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> sprawFamiliesRefs<T extends Object>(
    Expression<T> Function($$SprawFamiliesTableAnnotationComposer a) f,
  ) {
    final $$SprawFamiliesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sprawFamilies,
      getReferencedColumn: (t) => t.groupId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SprawFamiliesTableAnnotationComposer(
            $db: $db,
            $table: $db.sprawFamilies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SprawGroupsTableTableManager
    extends
        RootTableManager<
          _$SprawnosciDb,
          $SprawGroupsTable,
          SprawGroupRow,
          $$SprawGroupsTableFilterComposer,
          $$SprawGroupsTableOrderingComposer,
          $$SprawGroupsTableAnnotationComposer,
          $$SprawGroupsTableCreateCompanionBuilder,
          $$SprawGroupsTableUpdateCompanionBuilder,
          (SprawGroupRow, $$SprawGroupsTableReferences),
          SprawGroupRow,
          PrefetchHooks Function({bool bookId, bool sprawFamiliesRefs})
        > {
  $$SprawGroupsTableTableManager(_$SprawnosciDb db, $SprawGroupsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$SprawGroupsTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$SprawGroupsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () =>
                  $$SprawGroupsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> bookId = const Value.absent(),
                Value<String> slug = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String> tags = const Value.absent(),
                Value<bool?> iconsMonochrome = const Value.absent(),
                Value<int> sortIndex = const Value.absent(),
              }) => SprawGroupsCompanion(
                id: id,
                bookId: bookId,
                slug: slug,
                name: name,
                description: description,
                tags: tags,
                iconsMonochrome: iconsMonochrome,
                sortIndex: sortIndex,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int bookId,
                required String slug,
                required String name,
                Value<String?> description = const Value.absent(),
                required String tags,
                Value<bool?> iconsMonochrome = const Value.absent(),
                required int sortIndex,
              }) => SprawGroupsCompanion.insert(
                id: id,
                bookId: bookId,
                slug: slug,
                name: name,
                description: description,
                tags: tags,
                iconsMonochrome: iconsMonochrome,
                sortIndex: sortIndex,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable<$SprawGroupsTable, SprawGroupRow>(table),
                          $$SprawGroupsTableReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({bookId = false, sprawFamiliesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (sprawFamiliesRefs) db.sprawFamilies,
              ],
              addJoins: <
                T extends TableManagerState<
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic
                >
              >(state) {
                if (bookId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.bookId,
                            referencedTable: $$SprawGroupsTableReferences
                                ._bookIdTable(db),
                            referencedColumn:
                                $$SprawGroupsTableReferences
                                    ._bookIdTable(db)
                                    .id,
                          )
                          as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (sprawFamiliesRefs)
                    await $_getPrefetchedDataByColumns<
                      SprawGroupRow,
                      $SprawGroupsTable,
                      SprawFamilyRow,
                      $SprawFamiliesTable
                    >(
                      currentTable: table,
                      referencedTable: $$SprawGroupsTableReferences
                          ._sprawFamiliesRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$SprawGroupsTableReferences(
                                db,
                                table,
                                p0,
                              ).sprawFamiliesRefs,
                      currentColumn: 'id',
                      referencedColumn: 'group_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$SprawGroupsTableProcessedTableManager =
    ProcessedTableManager<
      _$SprawnosciDb,
      $SprawGroupsTable,
      SprawGroupRow,
      $$SprawGroupsTableFilterComposer,
      $$SprawGroupsTableOrderingComposer,
      $$SprawGroupsTableAnnotationComposer,
      $$SprawGroupsTableCreateCompanionBuilder,
      $$SprawGroupsTableUpdateCompanionBuilder,
      (SprawGroupRow, $$SprawGroupsTableReferences),
      SprawGroupRow,
      PrefetchHooks Function({bool bookId, bool sprawFamiliesRefs})
    >;
typedef $$SprawFamiliesTableCreateCompanionBuilder =
    SprawFamiliesCompanion Function({
      Value<int> id,
      required int groupId,
      required String slug,
      required String name,
      required String tags,
      Value<String?> fragment,
      Value<String?> fragmentAuthor,
      required String requirements,
      required String notesForLeaders,
      Value<bool?> iconsMonochrome,
      required int sortIndex,
    });
typedef $$SprawFamiliesTableUpdateCompanionBuilder =
    SprawFamiliesCompanion Function({
      Value<int> id,
      Value<int> groupId,
      Value<String> slug,
      Value<String> name,
      Value<String> tags,
      Value<String?> fragment,
      Value<String?> fragmentAuthor,
      Value<String> requirements,
      Value<String> notesForLeaders,
      Value<bool?> iconsMonochrome,
      Value<int> sortIndex,
    });

final class $$SprawFamiliesTableReferences
    extends
        BaseReferences<_$SprawnosciDb, $SprawFamiliesTable, SprawFamilyRow> {
  $$SprawFamiliesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SprawGroupsTable _groupIdTable(_$SprawnosciDb db) =>
      db.sprawGroups.createAlias('spraw_families__group_id__spraw_groups__id');

  $$SprawGroupsTableProcessedTableManager get groupId {
    final $_column = $_itemColumn<int>('group_id')!;

    final manager = $$SprawGroupsTableTableManager(
      $_db,
      $_db.sprawGroups,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_groupIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$SprawsTable, List<SprawRow>> _sprawsRefsTable(
    _$SprawnosciDb db,
  ) => MultiTypedResultKey.fromTable(
    db.spraws,
    aliasName: 'spraw_families__id__spraws__family_id',
  );

  $$SprawsTableProcessedTableManager get sprawsRefs {
    final manager = $$SprawsTableTableManager(
      $_db,
      $_db.spraws,
    ).filter((f) => f.familyId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_sprawsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SprawFamiliesTableFilterComposer
    extends Composer<_$SprawnosciDb, $SprawFamiliesTable> {
  $$SprawFamiliesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tags => $composableBuilder(
    column: $table.tags,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fragment => $composableBuilder(
    column: $table.fragment,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fragmentAuthor => $composableBuilder(
    column: $table.fragmentAuthor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get requirements => $composableBuilder(
    column: $table.requirements,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notesForLeaders => $composableBuilder(
    column: $table.notesForLeaders,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get iconsMonochrome => $composableBuilder(
    column: $table.iconsMonochrome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortIndex => $composableBuilder(
    column: $table.sortIndex,
    builder: (column) => ColumnFilters(column),
  );

  $$SprawGroupsTableFilterComposer get groupId {
    final $$SprawGroupsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.groupId,
      referencedTable: $db.sprawGroups,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SprawGroupsTableFilterComposer(
            $db: $db,
            $table: $db.sprawGroups,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> sprawsRefs(
    Expression<bool> Function($$SprawsTableFilterComposer f) f,
  ) {
    final $$SprawsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.spraws,
      getReferencedColumn: (t) => t.familyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SprawsTableFilterComposer(
            $db: $db,
            $table: $db.spraws,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SprawFamiliesTableOrderingComposer
    extends Composer<_$SprawnosciDb, $SprawFamiliesTable> {
  $$SprawFamiliesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tags => $composableBuilder(
    column: $table.tags,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fragment => $composableBuilder(
    column: $table.fragment,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fragmentAuthor => $composableBuilder(
    column: $table.fragmentAuthor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get requirements => $composableBuilder(
    column: $table.requirements,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notesForLeaders => $composableBuilder(
    column: $table.notesForLeaders,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get iconsMonochrome => $composableBuilder(
    column: $table.iconsMonochrome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortIndex => $composableBuilder(
    column: $table.sortIndex,
    builder: (column) => ColumnOrderings(column),
  );

  $$SprawGroupsTableOrderingComposer get groupId {
    final $$SprawGroupsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.groupId,
      referencedTable: $db.sprawGroups,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SprawGroupsTableOrderingComposer(
            $db: $db,
            $table: $db.sprawGroups,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SprawFamiliesTableAnnotationComposer
    extends Composer<_$SprawnosciDb, $SprawFamiliesTable> {
  $$SprawFamiliesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get slug =>
      $composableBuilder(column: $table.slug, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get tags =>
      $composableBuilder(column: $table.tags, builder: (column) => column);

  GeneratedColumn<String> get fragment =>
      $composableBuilder(column: $table.fragment, builder: (column) => column);

  GeneratedColumn<String> get fragmentAuthor => $composableBuilder(
    column: $table.fragmentAuthor,
    builder: (column) => column,
  );

  GeneratedColumn<String> get requirements => $composableBuilder(
    column: $table.requirements,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notesForLeaders => $composableBuilder(
    column: $table.notesForLeaders,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get iconsMonochrome => $composableBuilder(
    column: $table.iconsMonochrome,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sortIndex =>
      $composableBuilder(column: $table.sortIndex, builder: (column) => column);

  $$SprawGroupsTableAnnotationComposer get groupId {
    final $$SprawGroupsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.groupId,
      referencedTable: $db.sprawGroups,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SprawGroupsTableAnnotationComposer(
            $db: $db,
            $table: $db.sprawGroups,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> sprawsRefs<T extends Object>(
    Expression<T> Function($$SprawsTableAnnotationComposer a) f,
  ) {
    final $$SprawsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.spraws,
      getReferencedColumn: (t) => t.familyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SprawsTableAnnotationComposer(
            $db: $db,
            $table: $db.spraws,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SprawFamiliesTableTableManager
    extends
        RootTableManager<
          _$SprawnosciDb,
          $SprawFamiliesTable,
          SprawFamilyRow,
          $$SprawFamiliesTableFilterComposer,
          $$SprawFamiliesTableOrderingComposer,
          $$SprawFamiliesTableAnnotationComposer,
          $$SprawFamiliesTableCreateCompanionBuilder,
          $$SprawFamiliesTableUpdateCompanionBuilder,
          (SprawFamilyRow, $$SprawFamiliesTableReferences),
          SprawFamilyRow,
          PrefetchHooks Function({bool groupId, bool sprawsRefs})
        > {
  $$SprawFamiliesTableTableManager(_$SprawnosciDb db, $SprawFamiliesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$SprawFamiliesTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () =>
                  $$SprawFamiliesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $$SprawFamiliesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> groupId = const Value.absent(),
                Value<String> slug = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> tags = const Value.absent(),
                Value<String?> fragment = const Value.absent(),
                Value<String?> fragmentAuthor = const Value.absent(),
                Value<String> requirements = const Value.absent(),
                Value<String> notesForLeaders = const Value.absent(),
                Value<bool?> iconsMonochrome = const Value.absent(),
                Value<int> sortIndex = const Value.absent(),
              }) => SprawFamiliesCompanion(
                id: id,
                groupId: groupId,
                slug: slug,
                name: name,
                tags: tags,
                fragment: fragment,
                fragmentAuthor: fragmentAuthor,
                requirements: requirements,
                notesForLeaders: notesForLeaders,
                iconsMonochrome: iconsMonochrome,
                sortIndex: sortIndex,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int groupId,
                required String slug,
                required String name,
                required String tags,
                Value<String?> fragment = const Value.absent(),
                Value<String?> fragmentAuthor = const Value.absent(),
                required String requirements,
                required String notesForLeaders,
                Value<bool?> iconsMonochrome = const Value.absent(),
                required int sortIndex,
              }) => SprawFamiliesCompanion.insert(
                id: id,
                groupId: groupId,
                slug: slug,
                name: name,
                tags: tags,
                fragment: fragment,
                fragmentAuthor: fragmentAuthor,
                requirements: requirements,
                notesForLeaders: notesForLeaders,
                iconsMonochrome: iconsMonochrome,
                sortIndex: sortIndex,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable<$SprawFamiliesTable, SprawFamilyRow>(
                            table,
                          ),
                          $$SprawFamiliesTableReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({groupId = false, sprawsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (sprawsRefs) db.spraws],
              addJoins: <
                T extends TableManagerState<
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic
                >
              >(state) {
                if (groupId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.groupId,
                            referencedTable: $$SprawFamiliesTableReferences
                                ._groupIdTable(db),
                            referencedColumn:
                                $$SprawFamiliesTableReferences
                                    ._groupIdTable(db)
                                    .id,
                          )
                          as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (sprawsRefs)
                    await $_getPrefetchedDataByColumns<
                      SprawFamilyRow,
                      $SprawFamiliesTable,
                      SprawRow,
                      $SprawsTable
                    >(
                      currentTable: table,
                      referencedTable: $$SprawFamiliesTableReferences
                          ._sprawsRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$SprawFamiliesTableReferences(
                                db,
                                table,
                                p0,
                              ).sprawsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'family_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$SprawFamiliesTableProcessedTableManager =
    ProcessedTableManager<
      _$SprawnosciDb,
      $SprawFamiliesTable,
      SprawFamilyRow,
      $$SprawFamiliesTableFilterComposer,
      $$SprawFamiliesTableOrderingComposer,
      $$SprawFamiliesTableAnnotationComposer,
      $$SprawFamiliesTableCreateCompanionBuilder,
      $$SprawFamiliesTableUpdateCompanionBuilder,
      (SprawFamilyRow, $$SprawFamiliesTableReferences),
      SprawFamilyRow,
      PrefetchHooks Function({bool groupId, bool sprawsRefs})
    >;
typedef $$SprawsTableCreateCompanionBuilder =
    SprawsCompanion Function({
      Value<int> id,
      required int familyId,
      required String bookSlug,
      required String slug,
      required String uniqName,
      Value<String?> iconPath,
      required bool iconMonochrome,
      required String name,
      required String nameRaw,
      required String hiddenNames,
      required String hiddenNamesSearch,
      required int level,
      Value<String?> comment,
      Value<String?> commentRaw,
      required bool tasksAreExamples,
      required int sortIndex,
    });
typedef $$SprawsTableUpdateCompanionBuilder =
    SprawsCompanion Function({
      Value<int> id,
      Value<int> familyId,
      Value<String> bookSlug,
      Value<String> slug,
      Value<String> uniqName,
      Value<String?> iconPath,
      Value<bool> iconMonochrome,
      Value<String> name,
      Value<String> nameRaw,
      Value<String> hiddenNames,
      Value<String> hiddenNamesSearch,
      Value<int> level,
      Value<String?> comment,
      Value<String?> commentRaw,
      Value<bool> tasksAreExamples,
      Value<int> sortIndex,
    });

final class $$SprawsTableReferences
    extends BaseReferences<_$SprawnosciDb, $SprawsTable, SprawRow> {
  $$SprawsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $SprawFamiliesTable _familyIdTable(_$SprawnosciDb db) =>
      db.sprawFamilies.createAlias('spraws__family_id__spraw_families__id');

  $$SprawFamiliesTableProcessedTableManager get familyId {
    final $_column = $_itemColumn<int>('family_id')!;

    final manager = $$SprawFamiliesTableTableManager(
      $_db,
      $_db.sprawFamilies,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_familyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$SprawTasksTable, List<SprawTaskRow>>
  _sprawTasksRefsTable(_$SprawnosciDb db) => MultiTypedResultKey.fromTable(
    db.sprawTasks,
    aliasName: 'spraws__id__spraw_tasks__spraw_id',
  );

  $$SprawTasksTableProcessedTableManager get sprawTasksRefs {
    final manager = $$SprawTasksTableTableManager(
      $_db,
      $_db.sprawTasks,
    ).filter((f) => f.sprawId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_sprawTasksRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SprawExternalsTable, List<SprawExternalRow>>
  _sprawExternalsRefsTable(_$SprawnosciDb db) => MultiTypedResultKey.fromTable(
    db.sprawExternals,
    aliasName: 'spraws__id__spraw_externals__spraw_id',
  );

  $$SprawExternalsTableProcessedTableManager get sprawExternalsRefs {
    final manager = $$SprawExternalsTableTableManager(
      $_db,
      $_db.sprawExternals,
    ).filter((f) => f.sprawId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_sprawExternalsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SprawsTableFilterComposer
    extends Composer<_$SprawnosciDb, $SprawsTable> {
  $$SprawsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bookSlug => $composableBuilder(
    column: $table.bookSlug,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get uniqName => $composableBuilder(
    column: $table.uniqName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get iconPath => $composableBuilder(
    column: $table.iconPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get iconMonochrome => $composableBuilder(
    column: $table.iconMonochrome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameRaw => $composableBuilder(
    column: $table.nameRaw,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hiddenNames => $composableBuilder(
    column: $table.hiddenNames,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hiddenNamesSearch => $composableBuilder(
    column: $table.hiddenNamesSearch,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get comment => $composableBuilder(
    column: $table.comment,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get commentRaw => $composableBuilder(
    column: $table.commentRaw,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get tasksAreExamples => $composableBuilder(
    column: $table.tasksAreExamples,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortIndex => $composableBuilder(
    column: $table.sortIndex,
    builder: (column) => ColumnFilters(column),
  );

  $$SprawFamiliesTableFilterComposer get familyId {
    final $$SprawFamiliesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.familyId,
      referencedTable: $db.sprawFamilies,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SprawFamiliesTableFilterComposer(
            $db: $db,
            $table: $db.sprawFamilies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> sprawTasksRefs(
    Expression<bool> Function($$SprawTasksTableFilterComposer f) f,
  ) {
    final $$SprawTasksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sprawTasks,
      getReferencedColumn: (t) => t.sprawId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SprawTasksTableFilterComposer(
            $db: $db,
            $table: $db.sprawTasks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> sprawExternalsRefs(
    Expression<bool> Function($$SprawExternalsTableFilterComposer f) f,
  ) {
    final $$SprawExternalsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sprawExternals,
      getReferencedColumn: (t) => t.sprawId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SprawExternalsTableFilterComposer(
            $db: $db,
            $table: $db.sprawExternals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SprawsTableOrderingComposer
    extends Composer<_$SprawnosciDb, $SprawsTable> {
  $$SprawsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bookSlug => $composableBuilder(
    column: $table.bookSlug,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get uniqName => $composableBuilder(
    column: $table.uniqName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get iconPath => $composableBuilder(
    column: $table.iconPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get iconMonochrome => $composableBuilder(
    column: $table.iconMonochrome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameRaw => $composableBuilder(
    column: $table.nameRaw,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hiddenNames => $composableBuilder(
    column: $table.hiddenNames,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hiddenNamesSearch => $composableBuilder(
    column: $table.hiddenNamesSearch,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get comment => $composableBuilder(
    column: $table.comment,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get commentRaw => $composableBuilder(
    column: $table.commentRaw,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get tasksAreExamples => $composableBuilder(
    column: $table.tasksAreExamples,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortIndex => $composableBuilder(
    column: $table.sortIndex,
    builder: (column) => ColumnOrderings(column),
  );

  $$SprawFamiliesTableOrderingComposer get familyId {
    final $$SprawFamiliesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.familyId,
      referencedTable: $db.sprawFamilies,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SprawFamiliesTableOrderingComposer(
            $db: $db,
            $table: $db.sprawFamilies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SprawsTableAnnotationComposer
    extends Composer<_$SprawnosciDb, $SprawsTable> {
  $$SprawsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get bookSlug =>
      $composableBuilder(column: $table.bookSlug, builder: (column) => column);

  GeneratedColumn<String> get slug =>
      $composableBuilder(column: $table.slug, builder: (column) => column);

  GeneratedColumn<String> get uniqName =>
      $composableBuilder(column: $table.uniqName, builder: (column) => column);

  GeneratedColumn<String> get iconPath =>
      $composableBuilder(column: $table.iconPath, builder: (column) => column);

  GeneratedColumn<bool> get iconMonochrome => $composableBuilder(
    column: $table.iconMonochrome,
    builder: (column) => column,
  );

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get nameRaw =>
      $composableBuilder(column: $table.nameRaw, builder: (column) => column);

  GeneratedColumn<String> get hiddenNames => $composableBuilder(
    column: $table.hiddenNames,
    builder: (column) => column,
  );

  GeneratedColumn<String> get hiddenNamesSearch => $composableBuilder(
    column: $table.hiddenNamesSearch,
    builder: (column) => column,
  );

  GeneratedColumn<int> get level =>
      $composableBuilder(column: $table.level, builder: (column) => column);

  GeneratedColumn<String> get comment =>
      $composableBuilder(column: $table.comment, builder: (column) => column);

  GeneratedColumn<String> get commentRaw => $composableBuilder(
    column: $table.commentRaw,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get tasksAreExamples => $composableBuilder(
    column: $table.tasksAreExamples,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sortIndex =>
      $composableBuilder(column: $table.sortIndex, builder: (column) => column);

  $$SprawFamiliesTableAnnotationComposer get familyId {
    final $$SprawFamiliesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.familyId,
      referencedTable: $db.sprawFamilies,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SprawFamiliesTableAnnotationComposer(
            $db: $db,
            $table: $db.sprawFamilies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> sprawTasksRefs<T extends Object>(
    Expression<T> Function($$SprawTasksTableAnnotationComposer a) f,
  ) {
    final $$SprawTasksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sprawTasks,
      getReferencedColumn: (t) => t.sprawId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SprawTasksTableAnnotationComposer(
            $db: $db,
            $table: $db.sprawTasks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> sprawExternalsRefs<T extends Object>(
    Expression<T> Function($$SprawExternalsTableAnnotationComposer a) f,
  ) {
    final $$SprawExternalsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sprawExternals,
      getReferencedColumn: (t) => t.sprawId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SprawExternalsTableAnnotationComposer(
            $db: $db,
            $table: $db.sprawExternals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SprawsTableTableManager
    extends
        RootTableManager<
          _$SprawnosciDb,
          $SprawsTable,
          SprawRow,
          $$SprawsTableFilterComposer,
          $$SprawsTableOrderingComposer,
          $$SprawsTableAnnotationComposer,
          $$SprawsTableCreateCompanionBuilder,
          $$SprawsTableUpdateCompanionBuilder,
          (SprawRow, $$SprawsTableReferences),
          SprawRow,
          PrefetchHooks Function({
            bool familyId,
            bool sprawTasksRefs,
            bool sprawExternalsRefs,
          })
        > {
  $$SprawsTableTableManager(_$SprawnosciDb db, $SprawsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$SprawsTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$SprawsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $$SprawsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> familyId = const Value.absent(),
                Value<String> bookSlug = const Value.absent(),
                Value<String> slug = const Value.absent(),
                Value<String> uniqName = const Value.absent(),
                Value<String?> iconPath = const Value.absent(),
                Value<bool> iconMonochrome = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> nameRaw = const Value.absent(),
                Value<String> hiddenNames = const Value.absent(),
                Value<String> hiddenNamesSearch = const Value.absent(),
                Value<int> level = const Value.absent(),
                Value<String?> comment = const Value.absent(),
                Value<String?> commentRaw = const Value.absent(),
                Value<bool> tasksAreExamples = const Value.absent(),
                Value<int> sortIndex = const Value.absent(),
              }) => SprawsCompanion(
                id: id,
                familyId: familyId,
                bookSlug: bookSlug,
                slug: slug,
                uniqName: uniqName,
                iconPath: iconPath,
                iconMonochrome: iconMonochrome,
                name: name,
                nameRaw: nameRaw,
                hiddenNames: hiddenNames,
                hiddenNamesSearch: hiddenNamesSearch,
                level: level,
                comment: comment,
                commentRaw: commentRaw,
                tasksAreExamples: tasksAreExamples,
                sortIndex: sortIndex,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int familyId,
                required String bookSlug,
                required String slug,
                required String uniqName,
                Value<String?> iconPath = const Value.absent(),
                required bool iconMonochrome,
                required String name,
                required String nameRaw,
                required String hiddenNames,
                required String hiddenNamesSearch,
                required int level,
                Value<String?> comment = const Value.absent(),
                Value<String?> commentRaw = const Value.absent(),
                required bool tasksAreExamples,
                required int sortIndex,
              }) => SprawsCompanion.insert(
                id: id,
                familyId: familyId,
                bookSlug: bookSlug,
                slug: slug,
                uniqName: uniqName,
                iconPath: iconPath,
                iconMonochrome: iconMonochrome,
                name: name,
                nameRaw: nameRaw,
                hiddenNames: hiddenNames,
                hiddenNamesSearch: hiddenNamesSearch,
                level: level,
                comment: comment,
                commentRaw: commentRaw,
                tasksAreExamples: tasksAreExamples,
                sortIndex: sortIndex,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable<$SprawsTable, SprawRow>(table),
                          $$SprawsTableReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({
            familyId = false,
            sprawTasksRefs = false,
            sprawExternalsRefs = false,
          }) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (sprawTasksRefs) db.sprawTasks,
                if (sprawExternalsRefs) db.sprawExternals,
              ],
              addJoins: <
                T extends TableManagerState<
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic
                >
              >(state) {
                if (familyId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.familyId,
                            referencedTable: $$SprawsTableReferences
                                ._familyIdTable(db),
                            referencedColumn:
                                $$SprawsTableReferences._familyIdTable(db).id,
                          )
                          as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (sprawTasksRefs)
                    await $_getPrefetchedDataByColumns<
                      SprawRow,
                      $SprawsTable,
                      SprawTaskRow,
                      $SprawTasksTable
                    >(
                      currentTable: table,
                      referencedTable: $$SprawsTableReferences
                          ._sprawTasksRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$SprawsTableReferences(
                                db,
                                table,
                                p0,
                              ).sprawTasksRefs,
                      currentColumn: 'id',
                      referencedColumn: 'spraw_id',
                      typedResults: items,
                    ),
                  if (sprawExternalsRefs)
                    await $_getPrefetchedDataByColumns<
                      SprawRow,
                      $SprawsTable,
                      SprawExternalRow,
                      $SprawExternalsTable
                    >(
                      currentTable: table,
                      referencedTable: $$SprawsTableReferences
                          ._sprawExternalsRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$SprawsTableReferences(
                                db,
                                table,
                                p0,
                              ).sprawExternalsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'spraw_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$SprawsTableProcessedTableManager =
    ProcessedTableManager<
      _$SprawnosciDb,
      $SprawsTable,
      SprawRow,
      $$SprawsTableFilterComposer,
      $$SprawsTableOrderingComposer,
      $$SprawsTableAnnotationComposer,
      $$SprawsTableCreateCompanionBuilder,
      $$SprawsTableUpdateCompanionBuilder,
      (SprawRow, $$SprawsTableReferences),
      SprawRow,
      PrefetchHooks Function({
        bool familyId,
        bool sprawTasksRefs,
        bool sprawExternalsRefs,
      })
    >;
typedef $$SprawTasksTableCreateCompanionBuilder =
    SprawTasksCompanion Function({
      Value<int> id,
      required int sprawId,
      required String uniqName,
      required String textContent,
      required String textRaw,
      required int taskIndex,
    });
typedef $$SprawTasksTableUpdateCompanionBuilder =
    SprawTasksCompanion Function({
      Value<int> id,
      Value<int> sprawId,
      Value<String> uniqName,
      Value<String> textContent,
      Value<String> textRaw,
      Value<int> taskIndex,
    });

final class $$SprawTasksTableReferences
    extends BaseReferences<_$SprawnosciDb, $SprawTasksTable, SprawTaskRow> {
  $$SprawTasksTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $SprawsTable _sprawIdTable(_$SprawnosciDb db) =>
      db.spraws.createAlias('spraw_tasks__spraw_id__spraws__id');

  $$SprawsTableProcessedTableManager get sprawId {
    final $_column = $_itemColumn<int>('spraw_id')!;

    final manager = $$SprawsTableTableManager(
      $_db,
      $_db.spraws,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sprawIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SprawTasksTableFilterComposer
    extends Composer<_$SprawnosciDb, $SprawTasksTable> {
  $$SprawTasksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get uniqName => $composableBuilder(
    column: $table.uniqName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get textContent => $composableBuilder(
    column: $table.textContent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get textRaw => $composableBuilder(
    column: $table.textRaw,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get taskIndex => $composableBuilder(
    column: $table.taskIndex,
    builder: (column) => ColumnFilters(column),
  );

  $$SprawsTableFilterComposer get sprawId {
    final $$SprawsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sprawId,
      referencedTable: $db.spraws,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SprawsTableFilterComposer(
            $db: $db,
            $table: $db.spraws,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SprawTasksTableOrderingComposer
    extends Composer<_$SprawnosciDb, $SprawTasksTable> {
  $$SprawTasksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get uniqName => $composableBuilder(
    column: $table.uniqName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get textContent => $composableBuilder(
    column: $table.textContent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get textRaw => $composableBuilder(
    column: $table.textRaw,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get taskIndex => $composableBuilder(
    column: $table.taskIndex,
    builder: (column) => ColumnOrderings(column),
  );

  $$SprawsTableOrderingComposer get sprawId {
    final $$SprawsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sprawId,
      referencedTable: $db.spraws,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SprawsTableOrderingComposer(
            $db: $db,
            $table: $db.spraws,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SprawTasksTableAnnotationComposer
    extends Composer<_$SprawnosciDb, $SprawTasksTable> {
  $$SprawTasksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get uniqName =>
      $composableBuilder(column: $table.uniqName, builder: (column) => column);

  GeneratedColumn<String> get textContent => $composableBuilder(
    column: $table.textContent,
    builder: (column) => column,
  );

  GeneratedColumn<String> get textRaw =>
      $composableBuilder(column: $table.textRaw, builder: (column) => column);

  GeneratedColumn<int> get taskIndex =>
      $composableBuilder(column: $table.taskIndex, builder: (column) => column);

  $$SprawsTableAnnotationComposer get sprawId {
    final $$SprawsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sprawId,
      referencedTable: $db.spraws,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SprawsTableAnnotationComposer(
            $db: $db,
            $table: $db.spraws,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SprawTasksTableTableManager
    extends
        RootTableManager<
          _$SprawnosciDb,
          $SprawTasksTable,
          SprawTaskRow,
          $$SprawTasksTableFilterComposer,
          $$SprawTasksTableOrderingComposer,
          $$SprawTasksTableAnnotationComposer,
          $$SprawTasksTableCreateCompanionBuilder,
          $$SprawTasksTableUpdateCompanionBuilder,
          (SprawTaskRow, $$SprawTasksTableReferences),
          SprawTaskRow,
          PrefetchHooks Function({bool sprawId})
        > {
  $$SprawTasksTableTableManager(_$SprawnosciDb db, $SprawTasksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$SprawTasksTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$SprawTasksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $$SprawTasksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> sprawId = const Value.absent(),
                Value<String> uniqName = const Value.absent(),
                Value<String> textContent = const Value.absent(),
                Value<String> textRaw = const Value.absent(),
                Value<int> taskIndex = const Value.absent(),
              }) => SprawTasksCompanion(
                id: id,
                sprawId: sprawId,
                uniqName: uniqName,
                textContent: textContent,
                textRaw: textRaw,
                taskIndex: taskIndex,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int sprawId,
                required String uniqName,
                required String textContent,
                required String textRaw,
                required int taskIndex,
              }) => SprawTasksCompanion.insert(
                id: id,
                sprawId: sprawId,
                uniqName: uniqName,
                textContent: textContent,
                textRaw: textRaw,
                taskIndex: taskIndex,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable<$SprawTasksTable, SprawTaskRow>(table),
                          $$SprawTasksTableReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({sprawId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                T extends TableManagerState<
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic
                >
              >(state) {
                if (sprawId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.sprawId,
                            referencedTable: $$SprawTasksTableReferences
                                ._sprawIdTable(db),
                            referencedColumn:
                                $$SprawTasksTableReferences
                                    ._sprawIdTable(db)
                                    .id,
                          )
                          as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$SprawTasksTableProcessedTableManager =
    ProcessedTableManager<
      _$SprawnosciDb,
      $SprawTasksTable,
      SprawTaskRow,
      $$SprawTasksTableFilterComposer,
      $$SprawTasksTableOrderingComposer,
      $$SprawTasksTableAnnotationComposer,
      $$SprawTasksTableCreateCompanionBuilder,
      $$SprawTasksTableUpdateCompanionBuilder,
      (SprawTaskRow, $$SprawTasksTableReferences),
      SprawTaskRow,
      PrefetchHooks Function({bool sprawId})
    >;
typedef $$SprawExternalsTableCreateCompanionBuilder =
    SprawExternalsCompanion Function({
      Value<int> id,
      required int sprawId,
      required String yamlContent,
    });
typedef $$SprawExternalsTableUpdateCompanionBuilder =
    SprawExternalsCompanion Function({
      Value<int> id,
      Value<int> sprawId,
      Value<String> yamlContent,
    });

final class $$SprawExternalsTableReferences
    extends
        BaseReferences<_$SprawnosciDb, $SprawExternalsTable, SprawExternalRow> {
  $$SprawExternalsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SprawsTable _sprawIdTable(_$SprawnosciDb db) =>
      db.spraws.createAlias('spraw_externals__spraw_id__spraws__id');

  $$SprawsTableProcessedTableManager get sprawId {
    final $_column = $_itemColumn<int>('spraw_id')!;

    final manager = $$SprawsTableTableManager(
      $_db,
      $_db.spraws,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sprawIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SprawExternalsTableFilterComposer
    extends Composer<_$SprawnosciDb, $SprawExternalsTable> {
  $$SprawExternalsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get yamlContent => $composableBuilder(
    column: $table.yamlContent,
    builder: (column) => ColumnFilters(column),
  );

  $$SprawsTableFilterComposer get sprawId {
    final $$SprawsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sprawId,
      referencedTable: $db.spraws,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SprawsTableFilterComposer(
            $db: $db,
            $table: $db.spraws,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SprawExternalsTableOrderingComposer
    extends Composer<_$SprawnosciDb, $SprawExternalsTable> {
  $$SprawExternalsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get yamlContent => $composableBuilder(
    column: $table.yamlContent,
    builder: (column) => ColumnOrderings(column),
  );

  $$SprawsTableOrderingComposer get sprawId {
    final $$SprawsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sprawId,
      referencedTable: $db.spraws,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SprawsTableOrderingComposer(
            $db: $db,
            $table: $db.spraws,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SprawExternalsTableAnnotationComposer
    extends Composer<_$SprawnosciDb, $SprawExternalsTable> {
  $$SprawExternalsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get yamlContent => $composableBuilder(
    column: $table.yamlContent,
    builder: (column) => column,
  );

  $$SprawsTableAnnotationComposer get sprawId {
    final $$SprawsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sprawId,
      referencedTable: $db.spraws,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SprawsTableAnnotationComposer(
            $db: $db,
            $table: $db.spraws,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SprawExternalsTableTableManager
    extends
        RootTableManager<
          _$SprawnosciDb,
          $SprawExternalsTable,
          SprawExternalRow,
          $$SprawExternalsTableFilterComposer,
          $$SprawExternalsTableOrderingComposer,
          $$SprawExternalsTableAnnotationComposer,
          $$SprawExternalsTableCreateCompanionBuilder,
          $$SprawExternalsTableUpdateCompanionBuilder,
          (SprawExternalRow, $$SprawExternalsTableReferences),
          SprawExternalRow,
          PrefetchHooks Function({bool sprawId})
        > {
  $$SprawExternalsTableTableManager(
    _$SprawnosciDb db,
    $SprawExternalsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$SprawExternalsTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () =>
                  $$SprawExternalsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $$SprawExternalsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> sprawId = const Value.absent(),
                Value<String> yamlContent = const Value.absent(),
              }) => SprawExternalsCompanion(
                id: id,
                sprawId: sprawId,
                yamlContent: yamlContent,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int sprawId,
                required String yamlContent,
              }) => SprawExternalsCompanion.insert(
                id: id,
                sprawId: sprawId,
                yamlContent: yamlContent,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable<$SprawExternalsTable, SprawExternalRow>(
                            table,
                          ),
                          $$SprawExternalsTableReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({sprawId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                T extends TableManagerState<
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic
                >
              >(state) {
                if (sprawId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.sprawId,
                            referencedTable: $$SprawExternalsTableReferences
                                ._sprawIdTable(db),
                            referencedColumn:
                                $$SprawExternalsTableReferences
                                    ._sprawIdTable(db)
                                    .id,
                          )
                          as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$SprawExternalsTableProcessedTableManager =
    ProcessedTableManager<
      _$SprawnosciDb,
      $SprawExternalsTable,
      SprawExternalRow,
      $$SprawExternalsTableFilterComposer,
      $$SprawExternalsTableOrderingComposer,
      $$SprawExternalsTableAnnotationComposer,
      $$SprawExternalsTableCreateCompanionBuilder,
      $$SprawExternalsTableUpdateCompanionBuilder,
      (SprawExternalRow, $$SprawExternalsTableReferences),
      SprawExternalRow,
      PrefetchHooks Function({bool sprawId})
    >;
typedef $$SprawnosciDbInfoTableCreateCompanionBuilder =
    SprawnosciDbInfoCompanion Function({
      required String key,
      required String value,
      Value<int> rowid,
    });
typedef $$SprawnosciDbInfoTableUpdateCompanionBuilder =
    SprawnosciDbInfoCompanion Function({
      Value<String> key,
      Value<String> value,
      Value<int> rowid,
    });

class $$SprawnosciDbInfoTableFilterComposer
    extends Composer<_$SprawnosciDb, $SprawnosciDbInfoTable> {
  $$SprawnosciDbInfoTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SprawnosciDbInfoTableOrderingComposer
    extends Composer<_$SprawnosciDb, $SprawnosciDbInfoTable> {
  $$SprawnosciDbInfoTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SprawnosciDbInfoTableAnnotationComposer
    extends Composer<_$SprawnosciDb, $SprawnosciDbInfoTable> {
  $$SprawnosciDbInfoTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$SprawnosciDbInfoTableTableManager
    extends
        RootTableManager<
          _$SprawnosciDb,
          $SprawnosciDbInfoTable,
          SprawnosciDbInfoRow,
          $$SprawnosciDbInfoTableFilterComposer,
          $$SprawnosciDbInfoTableOrderingComposer,
          $$SprawnosciDbInfoTableAnnotationComposer,
          $$SprawnosciDbInfoTableCreateCompanionBuilder,
          $$SprawnosciDbInfoTableUpdateCompanionBuilder,
          (
            SprawnosciDbInfoRow,
            BaseReferences<
              _$SprawnosciDb,
              $SprawnosciDbInfoTable,
              SprawnosciDbInfoRow
            >,
          ),
          SprawnosciDbInfoRow,
          PrefetchHooks Function()
        > {
  $$SprawnosciDbInfoTableTableManager(
    _$SprawnosciDb db,
    $SprawnosciDbInfoTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () =>
                  $$SprawnosciDbInfoTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$SprawnosciDbInfoTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer:
              () => $$SprawnosciDbInfoTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> key = const Value.absent(),
                Value<String> value = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SprawnosciDbInfoCompanion(
                key: key,
                value: value,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String key,
                required String value,
                Value<int> rowid = const Value.absent(),
              }) => SprawnosciDbInfoCompanion.insert(
                key: key,
                value: value,
                rowid: rowid,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable<
                            $SprawnosciDbInfoTable,
                            SprawnosciDbInfoRow
                          >(table),
                          BaseReferences<
                            _$SprawnosciDb,
                            $SprawnosciDbInfoTable,
                            SprawnosciDbInfoRow
                          >(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SprawnosciDbInfoTableProcessedTableManager =
    ProcessedTableManager<
      _$SprawnosciDb,
      $SprawnosciDbInfoTable,
      SprawnosciDbInfoRow,
      $$SprawnosciDbInfoTableFilterComposer,
      $$SprawnosciDbInfoTableOrderingComposer,
      $$SprawnosciDbInfoTableAnnotationComposer,
      $$SprawnosciDbInfoTableCreateCompanionBuilder,
      $$SprawnosciDbInfoTableUpdateCompanionBuilder,
      (
        SprawnosciDbInfoRow,
        BaseReferences<
          _$SprawnosciDb,
          $SprawnosciDbInfoTable,
          SprawnosciDbInfoRow
        >,
      ),
      SprawnosciDbInfoRow,
      PrefetchHooks Function()
    >;

class $SprawnosciDbManager {
  final _$SprawnosciDb _db;
  $SprawnosciDbManager(this._db);
  $$SprawBooksTableTableManager get sprawBooks =>
      $$SprawBooksTableTableManager(_db, _db.sprawBooks);
  $$SprawGroupsTableTableManager get sprawGroups =>
      $$SprawGroupsTableTableManager(_db, _db.sprawGroups);
  $$SprawFamiliesTableTableManager get sprawFamilies =>
      $$SprawFamiliesTableTableManager(_db, _db.sprawFamilies);
  $$SprawsTableTableManager get spraws =>
      $$SprawsTableTableManager(_db, _db.spraws);
  $$SprawTasksTableTableManager get sprawTasks =>
      $$SprawTasksTableTableManager(_db, _db.sprawTasks);
  $$SprawExternalsTableTableManager get sprawExternals =>
      $$SprawExternalsTableTableManager(_db, _db.sprawExternals);
  $$SprawnosciDbInfoTableTableManager get sprawnosciDbInfo =>
      $$SprawnosciDbInfoTableTableManager(_db, _db.sprawnosciDbInfo);
}
