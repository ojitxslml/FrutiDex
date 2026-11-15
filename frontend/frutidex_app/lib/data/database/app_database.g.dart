// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $SpeciesTableTable extends SpeciesTable
    with TableInfo<$SpeciesTableTable, SpeciesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SpeciesTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _scientificNameMeta = const VerificationMeta(
    'scientificName',
  );
  @override
  late final GeneratedColumn<String> scientificName = GeneratedColumn<String>(
    'scientific_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _iconNameMeta = const VerificationMeta(
    'iconName',
  );
  @override
  late final GeneratedColumn<String> iconName = GeneratedColumn<String>(
    'icon_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _imageUrlMeta = const VerificationMeta(
    'imageUrl',
  );
  @override
  late final GeneratedColumn<String> imageUrl = GeneratedColumn<String>(
    'image_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    scientificName,
    iconName,
    imageUrl,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'species';
  @override
  VerificationContext validateIntegrity(
    Insertable<SpeciesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('scientific_name')) {
      context.handle(
        _scientificNameMeta,
        scientificName.isAcceptableOrUnknown(
          data['scientific_name']!,
          _scientificNameMeta,
        ),
      );
    }
    if (data.containsKey('icon_name')) {
      context.handle(
        _iconNameMeta,
        iconName.isAcceptableOrUnknown(data['icon_name']!, _iconNameMeta),
      );
    }
    if (data.containsKey('image_url')) {
      context.handle(
        _imageUrlMeta,
        imageUrl.isAcceptableOrUnknown(data['image_url']!, _imageUrlMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SpeciesTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SpeciesTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      scientificName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scientific_name'],
      ),
      iconName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon_name'],
      ),
      imageUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_url'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $SpeciesTableTable createAlias(String alias) {
    return $SpeciesTableTable(attachedDatabase, alias);
  }
}

class SpeciesTableData extends DataClass
    implements Insertable<SpeciesTableData> {
  final int id;
  final String? scientificName;
  final String? iconName;
  final String? imageUrl;
  final DateTime createdAt;
  final DateTime updatedAt;
  const SpeciesTableData({
    required this.id,
    this.scientificName,
    this.iconName,
    this.imageUrl,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || scientificName != null) {
      map['scientific_name'] = Variable<String>(scientificName);
    }
    if (!nullToAbsent || iconName != null) {
      map['icon_name'] = Variable<String>(iconName);
    }
    if (!nullToAbsent || imageUrl != null) {
      map['image_url'] = Variable<String>(imageUrl);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  SpeciesTableCompanion toCompanion(bool nullToAbsent) {
    return SpeciesTableCompanion(
      id: Value(id),
      scientificName: scientificName == null && nullToAbsent
          ? const Value.absent()
          : Value(scientificName),
      iconName: iconName == null && nullToAbsent
          ? const Value.absent()
          : Value(iconName),
      imageUrl: imageUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(imageUrl),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory SpeciesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SpeciesTableData(
      id: serializer.fromJson<int>(json['id']),
      scientificName: serializer.fromJson<String?>(json['scientificName']),
      iconName: serializer.fromJson<String?>(json['iconName']),
      imageUrl: serializer.fromJson<String?>(json['imageUrl']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'scientificName': serializer.toJson<String?>(scientificName),
      'iconName': serializer.toJson<String?>(iconName),
      'imageUrl': serializer.toJson<String?>(imageUrl),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  SpeciesTableData copyWith({
    int? id,
    Value<String?> scientificName = const Value.absent(),
    Value<String?> iconName = const Value.absent(),
    Value<String?> imageUrl = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => SpeciesTableData(
    id: id ?? this.id,
    scientificName: scientificName.present
        ? scientificName.value
        : this.scientificName,
    iconName: iconName.present ? iconName.value : this.iconName,
    imageUrl: imageUrl.present ? imageUrl.value : this.imageUrl,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  SpeciesTableData copyWithCompanion(SpeciesTableCompanion data) {
    return SpeciesTableData(
      id: data.id.present ? data.id.value : this.id,
      scientificName: data.scientificName.present
          ? data.scientificName.value
          : this.scientificName,
      iconName: data.iconName.present ? data.iconName.value : this.iconName,
      imageUrl: data.imageUrl.present ? data.imageUrl.value : this.imageUrl,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SpeciesTableData(')
          ..write('id: $id, ')
          ..write('scientificName: $scientificName, ')
          ..write('iconName: $iconName, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, scientificName, iconName, imageUrl, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SpeciesTableData &&
          other.id == this.id &&
          other.scientificName == this.scientificName &&
          other.iconName == this.iconName &&
          other.imageUrl == this.imageUrl &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class SpeciesTableCompanion extends UpdateCompanion<SpeciesTableData> {
  final Value<int> id;
  final Value<String?> scientificName;
  final Value<String?> iconName;
  final Value<String?> imageUrl;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const SpeciesTableCompanion({
    this.id = const Value.absent(),
    this.scientificName = const Value.absent(),
    this.iconName = const Value.absent(),
    this.imageUrl = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  SpeciesTableCompanion.insert({
    this.id = const Value.absent(),
    this.scientificName = const Value.absent(),
    this.iconName = const Value.absent(),
    this.imageUrl = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<SpeciesTableData> custom({
    Expression<int>? id,
    Expression<String>? scientificName,
    Expression<String>? iconName,
    Expression<String>? imageUrl,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (scientificName != null) 'scientific_name': scientificName,
      if (iconName != null) 'icon_name': iconName,
      if (imageUrl != null) 'image_url': imageUrl,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  SpeciesTableCompanion copyWith({
    Value<int>? id,
    Value<String?>? scientificName,
    Value<String?>? iconName,
    Value<String?>? imageUrl,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return SpeciesTableCompanion(
      id: id ?? this.id,
      scientificName: scientificName ?? this.scientificName,
      iconName: iconName ?? this.iconName,
      imageUrl: imageUrl ?? this.imageUrl,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (scientificName.present) {
      map['scientific_name'] = Variable<String>(scientificName.value);
    }
    if (iconName.present) {
      map['icon_name'] = Variable<String>(iconName.value);
    }
    if (imageUrl.present) {
      map['image_url'] = Variable<String>(imageUrl.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SpeciesTableCompanion(')
          ..write('id: $id, ')
          ..write('scientificName: $scientificName, ')
          ..write('iconName: $iconName, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $SpeciesTranslationsTableTable extends SpeciesTranslationsTable
    with
        TableInfo<
          $SpeciesTranslationsTableTable,
          SpeciesTranslationsTableData
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SpeciesTranslationsTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _speciesIdMeta = const VerificationMeta(
    'speciesId',
  );
  @override
  late final GeneratedColumn<int> speciesId = GeneratedColumn<int>(
    'species_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES species (id)',
    ),
  );
  static const VerificationMeta _languageCodeMeta = const VerificationMeta(
    'languageCode',
  );
  @override
  late final GeneratedColumn<String> languageCode = GeneratedColumn<String>(
    'language_code',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 2,
      maxTextLength: 10,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _commonNameMeta = const VerificationMeta(
    'commonName',
  );
  @override
  late final GeneratedColumn<String> commonName = GeneratedColumn<String>(
    'common_name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 100),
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    speciesId,
    languageCode,
    commonName,
    description,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'species_translations';
  @override
  VerificationContext validateIntegrity(
    Insertable<SpeciesTranslationsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('species_id')) {
      context.handle(
        _speciesIdMeta,
        speciesId.isAcceptableOrUnknown(data['species_id']!, _speciesIdMeta),
      );
    } else if (isInserting) {
      context.missing(_speciesIdMeta);
    }
    if (data.containsKey('language_code')) {
      context.handle(
        _languageCodeMeta,
        languageCode.isAcceptableOrUnknown(
          data['language_code']!,
          _languageCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_languageCodeMeta);
    }
    if (data.containsKey('common_name')) {
      context.handle(
        _commonNameMeta,
        commonName.isAcceptableOrUnknown(data['common_name']!, _commonNameMeta),
      );
    } else if (isInserting) {
      context.missing(_commonNameMeta);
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
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {speciesId, languageCode},
  ];
  @override
  SpeciesTranslationsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SpeciesTranslationsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      speciesId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}species_id'],
      )!,
      languageCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}language_code'],
      )!,
      commonName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}common_name'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
    );
  }

  @override
  $SpeciesTranslationsTableTable createAlias(String alias) {
    return $SpeciesTranslationsTableTable(attachedDatabase, alias);
  }
}

class SpeciesTranslationsTableData extends DataClass
    implements Insertable<SpeciesTranslationsTableData> {
  final int id;
  final int speciesId;
  final String languageCode;
  final String commonName;
  final String? description;
  const SpeciesTranslationsTableData({
    required this.id,
    required this.speciesId,
    required this.languageCode,
    required this.commonName,
    this.description,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['species_id'] = Variable<int>(speciesId);
    map['language_code'] = Variable<String>(languageCode);
    map['common_name'] = Variable<String>(commonName);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    return map;
  }

  SpeciesTranslationsTableCompanion toCompanion(bool nullToAbsent) {
    return SpeciesTranslationsTableCompanion(
      id: Value(id),
      speciesId: Value(speciesId),
      languageCode: Value(languageCode),
      commonName: Value(commonName),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
    );
  }

  factory SpeciesTranslationsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SpeciesTranslationsTableData(
      id: serializer.fromJson<int>(json['id']),
      speciesId: serializer.fromJson<int>(json['speciesId']),
      languageCode: serializer.fromJson<String>(json['languageCode']),
      commonName: serializer.fromJson<String>(json['commonName']),
      description: serializer.fromJson<String?>(json['description']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'speciesId': serializer.toJson<int>(speciesId),
      'languageCode': serializer.toJson<String>(languageCode),
      'commonName': serializer.toJson<String>(commonName),
      'description': serializer.toJson<String?>(description),
    };
  }

  SpeciesTranslationsTableData copyWith({
    int? id,
    int? speciesId,
    String? languageCode,
    String? commonName,
    Value<String?> description = const Value.absent(),
  }) => SpeciesTranslationsTableData(
    id: id ?? this.id,
    speciesId: speciesId ?? this.speciesId,
    languageCode: languageCode ?? this.languageCode,
    commonName: commonName ?? this.commonName,
    description: description.present ? description.value : this.description,
  );
  SpeciesTranslationsTableData copyWithCompanion(
    SpeciesTranslationsTableCompanion data,
  ) {
    return SpeciesTranslationsTableData(
      id: data.id.present ? data.id.value : this.id,
      speciesId: data.speciesId.present ? data.speciesId.value : this.speciesId,
      languageCode: data.languageCode.present
          ? data.languageCode.value
          : this.languageCode,
      commonName: data.commonName.present
          ? data.commonName.value
          : this.commonName,
      description: data.description.present
          ? data.description.value
          : this.description,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SpeciesTranslationsTableData(')
          ..write('id: $id, ')
          ..write('speciesId: $speciesId, ')
          ..write('languageCode: $languageCode, ')
          ..write('commonName: $commonName, ')
          ..write('description: $description')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, speciesId, languageCode, commonName, description);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SpeciesTranslationsTableData &&
          other.id == this.id &&
          other.speciesId == this.speciesId &&
          other.languageCode == this.languageCode &&
          other.commonName == this.commonName &&
          other.description == this.description);
}

class SpeciesTranslationsTableCompanion
    extends UpdateCompanion<SpeciesTranslationsTableData> {
  final Value<int> id;
  final Value<int> speciesId;
  final Value<String> languageCode;
  final Value<String> commonName;
  final Value<String?> description;
  const SpeciesTranslationsTableCompanion({
    this.id = const Value.absent(),
    this.speciesId = const Value.absent(),
    this.languageCode = const Value.absent(),
    this.commonName = const Value.absent(),
    this.description = const Value.absent(),
  });
  SpeciesTranslationsTableCompanion.insert({
    this.id = const Value.absent(),
    required int speciesId,
    required String languageCode,
    required String commonName,
    this.description = const Value.absent(),
  }) : speciesId = Value(speciesId),
       languageCode = Value(languageCode),
       commonName = Value(commonName);
  static Insertable<SpeciesTranslationsTableData> custom({
    Expression<int>? id,
    Expression<int>? speciesId,
    Expression<String>? languageCode,
    Expression<String>? commonName,
    Expression<String>? description,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (speciesId != null) 'species_id': speciesId,
      if (languageCode != null) 'language_code': languageCode,
      if (commonName != null) 'common_name': commonName,
      if (description != null) 'description': description,
    });
  }

  SpeciesTranslationsTableCompanion copyWith({
    Value<int>? id,
    Value<int>? speciesId,
    Value<String>? languageCode,
    Value<String>? commonName,
    Value<String?>? description,
  }) {
    return SpeciesTranslationsTableCompanion(
      id: id ?? this.id,
      speciesId: speciesId ?? this.speciesId,
      languageCode: languageCode ?? this.languageCode,
      commonName: commonName ?? this.commonName,
      description: description ?? this.description,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (speciesId.present) {
      map['species_id'] = Variable<int>(speciesId.value);
    }
    if (languageCode.present) {
      map['language_code'] = Variable<String>(languageCode.value);
    }
    if (commonName.present) {
      map['common_name'] = Variable<String>(commonName.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SpeciesTranslationsTableCompanion(')
          ..write('id: $id, ')
          ..write('speciesId: $speciesId, ')
          ..write('languageCode: $languageCode, ')
          ..write('commonName: $commonName, ')
          ..write('description: $description')
          ..write(')'))
        .toString();
  }
}

class $VarietiesTableTable extends VarietiesTable
    with TableInfo<$VarietiesTableTable, VarietiesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VarietiesTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _speciesIdMeta = const VerificationMeta(
    'speciesId',
  );
  @override
  late final GeneratedColumn<int> speciesId = GeneratedColumn<int>(
    'species_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES species (id)',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 150),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _breederOriginMeta = const VerificationMeta(
    'breederOrigin',
  );
  @override
  late final GeneratedColumn<String> breederOrigin = GeneratedColumn<String>(
    'breeder_origin',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _brixMinMeta = const VerificationMeta(
    'brixMin',
  );
  @override
  late final GeneratedColumn<double> brixMin = GeneratedColumn<double>(
    'brix_min',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _brixMaxMeta = const VerificationMeta(
    'brixMax',
  );
  @override
  late final GeneratedColumn<double> brixMax = GeneratedColumn<double>(
    'brix_max',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _acidityLevelMeta = const VerificationMeta(
    'acidityLevel',
  );
  @override
  late final GeneratedColumn<double> acidityLevel = GeneratedColumn<double>(
    'acidity_level',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _caliberStandardMeta = const VerificationMeta(
    'caliberStandard',
  );
  @override
  late final GeneratedColumn<String> caliberStandard = GeneratedColumn<String>(
    'caliber_standard',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _hexColorSampleMeta = const VerificationMeta(
    'hexColorSample',
  );
  @override
  late final GeneratedColumn<String> hexColorSample = GeneratedColumn<String>(
    'hex_color_sample',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _imageUrlMeta = const VerificationMeta(
    'imageUrl',
  );
  @override
  late final GeneratedColumn<String> imageUrl = GeneratedColumn<String>(
    'image_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    speciesId,
    name,
    breederOrigin,
    brixMin,
    brixMax,
    acidityLevel,
    caliberStandard,
    hexColorSample,
    imageUrl,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'varieties';
  @override
  VerificationContext validateIntegrity(
    Insertable<VarietiesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('species_id')) {
      context.handle(
        _speciesIdMeta,
        speciesId.isAcceptableOrUnknown(data['species_id']!, _speciesIdMeta),
      );
    } else if (isInserting) {
      context.missing(_speciesIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('breeder_origin')) {
      context.handle(
        _breederOriginMeta,
        breederOrigin.isAcceptableOrUnknown(
          data['breeder_origin']!,
          _breederOriginMeta,
        ),
      );
    }
    if (data.containsKey('brix_min')) {
      context.handle(
        _brixMinMeta,
        brixMin.isAcceptableOrUnknown(data['brix_min']!, _brixMinMeta),
      );
    }
    if (data.containsKey('brix_max')) {
      context.handle(
        _brixMaxMeta,
        brixMax.isAcceptableOrUnknown(data['brix_max']!, _brixMaxMeta),
      );
    }
    if (data.containsKey('acidity_level')) {
      context.handle(
        _acidityLevelMeta,
        acidityLevel.isAcceptableOrUnknown(
          data['acidity_level']!,
          _acidityLevelMeta,
        ),
      );
    }
    if (data.containsKey('caliber_standard')) {
      context.handle(
        _caliberStandardMeta,
        caliberStandard.isAcceptableOrUnknown(
          data['caliber_standard']!,
          _caliberStandardMeta,
        ),
      );
    }
    if (data.containsKey('hex_color_sample')) {
      context.handle(
        _hexColorSampleMeta,
        hexColorSample.isAcceptableOrUnknown(
          data['hex_color_sample']!,
          _hexColorSampleMeta,
        ),
      );
    }
    if (data.containsKey('image_url')) {
      context.handle(
        _imageUrlMeta,
        imageUrl.isAcceptableOrUnknown(data['image_url']!, _imageUrlMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VarietiesTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VarietiesTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      speciesId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}species_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      breederOrigin: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}breeder_origin'],
      ),
      brixMin: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}brix_min'],
      ),
      brixMax: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}brix_max'],
      ),
      acidityLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}acidity_level'],
      ),
      caliberStandard: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}caliber_standard'],
      ),
      hexColorSample: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hex_color_sample'],
      ),
      imageUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_url'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $VarietiesTableTable createAlias(String alias) {
    return $VarietiesTableTable(attachedDatabase, alias);
  }
}

class VarietiesTableData extends DataClass
    implements Insertable<VarietiesTableData> {
  final int id;
  final int speciesId;
  final String name;
  final String? breederOrigin;
  final double? brixMin;
  final double? brixMax;
  final double? acidityLevel;
  final String? caliberStandard;
  final String? hexColorSample;
  final String? imageUrl;
  final DateTime createdAt;
  final DateTime updatedAt;
  const VarietiesTableData({
    required this.id,
    required this.speciesId,
    required this.name,
    this.breederOrigin,
    this.brixMin,
    this.brixMax,
    this.acidityLevel,
    this.caliberStandard,
    this.hexColorSample,
    this.imageUrl,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['species_id'] = Variable<int>(speciesId);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || breederOrigin != null) {
      map['breeder_origin'] = Variable<String>(breederOrigin);
    }
    if (!nullToAbsent || brixMin != null) {
      map['brix_min'] = Variable<double>(brixMin);
    }
    if (!nullToAbsent || brixMax != null) {
      map['brix_max'] = Variable<double>(brixMax);
    }
    if (!nullToAbsent || acidityLevel != null) {
      map['acidity_level'] = Variable<double>(acidityLevel);
    }
    if (!nullToAbsent || caliberStandard != null) {
      map['caliber_standard'] = Variable<String>(caliberStandard);
    }
    if (!nullToAbsent || hexColorSample != null) {
      map['hex_color_sample'] = Variable<String>(hexColorSample);
    }
    if (!nullToAbsent || imageUrl != null) {
      map['image_url'] = Variable<String>(imageUrl);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  VarietiesTableCompanion toCompanion(bool nullToAbsent) {
    return VarietiesTableCompanion(
      id: Value(id),
      speciesId: Value(speciesId),
      name: Value(name),
      breederOrigin: breederOrigin == null && nullToAbsent
          ? const Value.absent()
          : Value(breederOrigin),
      brixMin: brixMin == null && nullToAbsent
          ? const Value.absent()
          : Value(brixMin),
      brixMax: brixMax == null && nullToAbsent
          ? const Value.absent()
          : Value(brixMax),
      acidityLevel: acidityLevel == null && nullToAbsent
          ? const Value.absent()
          : Value(acidityLevel),
      caliberStandard: caliberStandard == null && nullToAbsent
          ? const Value.absent()
          : Value(caliberStandard),
      hexColorSample: hexColorSample == null && nullToAbsent
          ? const Value.absent()
          : Value(hexColorSample),
      imageUrl: imageUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(imageUrl),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory VarietiesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VarietiesTableData(
      id: serializer.fromJson<int>(json['id']),
      speciesId: serializer.fromJson<int>(json['speciesId']),
      name: serializer.fromJson<String>(json['name']),
      breederOrigin: serializer.fromJson<String?>(json['breederOrigin']),
      brixMin: serializer.fromJson<double?>(json['brixMin']),
      brixMax: serializer.fromJson<double?>(json['brixMax']),
      acidityLevel: serializer.fromJson<double?>(json['acidityLevel']),
      caliberStandard: serializer.fromJson<String?>(json['caliberStandard']),
      hexColorSample: serializer.fromJson<String?>(json['hexColorSample']),
      imageUrl: serializer.fromJson<String?>(json['imageUrl']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'speciesId': serializer.toJson<int>(speciesId),
      'name': serializer.toJson<String>(name),
      'breederOrigin': serializer.toJson<String?>(breederOrigin),
      'brixMin': serializer.toJson<double?>(brixMin),
      'brixMax': serializer.toJson<double?>(brixMax),
      'acidityLevel': serializer.toJson<double?>(acidityLevel),
      'caliberStandard': serializer.toJson<String?>(caliberStandard),
      'hexColorSample': serializer.toJson<String?>(hexColorSample),
      'imageUrl': serializer.toJson<String?>(imageUrl),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  VarietiesTableData copyWith({
    int? id,
    int? speciesId,
    String? name,
    Value<String?> breederOrigin = const Value.absent(),
    Value<double?> brixMin = const Value.absent(),
    Value<double?> brixMax = const Value.absent(),
    Value<double?> acidityLevel = const Value.absent(),
    Value<String?> caliberStandard = const Value.absent(),
    Value<String?> hexColorSample = const Value.absent(),
    Value<String?> imageUrl = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => VarietiesTableData(
    id: id ?? this.id,
    speciesId: speciesId ?? this.speciesId,
    name: name ?? this.name,
    breederOrigin: breederOrigin.present
        ? breederOrigin.value
        : this.breederOrigin,
    brixMin: brixMin.present ? brixMin.value : this.brixMin,
    brixMax: brixMax.present ? brixMax.value : this.brixMax,
    acidityLevel: acidityLevel.present ? acidityLevel.value : this.acidityLevel,
    caliberStandard: caliberStandard.present
        ? caliberStandard.value
        : this.caliberStandard,
    hexColorSample: hexColorSample.present
        ? hexColorSample.value
        : this.hexColorSample,
    imageUrl: imageUrl.present ? imageUrl.value : this.imageUrl,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  VarietiesTableData copyWithCompanion(VarietiesTableCompanion data) {
    return VarietiesTableData(
      id: data.id.present ? data.id.value : this.id,
      speciesId: data.speciesId.present ? data.speciesId.value : this.speciesId,
      name: data.name.present ? data.name.value : this.name,
      breederOrigin: data.breederOrigin.present
          ? data.breederOrigin.value
          : this.breederOrigin,
      brixMin: data.brixMin.present ? data.brixMin.value : this.brixMin,
      brixMax: data.brixMax.present ? data.brixMax.value : this.brixMax,
      acidityLevel: data.acidityLevel.present
          ? data.acidityLevel.value
          : this.acidityLevel,
      caliberStandard: data.caliberStandard.present
          ? data.caliberStandard.value
          : this.caliberStandard,
      hexColorSample: data.hexColorSample.present
          ? data.hexColorSample.value
          : this.hexColorSample,
      imageUrl: data.imageUrl.present ? data.imageUrl.value : this.imageUrl,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VarietiesTableData(')
          ..write('id: $id, ')
          ..write('speciesId: $speciesId, ')
          ..write('name: $name, ')
          ..write('breederOrigin: $breederOrigin, ')
          ..write('brixMin: $brixMin, ')
          ..write('brixMax: $brixMax, ')
          ..write('acidityLevel: $acidityLevel, ')
          ..write('caliberStandard: $caliberStandard, ')
          ..write('hexColorSample: $hexColorSample, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    speciesId,
    name,
    breederOrigin,
    brixMin,
    brixMax,
    acidityLevel,
    caliberStandard,
    hexColorSample,
    imageUrl,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VarietiesTableData &&
          other.id == this.id &&
          other.speciesId == this.speciesId &&
          other.name == this.name &&
          other.breederOrigin == this.breederOrigin &&
          other.brixMin == this.brixMin &&
          other.brixMax == this.brixMax &&
          other.acidityLevel == this.acidityLevel &&
          other.caliberStandard == this.caliberStandard &&
          other.hexColorSample == this.hexColorSample &&
          other.imageUrl == this.imageUrl &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class VarietiesTableCompanion extends UpdateCompanion<VarietiesTableData> {
  final Value<int> id;
  final Value<int> speciesId;
  final Value<String> name;
  final Value<String?> breederOrigin;
  final Value<double?> brixMin;
  final Value<double?> brixMax;
  final Value<double?> acidityLevel;
  final Value<String?> caliberStandard;
  final Value<String?> hexColorSample;
  final Value<String?> imageUrl;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const VarietiesTableCompanion({
    this.id = const Value.absent(),
    this.speciesId = const Value.absent(),
    this.name = const Value.absent(),
    this.breederOrigin = const Value.absent(),
    this.brixMin = const Value.absent(),
    this.brixMax = const Value.absent(),
    this.acidityLevel = const Value.absent(),
    this.caliberStandard = const Value.absent(),
    this.hexColorSample = const Value.absent(),
    this.imageUrl = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  VarietiesTableCompanion.insert({
    this.id = const Value.absent(),
    required int speciesId,
    required String name,
    this.breederOrigin = const Value.absent(),
    this.brixMin = const Value.absent(),
    this.brixMax = const Value.absent(),
    this.acidityLevel = const Value.absent(),
    this.caliberStandard = const Value.absent(),
    this.hexColorSample = const Value.absent(),
    this.imageUrl = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : speciesId = Value(speciesId),
       name = Value(name),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<VarietiesTableData> custom({
    Expression<int>? id,
    Expression<int>? speciesId,
    Expression<String>? name,
    Expression<String>? breederOrigin,
    Expression<double>? brixMin,
    Expression<double>? brixMax,
    Expression<double>? acidityLevel,
    Expression<String>? caliberStandard,
    Expression<String>? hexColorSample,
    Expression<String>? imageUrl,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (speciesId != null) 'species_id': speciesId,
      if (name != null) 'name': name,
      if (breederOrigin != null) 'breeder_origin': breederOrigin,
      if (brixMin != null) 'brix_min': brixMin,
      if (brixMax != null) 'brix_max': brixMax,
      if (acidityLevel != null) 'acidity_level': acidityLevel,
      if (caliberStandard != null) 'caliber_standard': caliberStandard,
      if (hexColorSample != null) 'hex_color_sample': hexColorSample,
      if (imageUrl != null) 'image_url': imageUrl,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  VarietiesTableCompanion copyWith({
    Value<int>? id,
    Value<int>? speciesId,
    Value<String>? name,
    Value<String?>? breederOrigin,
    Value<double?>? brixMin,
    Value<double?>? brixMax,
    Value<double?>? acidityLevel,
    Value<String?>? caliberStandard,
    Value<String?>? hexColorSample,
    Value<String?>? imageUrl,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return VarietiesTableCompanion(
      id: id ?? this.id,
      speciesId: speciesId ?? this.speciesId,
      name: name ?? this.name,
      breederOrigin: breederOrigin ?? this.breederOrigin,
      brixMin: brixMin ?? this.brixMin,
      brixMax: brixMax ?? this.brixMax,
      acidityLevel: acidityLevel ?? this.acidityLevel,
      caliberStandard: caliberStandard ?? this.caliberStandard,
      hexColorSample: hexColorSample ?? this.hexColorSample,
      imageUrl: imageUrl ?? this.imageUrl,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (speciesId.present) {
      map['species_id'] = Variable<int>(speciesId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (breederOrigin.present) {
      map['breeder_origin'] = Variable<String>(breederOrigin.value);
    }
    if (brixMin.present) {
      map['brix_min'] = Variable<double>(brixMin.value);
    }
    if (brixMax.present) {
      map['brix_max'] = Variable<double>(brixMax.value);
    }
    if (acidityLevel.present) {
      map['acidity_level'] = Variable<double>(acidityLevel.value);
    }
    if (caliberStandard.present) {
      map['caliber_standard'] = Variable<String>(caliberStandard.value);
    }
    if (hexColorSample.present) {
      map['hex_color_sample'] = Variable<String>(hexColorSample.value);
    }
    if (imageUrl.present) {
      map['image_url'] = Variable<String>(imageUrl.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VarietiesTableCompanion(')
          ..write('id: $id, ')
          ..write('speciesId: $speciesId, ')
          ..write('name: $name, ')
          ..write('breederOrigin: $breederOrigin, ')
          ..write('brixMin: $brixMin, ')
          ..write('brixMax: $brixMax, ')
          ..write('acidityLevel: $acidityLevel, ')
          ..write('caliberStandard: $caliberStandard, ')
          ..write('hexColorSample: $hexColorSample, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $VarietyTranslationsTableTable extends VarietyTranslationsTable
    with
        TableInfo<
          $VarietyTranslationsTableTable,
          VarietyTranslationsTableData
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VarietyTranslationsTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _varietyIdMeta = const VerificationMeta(
    'varietyId',
  );
  @override
  late final GeneratedColumn<int> varietyId = GeneratedColumn<int>(
    'variety_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES varieties (id)',
    ),
  );
  static const VerificationMeta _languageCodeMeta = const VerificationMeta(
    'languageCode',
  );
  @override
  late final GeneratedColumn<String> languageCode = GeneratedColumn<String>(
    'language_code',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 2,
      maxTextLength: 10,
    ),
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
  static const VerificationMeta _skinColorDescriptionMeta =
      const VerificationMeta('skinColorDescription');
  @override
  late final GeneratedColumn<String> skinColorDescription =
      GeneratedColumn<String>(
        'skin_color_description',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    varietyId,
    languageCode,
    description,
    skinColorDescription,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'variety_translations';
  @override
  VerificationContext validateIntegrity(
    Insertable<VarietyTranslationsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('variety_id')) {
      context.handle(
        _varietyIdMeta,
        varietyId.isAcceptableOrUnknown(data['variety_id']!, _varietyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_varietyIdMeta);
    }
    if (data.containsKey('language_code')) {
      context.handle(
        _languageCodeMeta,
        languageCode.isAcceptableOrUnknown(
          data['language_code']!,
          _languageCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_languageCodeMeta);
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
    if (data.containsKey('skin_color_description')) {
      context.handle(
        _skinColorDescriptionMeta,
        skinColorDescription.isAcceptableOrUnknown(
          data['skin_color_description']!,
          _skinColorDescriptionMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {varietyId, languageCode},
  ];
  @override
  VarietyTranslationsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VarietyTranslationsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      varietyId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}variety_id'],
      )!,
      languageCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}language_code'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      skinColorDescription: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}skin_color_description'],
      ),
    );
  }

  @override
  $VarietyTranslationsTableTable createAlias(String alias) {
    return $VarietyTranslationsTableTable(attachedDatabase, alias);
  }
}

class VarietyTranslationsTableData extends DataClass
    implements Insertable<VarietyTranslationsTableData> {
  final int id;
  final int varietyId;
  final String languageCode;
  final String? description;
  final String? skinColorDescription;
  const VarietyTranslationsTableData({
    required this.id,
    required this.varietyId,
    required this.languageCode,
    this.description,
    this.skinColorDescription,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['variety_id'] = Variable<int>(varietyId);
    map['language_code'] = Variable<String>(languageCode);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || skinColorDescription != null) {
      map['skin_color_description'] = Variable<String>(skinColorDescription);
    }
    return map;
  }

  VarietyTranslationsTableCompanion toCompanion(bool nullToAbsent) {
    return VarietyTranslationsTableCompanion(
      id: Value(id),
      varietyId: Value(varietyId),
      languageCode: Value(languageCode),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      skinColorDescription: skinColorDescription == null && nullToAbsent
          ? const Value.absent()
          : Value(skinColorDescription),
    );
  }

  factory VarietyTranslationsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VarietyTranslationsTableData(
      id: serializer.fromJson<int>(json['id']),
      varietyId: serializer.fromJson<int>(json['varietyId']),
      languageCode: serializer.fromJson<String>(json['languageCode']),
      description: serializer.fromJson<String?>(json['description']),
      skinColorDescription: serializer.fromJson<String?>(
        json['skinColorDescription'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'varietyId': serializer.toJson<int>(varietyId),
      'languageCode': serializer.toJson<String>(languageCode),
      'description': serializer.toJson<String?>(description),
      'skinColorDescription': serializer.toJson<String?>(skinColorDescription),
    };
  }

  VarietyTranslationsTableData copyWith({
    int? id,
    int? varietyId,
    String? languageCode,
    Value<String?> description = const Value.absent(),
    Value<String?> skinColorDescription = const Value.absent(),
  }) => VarietyTranslationsTableData(
    id: id ?? this.id,
    varietyId: varietyId ?? this.varietyId,
    languageCode: languageCode ?? this.languageCode,
    description: description.present ? description.value : this.description,
    skinColorDescription: skinColorDescription.present
        ? skinColorDescription.value
        : this.skinColorDescription,
  );
  VarietyTranslationsTableData copyWithCompanion(
    VarietyTranslationsTableCompanion data,
  ) {
    return VarietyTranslationsTableData(
      id: data.id.present ? data.id.value : this.id,
      varietyId: data.varietyId.present ? data.varietyId.value : this.varietyId,
      languageCode: data.languageCode.present
          ? data.languageCode.value
          : this.languageCode,
      description: data.description.present
          ? data.description.value
          : this.description,
      skinColorDescription: data.skinColorDescription.present
          ? data.skinColorDescription.value
          : this.skinColorDescription,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VarietyTranslationsTableData(')
          ..write('id: $id, ')
          ..write('varietyId: $varietyId, ')
          ..write('languageCode: $languageCode, ')
          ..write('description: $description, ')
          ..write('skinColorDescription: $skinColorDescription')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    varietyId,
    languageCode,
    description,
    skinColorDescription,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VarietyTranslationsTableData &&
          other.id == this.id &&
          other.varietyId == this.varietyId &&
          other.languageCode == this.languageCode &&
          other.description == this.description &&
          other.skinColorDescription == this.skinColorDescription);
}

class VarietyTranslationsTableCompanion
    extends UpdateCompanion<VarietyTranslationsTableData> {
  final Value<int> id;
  final Value<int> varietyId;
  final Value<String> languageCode;
  final Value<String?> description;
  final Value<String?> skinColorDescription;
  const VarietyTranslationsTableCompanion({
    this.id = const Value.absent(),
    this.varietyId = const Value.absent(),
    this.languageCode = const Value.absent(),
    this.description = const Value.absent(),
    this.skinColorDescription = const Value.absent(),
  });
  VarietyTranslationsTableCompanion.insert({
    this.id = const Value.absent(),
    required int varietyId,
    required String languageCode,
    this.description = const Value.absent(),
    this.skinColorDescription = const Value.absent(),
  }) : varietyId = Value(varietyId),
       languageCode = Value(languageCode);
  static Insertable<VarietyTranslationsTableData> custom({
    Expression<int>? id,
    Expression<int>? varietyId,
    Expression<String>? languageCode,
    Expression<String>? description,
    Expression<String>? skinColorDescription,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (varietyId != null) 'variety_id': varietyId,
      if (languageCode != null) 'language_code': languageCode,
      if (description != null) 'description': description,
      if (skinColorDescription != null)
        'skin_color_description': skinColorDescription,
    });
  }

  VarietyTranslationsTableCompanion copyWith({
    Value<int>? id,
    Value<int>? varietyId,
    Value<String>? languageCode,
    Value<String?>? description,
    Value<String?>? skinColorDescription,
  }) {
    return VarietyTranslationsTableCompanion(
      id: id ?? this.id,
      varietyId: varietyId ?? this.varietyId,
      languageCode: languageCode ?? this.languageCode,
      description: description ?? this.description,
      skinColorDescription: skinColorDescription ?? this.skinColorDescription,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (varietyId.present) {
      map['variety_id'] = Variable<int>(varietyId.value);
    }
    if (languageCode.present) {
      map['language_code'] = Variable<String>(languageCode.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (skinColorDescription.present) {
      map['skin_color_description'] = Variable<String>(
        skinColorDescription.value,
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VarietyTranslationsTableCompanion(')
          ..write('id: $id, ')
          ..write('varietyId: $varietyId, ')
          ..write('languageCode: $languageCode, ')
          ..write('description: $description, ')
          ..write('skinColorDescription: $skinColorDescription')
          ..write(')'))
        .toString();
  }
}

class $HarvestWindowsTableTable extends HarvestWindowsTable
    with TableInfo<$HarvestWindowsTableTable, HarvestWindowsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HarvestWindowsTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _varietyIdMeta = const VerificationMeta(
    'varietyId',
  );
  @override
  late final GeneratedColumn<int> varietyId = GeneratedColumn<int>(
    'variety_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES varieties (id)',
    ),
  );
  static const VerificationMeta _startWeekMeta = const VerificationMeta(
    'startWeek',
  );
  @override
  late final GeneratedColumn<int> startWeek = GeneratedColumn<int>(
    'start_week',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endWeekMeta = const VerificationMeta(
    'endWeek',
  );
  @override
  late final GeneratedColumn<int> endWeek = GeneratedColumn<int>(
    'end_week',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hemisphereMeta = const VerificationMeta(
    'hemisphere',
  );
  @override
  late final GeneratedColumn<int> hemisphere = GeneratedColumn<int>(
    'hemisphere',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _countryMeta = const VerificationMeta(
    'country',
  );
  @override
  late final GeneratedColumn<String> country = GeneratedColumn<String>(
    'country',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Chile'),
  );
  static const VerificationMeta _regionNameMeta = const VerificationMeta(
    'regionName',
  );
  @override
  late final GeneratedColumn<String> regionName = GeneratedColumn<String>(
    'region_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    varietyId,
    startWeek,
    endWeek,
    hemisphere,
    country,
    regionName,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'harvest_windows';
  @override
  VerificationContext validateIntegrity(
    Insertable<HarvestWindowsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('variety_id')) {
      context.handle(
        _varietyIdMeta,
        varietyId.isAcceptableOrUnknown(data['variety_id']!, _varietyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_varietyIdMeta);
    }
    if (data.containsKey('start_week')) {
      context.handle(
        _startWeekMeta,
        startWeek.isAcceptableOrUnknown(data['start_week']!, _startWeekMeta),
      );
    } else if (isInserting) {
      context.missing(_startWeekMeta);
    }
    if (data.containsKey('end_week')) {
      context.handle(
        _endWeekMeta,
        endWeek.isAcceptableOrUnknown(data['end_week']!, _endWeekMeta),
      );
    } else if (isInserting) {
      context.missing(_endWeekMeta);
    }
    if (data.containsKey('hemisphere')) {
      context.handle(
        _hemisphereMeta,
        hemisphere.isAcceptableOrUnknown(data['hemisphere']!, _hemisphereMeta),
      );
    } else if (isInserting) {
      context.missing(_hemisphereMeta);
    }
    if (data.containsKey('country')) {
      context.handle(
        _countryMeta,
        country.isAcceptableOrUnknown(data['country']!, _countryMeta),
      );
    }
    if (data.containsKey('region_name')) {
      context.handle(
        _regionNameMeta,
        regionName.isAcceptableOrUnknown(data['region_name']!, _regionNameMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HarvestWindowsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HarvestWindowsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      varietyId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}variety_id'],
      )!,
      startWeek: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_week'],
      )!,
      endWeek: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}end_week'],
      )!,
      hemisphere: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hemisphere'],
      )!,
      country: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}country'],
      )!,
      regionName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}region_name'],
      ),
    );
  }

  @override
  $HarvestWindowsTableTable createAlias(String alias) {
    return $HarvestWindowsTableTable(attachedDatabase, alias);
  }
}

class HarvestWindowsTableData extends DataClass
    implements Insertable<HarvestWindowsTableData> {
  final int id;
  final int varietyId;
  final int startWeek;
  final int endWeek;
  final int hemisphere;
  final String country;
  final String? regionName;
  const HarvestWindowsTableData({
    required this.id,
    required this.varietyId,
    required this.startWeek,
    required this.endWeek,
    required this.hemisphere,
    required this.country,
    this.regionName,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['variety_id'] = Variable<int>(varietyId);
    map['start_week'] = Variable<int>(startWeek);
    map['end_week'] = Variable<int>(endWeek);
    map['hemisphere'] = Variable<int>(hemisphere);
    map['country'] = Variable<String>(country);
    if (!nullToAbsent || regionName != null) {
      map['region_name'] = Variable<String>(regionName);
    }
    return map;
  }

  HarvestWindowsTableCompanion toCompanion(bool nullToAbsent) {
    return HarvestWindowsTableCompanion(
      id: Value(id),
      varietyId: Value(varietyId),
      startWeek: Value(startWeek),
      endWeek: Value(endWeek),
      hemisphere: Value(hemisphere),
      country: Value(country),
      regionName: regionName == null && nullToAbsent
          ? const Value.absent()
          : Value(regionName),
    );
  }

  factory HarvestWindowsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HarvestWindowsTableData(
      id: serializer.fromJson<int>(json['id']),
      varietyId: serializer.fromJson<int>(json['varietyId']),
      startWeek: serializer.fromJson<int>(json['startWeek']),
      endWeek: serializer.fromJson<int>(json['endWeek']),
      hemisphere: serializer.fromJson<int>(json['hemisphere']),
      country: serializer.fromJson<String>(json['country']),
      regionName: serializer.fromJson<String?>(json['regionName']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'varietyId': serializer.toJson<int>(varietyId),
      'startWeek': serializer.toJson<int>(startWeek),
      'endWeek': serializer.toJson<int>(endWeek),
      'hemisphere': serializer.toJson<int>(hemisphere),
      'country': serializer.toJson<String>(country),
      'regionName': serializer.toJson<String?>(regionName),
    };
  }

  HarvestWindowsTableData copyWith({
    int? id,
    int? varietyId,
    int? startWeek,
    int? endWeek,
    int? hemisphere,
    String? country,
    Value<String?> regionName = const Value.absent(),
  }) => HarvestWindowsTableData(
    id: id ?? this.id,
    varietyId: varietyId ?? this.varietyId,
    startWeek: startWeek ?? this.startWeek,
    endWeek: endWeek ?? this.endWeek,
    hemisphere: hemisphere ?? this.hemisphere,
    country: country ?? this.country,
    regionName: regionName.present ? regionName.value : this.regionName,
  );
  HarvestWindowsTableData copyWithCompanion(HarvestWindowsTableCompanion data) {
    return HarvestWindowsTableData(
      id: data.id.present ? data.id.value : this.id,
      varietyId: data.varietyId.present ? data.varietyId.value : this.varietyId,
      startWeek: data.startWeek.present ? data.startWeek.value : this.startWeek,
      endWeek: data.endWeek.present ? data.endWeek.value : this.endWeek,
      hemisphere: data.hemisphere.present
          ? data.hemisphere.value
          : this.hemisphere,
      country: data.country.present ? data.country.value : this.country,
      regionName: data.regionName.present
          ? data.regionName.value
          : this.regionName,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HarvestWindowsTableData(')
          ..write('id: $id, ')
          ..write('varietyId: $varietyId, ')
          ..write('startWeek: $startWeek, ')
          ..write('endWeek: $endWeek, ')
          ..write('hemisphere: $hemisphere, ')
          ..write('country: $country, ')
          ..write('regionName: $regionName')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    varietyId,
    startWeek,
    endWeek,
    hemisphere,
    country,
    regionName,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HarvestWindowsTableData &&
          other.id == this.id &&
          other.varietyId == this.varietyId &&
          other.startWeek == this.startWeek &&
          other.endWeek == this.endWeek &&
          other.hemisphere == this.hemisphere &&
          other.country == this.country &&
          other.regionName == this.regionName);
}

class HarvestWindowsTableCompanion
    extends UpdateCompanion<HarvestWindowsTableData> {
  final Value<int> id;
  final Value<int> varietyId;
  final Value<int> startWeek;
  final Value<int> endWeek;
  final Value<int> hemisphere;
  final Value<String> country;
  final Value<String?> regionName;
  const HarvestWindowsTableCompanion({
    this.id = const Value.absent(),
    this.varietyId = const Value.absent(),
    this.startWeek = const Value.absent(),
    this.endWeek = const Value.absent(),
    this.hemisphere = const Value.absent(),
    this.country = const Value.absent(),
    this.regionName = const Value.absent(),
  });
  HarvestWindowsTableCompanion.insert({
    this.id = const Value.absent(),
    required int varietyId,
    required int startWeek,
    required int endWeek,
    required int hemisphere,
    this.country = const Value.absent(),
    this.regionName = const Value.absent(),
  }) : varietyId = Value(varietyId),
       startWeek = Value(startWeek),
       endWeek = Value(endWeek),
       hemisphere = Value(hemisphere);
  static Insertable<HarvestWindowsTableData> custom({
    Expression<int>? id,
    Expression<int>? varietyId,
    Expression<int>? startWeek,
    Expression<int>? endWeek,
    Expression<int>? hemisphere,
    Expression<String>? country,
    Expression<String>? regionName,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (varietyId != null) 'variety_id': varietyId,
      if (startWeek != null) 'start_week': startWeek,
      if (endWeek != null) 'end_week': endWeek,
      if (hemisphere != null) 'hemisphere': hemisphere,
      if (country != null) 'country': country,
      if (regionName != null) 'region_name': regionName,
    });
  }

  HarvestWindowsTableCompanion copyWith({
    Value<int>? id,
    Value<int>? varietyId,
    Value<int>? startWeek,
    Value<int>? endWeek,
    Value<int>? hemisphere,
    Value<String>? country,
    Value<String?>? regionName,
  }) {
    return HarvestWindowsTableCompanion(
      id: id ?? this.id,
      varietyId: varietyId ?? this.varietyId,
      startWeek: startWeek ?? this.startWeek,
      endWeek: endWeek ?? this.endWeek,
      hemisphere: hemisphere ?? this.hemisphere,
      country: country ?? this.country,
      regionName: regionName ?? this.regionName,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (varietyId.present) {
      map['variety_id'] = Variable<int>(varietyId.value);
    }
    if (startWeek.present) {
      map['start_week'] = Variable<int>(startWeek.value);
    }
    if (endWeek.present) {
      map['end_week'] = Variable<int>(endWeek.value);
    }
    if (hemisphere.present) {
      map['hemisphere'] = Variable<int>(hemisphere.value);
    }
    if (country.present) {
      map['country'] = Variable<String>(country.value);
    }
    if (regionName.present) {
      map['region_name'] = Variable<String>(regionName.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HarvestWindowsTableCompanion(')
          ..write('id: $id, ')
          ..write('varietyId: $varietyId, ')
          ..write('startWeek: $startWeek, ')
          ..write('endWeek: $endWeek, ')
          ..write('hemisphere: $hemisphere, ')
          ..write('country: $country, ')
          ..write('regionName: $regionName')
          ..write(')'))
        .toString();
  }
}

class $LocalFavoritesTableTable extends LocalFavoritesTable
    with TableInfo<$LocalFavoritesTableTable, LocalFavoritesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalFavoritesTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _varietyIdMeta = const VerificationMeta(
    'varietyId',
  );
  @override
  late final GeneratedColumn<int> varietyId = GeneratedColumn<int>(
    'variety_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES varieties (id)',
    ),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, varietyId, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_favorites';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalFavoritesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('variety_id')) {
      context.handle(
        _varietyIdMeta,
        varietyId.isAcceptableOrUnknown(data['variety_id']!, _varietyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_varietyIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {varietyId},
  ];
  @override
  LocalFavoritesTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalFavoritesTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      varietyId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}variety_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $LocalFavoritesTableTable createAlias(String alias) {
    return $LocalFavoritesTableTable(attachedDatabase, alias);
  }
}

class LocalFavoritesTableData extends DataClass
    implements Insertable<LocalFavoritesTableData> {
  final int id;
  final int varietyId;
  final DateTime createdAt;
  const LocalFavoritesTableData({
    required this.id,
    required this.varietyId,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['variety_id'] = Variable<int>(varietyId);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  LocalFavoritesTableCompanion toCompanion(bool nullToAbsent) {
    return LocalFavoritesTableCompanion(
      id: Value(id),
      varietyId: Value(varietyId),
      createdAt: Value(createdAt),
    );
  }

  factory LocalFavoritesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalFavoritesTableData(
      id: serializer.fromJson<int>(json['id']),
      varietyId: serializer.fromJson<int>(json['varietyId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'varietyId': serializer.toJson<int>(varietyId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  LocalFavoritesTableData copyWith({
    int? id,
    int? varietyId,
    DateTime? createdAt,
  }) => LocalFavoritesTableData(
    id: id ?? this.id,
    varietyId: varietyId ?? this.varietyId,
    createdAt: createdAt ?? this.createdAt,
  );
  LocalFavoritesTableData copyWithCompanion(LocalFavoritesTableCompanion data) {
    return LocalFavoritesTableData(
      id: data.id.present ? data.id.value : this.id,
      varietyId: data.varietyId.present ? data.varietyId.value : this.varietyId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalFavoritesTableData(')
          ..write('id: $id, ')
          ..write('varietyId: $varietyId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, varietyId, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalFavoritesTableData &&
          other.id == this.id &&
          other.varietyId == this.varietyId &&
          other.createdAt == this.createdAt);
}

class LocalFavoritesTableCompanion
    extends UpdateCompanion<LocalFavoritesTableData> {
  final Value<int> id;
  final Value<int> varietyId;
  final Value<DateTime> createdAt;
  const LocalFavoritesTableCompanion({
    this.id = const Value.absent(),
    this.varietyId = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  LocalFavoritesTableCompanion.insert({
    this.id = const Value.absent(),
    required int varietyId,
    required DateTime createdAt,
  }) : varietyId = Value(varietyId),
       createdAt = Value(createdAt);
  static Insertable<LocalFavoritesTableData> custom({
    Expression<int>? id,
    Expression<int>? varietyId,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (varietyId != null) 'variety_id': varietyId,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  LocalFavoritesTableCompanion copyWith({
    Value<int>? id,
    Value<int>? varietyId,
    Value<DateTime>? createdAt,
  }) {
    return LocalFavoritesTableCompanion(
      id: id ?? this.id,
      varietyId: varietyId ?? this.varietyId,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (varietyId.present) {
      map['variety_id'] = Variable<int>(varietyId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalFavoritesTableCompanion(')
          ..write('id: $id, ')
          ..write('varietyId: $varietyId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $SpeciesTableTable speciesTable = $SpeciesTableTable(this);
  late final $SpeciesTranslationsTableTable speciesTranslationsTable =
      $SpeciesTranslationsTableTable(this);
  late final $VarietiesTableTable varietiesTable = $VarietiesTableTable(this);
  late final $VarietyTranslationsTableTable varietyTranslationsTable =
      $VarietyTranslationsTableTable(this);
  late final $HarvestWindowsTableTable harvestWindowsTable =
      $HarvestWindowsTableTable(this);
  late final $LocalFavoritesTableTable localFavoritesTable =
      $LocalFavoritesTableTable(this);
  late final SpeciesDao speciesDao = SpeciesDao(this as AppDatabase);
  late final VarietyDao varietyDao = VarietyDao(this as AppDatabase);
  late final FavoriteDao favoriteDao = FavoriteDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    speciesTable,
    speciesTranslationsTable,
    varietiesTable,
    varietyTranslationsTable,
    harvestWindowsTable,
    localFavoritesTable,
  ];
}

typedef $$SpeciesTableTableCreateCompanionBuilder =
    SpeciesTableCompanion Function({
      Value<int> id,
      Value<String?> scientificName,
      Value<String?> iconName,
      Value<String?> imageUrl,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$SpeciesTableTableUpdateCompanionBuilder =
    SpeciesTableCompanion Function({
      Value<int> id,
      Value<String?> scientificName,
      Value<String?> iconName,
      Value<String?> imageUrl,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$SpeciesTableTableReferences
    extends
        BaseReferences<_$AppDatabase, $SpeciesTableTable, SpeciesTableData> {
  $$SpeciesTableTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<
    $SpeciesTranslationsTableTable,
    List<SpeciesTranslationsTableData>
  >
  _speciesTranslationsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.speciesTranslationsTable,
        aliasName: $_aliasNameGenerator(
          db.speciesTable.id,
          db.speciesTranslationsTable.speciesId,
        ),
      );

  $$SpeciesTranslationsTableTableProcessedTableManager
  get speciesTranslationsTableRefs {
    final manager = $$SpeciesTranslationsTableTableTableManager(
      $_db,
      $_db.speciesTranslationsTable,
    ).filter((f) => f.speciesId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _speciesTranslationsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$VarietiesTableTable, List<VarietiesTableData>>
  _varietiesTableRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.varietiesTable,
    aliasName: $_aliasNameGenerator(
      db.speciesTable.id,
      db.varietiesTable.speciesId,
    ),
  );

  $$VarietiesTableTableProcessedTableManager get varietiesTableRefs {
    final manager = $$VarietiesTableTableTableManager(
      $_db,
      $_db.varietiesTable,
    ).filter((f) => f.speciesId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_varietiesTableRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SpeciesTableTableFilterComposer
    extends Composer<_$AppDatabase, $SpeciesTableTable> {
  $$SpeciesTableTableFilterComposer({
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

  ColumnFilters<String> get scientificName => $composableBuilder(
    column: $table.scientificName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get iconName => $composableBuilder(
    column: $table.iconName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> speciesTranslationsTableRefs(
    Expression<bool> Function($$SpeciesTranslationsTableTableFilterComposer f)
    f,
  ) {
    final $$SpeciesTranslationsTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.speciesTranslationsTable,
          getReferencedColumn: (t) => t.speciesId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$SpeciesTranslationsTableTableFilterComposer(
                $db: $db,
                $table: $db.speciesTranslationsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> varietiesTableRefs(
    Expression<bool> Function($$VarietiesTableTableFilterComposer f) f,
  ) {
    final $$VarietiesTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.varietiesTable,
      getReferencedColumn: (t) => t.speciesId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VarietiesTableTableFilterComposer(
            $db: $db,
            $table: $db.varietiesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SpeciesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SpeciesTableTable> {
  $$SpeciesTableTableOrderingComposer({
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

  ColumnOrderings<String> get scientificName => $composableBuilder(
    column: $table.scientificName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get iconName => $composableBuilder(
    column: $table.iconName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SpeciesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SpeciesTableTable> {
  $$SpeciesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get scientificName => $composableBuilder(
    column: $table.scientificName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get iconName =>
      $composableBuilder(column: $table.iconName, builder: (column) => column);

  GeneratedColumn<String> get imageUrl =>
      $composableBuilder(column: $table.imageUrl, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> speciesTranslationsTableRefs<T extends Object>(
    Expression<T> Function($$SpeciesTranslationsTableTableAnnotationComposer a)
    f,
  ) {
    final $$SpeciesTranslationsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.speciesTranslationsTable,
          getReferencedColumn: (t) => t.speciesId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$SpeciesTranslationsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.speciesTranslationsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> varietiesTableRefs<T extends Object>(
    Expression<T> Function($$VarietiesTableTableAnnotationComposer a) f,
  ) {
    final $$VarietiesTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.varietiesTable,
      getReferencedColumn: (t) => t.speciesId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VarietiesTableTableAnnotationComposer(
            $db: $db,
            $table: $db.varietiesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SpeciesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SpeciesTableTable,
          SpeciesTableData,
          $$SpeciesTableTableFilterComposer,
          $$SpeciesTableTableOrderingComposer,
          $$SpeciesTableTableAnnotationComposer,
          $$SpeciesTableTableCreateCompanionBuilder,
          $$SpeciesTableTableUpdateCompanionBuilder,
          (SpeciesTableData, $$SpeciesTableTableReferences),
          SpeciesTableData,
          PrefetchHooks Function({
            bool speciesTranslationsTableRefs,
            bool varietiesTableRefs,
          })
        > {
  $$SpeciesTableTableTableManager(_$AppDatabase db, $SpeciesTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SpeciesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SpeciesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SpeciesTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> scientificName = const Value.absent(),
                Value<String?> iconName = const Value.absent(),
                Value<String?> imageUrl = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => SpeciesTableCompanion(
                id: id,
                scientificName: scientificName,
                iconName: iconName,
                imageUrl: imageUrl,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> scientificName = const Value.absent(),
                Value<String?> iconName = const Value.absent(),
                Value<String?> imageUrl = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => SpeciesTableCompanion.insert(
                id: id,
                scientificName: scientificName,
                iconName: iconName,
                imageUrl: imageUrl,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$SpeciesTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                speciesTranslationsTableRefs = false,
                varietiesTableRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (speciesTranslationsTableRefs)
                      db.speciesTranslationsTable,
                    if (varietiesTableRefs) db.varietiesTable,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (speciesTranslationsTableRefs)
                        await $_getPrefetchedData<
                          SpeciesTableData,
                          $SpeciesTableTable,
                          SpeciesTranslationsTableData
                        >(
                          currentTable: table,
                          referencedTable: $$SpeciesTableTableReferences
                              ._speciesTranslationsTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SpeciesTableTableReferences(
                                db,
                                table,
                                p0,
                              ).speciesTranslationsTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.speciesId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (varietiesTableRefs)
                        await $_getPrefetchedData<
                          SpeciesTableData,
                          $SpeciesTableTable,
                          VarietiesTableData
                        >(
                          currentTable: table,
                          referencedTable: $$SpeciesTableTableReferences
                              ._varietiesTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SpeciesTableTableReferences(
                                db,
                                table,
                                p0,
                              ).varietiesTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.speciesId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$SpeciesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SpeciesTableTable,
      SpeciesTableData,
      $$SpeciesTableTableFilterComposer,
      $$SpeciesTableTableOrderingComposer,
      $$SpeciesTableTableAnnotationComposer,
      $$SpeciesTableTableCreateCompanionBuilder,
      $$SpeciesTableTableUpdateCompanionBuilder,
      (SpeciesTableData, $$SpeciesTableTableReferences),
      SpeciesTableData,
      PrefetchHooks Function({
        bool speciesTranslationsTableRefs,
        bool varietiesTableRefs,
      })
    >;
typedef $$SpeciesTranslationsTableTableCreateCompanionBuilder =
    SpeciesTranslationsTableCompanion Function({
      Value<int> id,
      required int speciesId,
      required String languageCode,
      required String commonName,
      Value<String?> description,
    });
typedef $$SpeciesTranslationsTableTableUpdateCompanionBuilder =
    SpeciesTranslationsTableCompanion Function({
      Value<int> id,
      Value<int> speciesId,
      Value<String> languageCode,
      Value<String> commonName,
      Value<String?> description,
    });

final class $$SpeciesTranslationsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $SpeciesTranslationsTableTable,
          SpeciesTranslationsTableData
        > {
  $$SpeciesTranslationsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SpeciesTableTable _speciesIdTable(_$AppDatabase db) =>
      db.speciesTable.createAlias(
        $_aliasNameGenerator(
          db.speciesTranslationsTable.speciesId,
          db.speciesTable.id,
        ),
      );

  $$SpeciesTableTableProcessedTableManager get speciesId {
    final $_column = $_itemColumn<int>('species_id')!;

    final manager = $$SpeciesTableTableTableManager(
      $_db,
      $_db.speciesTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_speciesIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SpeciesTranslationsTableTableFilterComposer
    extends Composer<_$AppDatabase, $SpeciesTranslationsTableTable> {
  $$SpeciesTranslationsTableTableFilterComposer({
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

  ColumnFilters<String> get languageCode => $composableBuilder(
    column: $table.languageCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get commonName => $composableBuilder(
    column: $table.commonName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  $$SpeciesTableTableFilterComposer get speciesId {
    final $$SpeciesTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.speciesId,
      referencedTable: $db.speciesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SpeciesTableTableFilterComposer(
            $db: $db,
            $table: $db.speciesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SpeciesTranslationsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SpeciesTranslationsTableTable> {
  $$SpeciesTranslationsTableTableOrderingComposer({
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

  ColumnOrderings<String> get languageCode => $composableBuilder(
    column: $table.languageCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get commonName => $composableBuilder(
    column: $table.commonName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  $$SpeciesTableTableOrderingComposer get speciesId {
    final $$SpeciesTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.speciesId,
      referencedTable: $db.speciesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SpeciesTableTableOrderingComposer(
            $db: $db,
            $table: $db.speciesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SpeciesTranslationsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SpeciesTranslationsTableTable> {
  $$SpeciesTranslationsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get languageCode => $composableBuilder(
    column: $table.languageCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get commonName => $composableBuilder(
    column: $table.commonName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  $$SpeciesTableTableAnnotationComposer get speciesId {
    final $$SpeciesTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.speciesId,
      referencedTable: $db.speciesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SpeciesTableTableAnnotationComposer(
            $db: $db,
            $table: $db.speciesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SpeciesTranslationsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SpeciesTranslationsTableTable,
          SpeciesTranslationsTableData,
          $$SpeciesTranslationsTableTableFilterComposer,
          $$SpeciesTranslationsTableTableOrderingComposer,
          $$SpeciesTranslationsTableTableAnnotationComposer,
          $$SpeciesTranslationsTableTableCreateCompanionBuilder,
          $$SpeciesTranslationsTableTableUpdateCompanionBuilder,
          (
            SpeciesTranslationsTableData,
            $$SpeciesTranslationsTableTableReferences,
          ),
          SpeciesTranslationsTableData,
          PrefetchHooks Function({bool speciesId})
        > {
  $$SpeciesTranslationsTableTableTableManager(
    _$AppDatabase db,
    $SpeciesTranslationsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SpeciesTranslationsTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$SpeciesTranslationsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$SpeciesTranslationsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> speciesId = const Value.absent(),
                Value<String> languageCode = const Value.absent(),
                Value<String> commonName = const Value.absent(),
                Value<String?> description = const Value.absent(),
              }) => SpeciesTranslationsTableCompanion(
                id: id,
                speciesId: speciesId,
                languageCode: languageCode,
                commonName: commonName,
                description: description,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int speciesId,
                required String languageCode,
                required String commonName,
                Value<String?> description = const Value.absent(),
              }) => SpeciesTranslationsTableCompanion.insert(
                id: id,
                speciesId: speciesId,
                languageCode: languageCode,
                commonName: commonName,
                description: description,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$SpeciesTranslationsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({speciesId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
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
                    if (speciesId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.speciesId,
                                referencedTable:
                                    $$SpeciesTranslationsTableTableReferences
                                        ._speciesIdTable(db),
                                referencedColumn:
                                    $$SpeciesTranslationsTableTableReferences
                                        ._speciesIdTable(db)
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

typedef $$SpeciesTranslationsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SpeciesTranslationsTableTable,
      SpeciesTranslationsTableData,
      $$SpeciesTranslationsTableTableFilterComposer,
      $$SpeciesTranslationsTableTableOrderingComposer,
      $$SpeciesTranslationsTableTableAnnotationComposer,
      $$SpeciesTranslationsTableTableCreateCompanionBuilder,
      $$SpeciesTranslationsTableTableUpdateCompanionBuilder,
      (SpeciesTranslationsTableData, $$SpeciesTranslationsTableTableReferences),
      SpeciesTranslationsTableData,
      PrefetchHooks Function({bool speciesId})
    >;
typedef $$VarietiesTableTableCreateCompanionBuilder =
    VarietiesTableCompanion Function({
      Value<int> id,
      required int speciesId,
      required String name,
      Value<String?> breederOrigin,
      Value<double?> brixMin,
      Value<double?> brixMax,
      Value<double?> acidityLevel,
      Value<String?> caliberStandard,
      Value<String?> hexColorSample,
      Value<String?> imageUrl,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$VarietiesTableTableUpdateCompanionBuilder =
    VarietiesTableCompanion Function({
      Value<int> id,
      Value<int> speciesId,
      Value<String> name,
      Value<String?> breederOrigin,
      Value<double?> brixMin,
      Value<double?> brixMax,
      Value<double?> acidityLevel,
      Value<String?> caliberStandard,
      Value<String?> hexColorSample,
      Value<String?> imageUrl,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$VarietiesTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $VarietiesTableTable,
          VarietiesTableData
        > {
  $$VarietiesTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SpeciesTableTable _speciesIdTable(_$AppDatabase db) =>
      db.speciesTable.createAlias(
        $_aliasNameGenerator(db.varietiesTable.speciesId, db.speciesTable.id),
      );

  $$SpeciesTableTableProcessedTableManager get speciesId {
    final $_column = $_itemColumn<int>('species_id')!;

    final manager = $$SpeciesTableTableTableManager(
      $_db,
      $_db.speciesTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_speciesIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $VarietyTranslationsTableTable,
    List<VarietyTranslationsTableData>
  >
  _varietyTranslationsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.varietyTranslationsTable,
        aliasName: $_aliasNameGenerator(
          db.varietiesTable.id,
          db.varietyTranslationsTable.varietyId,
        ),
      );

  $$VarietyTranslationsTableTableProcessedTableManager
  get varietyTranslationsTableRefs {
    final manager = $$VarietyTranslationsTableTableTableManager(
      $_db,
      $_db.varietyTranslationsTable,
    ).filter((f) => f.varietyId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _varietyTranslationsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $HarvestWindowsTableTable,
    List<HarvestWindowsTableData>
  >
  _harvestWindowsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.harvestWindowsTable,
        aliasName: $_aliasNameGenerator(
          db.varietiesTable.id,
          db.harvestWindowsTable.varietyId,
        ),
      );

  $$HarvestWindowsTableTableProcessedTableManager get harvestWindowsTableRefs {
    final manager = $$HarvestWindowsTableTableTableManager(
      $_db,
      $_db.harvestWindowsTable,
    ).filter((f) => f.varietyId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _harvestWindowsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $LocalFavoritesTableTable,
    List<LocalFavoritesTableData>
  >
  _localFavoritesTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.localFavoritesTable,
        aliasName: $_aliasNameGenerator(
          db.varietiesTable.id,
          db.localFavoritesTable.varietyId,
        ),
      );

  $$LocalFavoritesTableTableProcessedTableManager get localFavoritesTableRefs {
    final manager = $$LocalFavoritesTableTableTableManager(
      $_db,
      $_db.localFavoritesTable,
    ).filter((f) => f.varietyId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _localFavoritesTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$VarietiesTableTableFilterComposer
    extends Composer<_$AppDatabase, $VarietiesTableTable> {
  $$VarietiesTableTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get breederOrigin => $composableBuilder(
    column: $table.breederOrigin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get brixMin => $composableBuilder(
    column: $table.brixMin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get brixMax => $composableBuilder(
    column: $table.brixMax,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get acidityLevel => $composableBuilder(
    column: $table.acidityLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get caliberStandard => $composableBuilder(
    column: $table.caliberStandard,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hexColorSample => $composableBuilder(
    column: $table.hexColorSample,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$SpeciesTableTableFilterComposer get speciesId {
    final $$SpeciesTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.speciesId,
      referencedTable: $db.speciesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SpeciesTableTableFilterComposer(
            $db: $db,
            $table: $db.speciesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> varietyTranslationsTableRefs(
    Expression<bool> Function($$VarietyTranslationsTableTableFilterComposer f)
    f,
  ) {
    final $$VarietyTranslationsTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.varietyTranslationsTable,
          getReferencedColumn: (t) => t.varietyId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$VarietyTranslationsTableTableFilterComposer(
                $db: $db,
                $table: $db.varietyTranslationsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> harvestWindowsTableRefs(
    Expression<bool> Function($$HarvestWindowsTableTableFilterComposer f) f,
  ) {
    final $$HarvestWindowsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.harvestWindowsTable,
      getReferencedColumn: (t) => t.varietyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HarvestWindowsTableTableFilterComposer(
            $db: $db,
            $table: $db.harvestWindowsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> localFavoritesTableRefs(
    Expression<bool> Function($$LocalFavoritesTableTableFilterComposer f) f,
  ) {
    final $$LocalFavoritesTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.localFavoritesTable,
      getReferencedColumn: (t) => t.varietyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LocalFavoritesTableTableFilterComposer(
            $db: $db,
            $table: $db.localFavoritesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$VarietiesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $VarietiesTableTable> {
  $$VarietiesTableTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get breederOrigin => $composableBuilder(
    column: $table.breederOrigin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get brixMin => $composableBuilder(
    column: $table.brixMin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get brixMax => $composableBuilder(
    column: $table.brixMax,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get acidityLevel => $composableBuilder(
    column: $table.acidityLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get caliberStandard => $composableBuilder(
    column: $table.caliberStandard,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hexColorSample => $composableBuilder(
    column: $table.hexColorSample,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$SpeciesTableTableOrderingComposer get speciesId {
    final $$SpeciesTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.speciesId,
      referencedTable: $db.speciesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SpeciesTableTableOrderingComposer(
            $db: $db,
            $table: $db.speciesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VarietiesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $VarietiesTableTable> {
  $$VarietiesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get breederOrigin => $composableBuilder(
    column: $table.breederOrigin,
    builder: (column) => column,
  );

  GeneratedColumn<double> get brixMin =>
      $composableBuilder(column: $table.brixMin, builder: (column) => column);

  GeneratedColumn<double> get brixMax =>
      $composableBuilder(column: $table.brixMax, builder: (column) => column);

  GeneratedColumn<double> get acidityLevel => $composableBuilder(
    column: $table.acidityLevel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get caliberStandard => $composableBuilder(
    column: $table.caliberStandard,
    builder: (column) => column,
  );

  GeneratedColumn<String> get hexColorSample => $composableBuilder(
    column: $table.hexColorSample,
    builder: (column) => column,
  );

  GeneratedColumn<String> get imageUrl =>
      $composableBuilder(column: $table.imageUrl, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$SpeciesTableTableAnnotationComposer get speciesId {
    final $$SpeciesTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.speciesId,
      referencedTable: $db.speciesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SpeciesTableTableAnnotationComposer(
            $db: $db,
            $table: $db.speciesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> varietyTranslationsTableRefs<T extends Object>(
    Expression<T> Function($$VarietyTranslationsTableTableAnnotationComposer a)
    f,
  ) {
    final $$VarietyTranslationsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.varietyTranslationsTable,
          getReferencedColumn: (t) => t.varietyId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$VarietyTranslationsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.varietyTranslationsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> harvestWindowsTableRefs<T extends Object>(
    Expression<T> Function($$HarvestWindowsTableTableAnnotationComposer a) f,
  ) {
    final $$HarvestWindowsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.harvestWindowsTable,
          getReferencedColumn: (t) => t.varietyId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$HarvestWindowsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.harvestWindowsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> localFavoritesTableRefs<T extends Object>(
    Expression<T> Function($$LocalFavoritesTableTableAnnotationComposer a) f,
  ) {
    final $$LocalFavoritesTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.localFavoritesTable,
          getReferencedColumn: (t) => t.varietyId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$LocalFavoritesTableTableAnnotationComposer(
                $db: $db,
                $table: $db.localFavoritesTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$VarietiesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VarietiesTableTable,
          VarietiesTableData,
          $$VarietiesTableTableFilterComposer,
          $$VarietiesTableTableOrderingComposer,
          $$VarietiesTableTableAnnotationComposer,
          $$VarietiesTableTableCreateCompanionBuilder,
          $$VarietiesTableTableUpdateCompanionBuilder,
          (VarietiesTableData, $$VarietiesTableTableReferences),
          VarietiesTableData,
          PrefetchHooks Function({
            bool speciesId,
            bool varietyTranslationsTableRefs,
            bool harvestWindowsTableRefs,
            bool localFavoritesTableRefs,
          })
        > {
  $$VarietiesTableTableTableManager(
    _$AppDatabase db,
    $VarietiesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VarietiesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VarietiesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VarietiesTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> speciesId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> breederOrigin = const Value.absent(),
                Value<double?> brixMin = const Value.absent(),
                Value<double?> brixMax = const Value.absent(),
                Value<double?> acidityLevel = const Value.absent(),
                Value<String?> caliberStandard = const Value.absent(),
                Value<String?> hexColorSample = const Value.absent(),
                Value<String?> imageUrl = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => VarietiesTableCompanion(
                id: id,
                speciesId: speciesId,
                name: name,
                breederOrigin: breederOrigin,
                brixMin: brixMin,
                brixMax: brixMax,
                acidityLevel: acidityLevel,
                caliberStandard: caliberStandard,
                hexColorSample: hexColorSample,
                imageUrl: imageUrl,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int speciesId,
                required String name,
                Value<String?> breederOrigin = const Value.absent(),
                Value<double?> brixMin = const Value.absent(),
                Value<double?> brixMax = const Value.absent(),
                Value<double?> acidityLevel = const Value.absent(),
                Value<String?> caliberStandard = const Value.absent(),
                Value<String?> hexColorSample = const Value.absent(),
                Value<String?> imageUrl = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => VarietiesTableCompanion.insert(
                id: id,
                speciesId: speciesId,
                name: name,
                breederOrigin: breederOrigin,
                brixMin: brixMin,
                brixMax: brixMax,
                acidityLevel: acidityLevel,
                caliberStandard: caliberStandard,
                hexColorSample: hexColorSample,
                imageUrl: imageUrl,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$VarietiesTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                speciesId = false,
                varietyTranslationsTableRefs = false,
                harvestWindowsTableRefs = false,
                localFavoritesTableRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (varietyTranslationsTableRefs)
                      db.varietyTranslationsTable,
                    if (harvestWindowsTableRefs) db.harvestWindowsTable,
                    if (localFavoritesTableRefs) db.localFavoritesTable,
                  ],
                  addJoins:
                      <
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
                        if (speciesId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.speciesId,
                                    referencedTable:
                                        $$VarietiesTableTableReferences
                                            ._speciesIdTable(db),
                                    referencedColumn:
                                        $$VarietiesTableTableReferences
                                            ._speciesIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (varietyTranslationsTableRefs)
                        await $_getPrefetchedData<
                          VarietiesTableData,
                          $VarietiesTableTable,
                          VarietyTranslationsTableData
                        >(
                          currentTable: table,
                          referencedTable: $$VarietiesTableTableReferences
                              ._varietyTranslationsTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VarietiesTableTableReferences(
                                db,
                                table,
                                p0,
                              ).varietyTranslationsTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.varietyId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (harvestWindowsTableRefs)
                        await $_getPrefetchedData<
                          VarietiesTableData,
                          $VarietiesTableTable,
                          HarvestWindowsTableData
                        >(
                          currentTable: table,
                          referencedTable: $$VarietiesTableTableReferences
                              ._harvestWindowsTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VarietiesTableTableReferences(
                                db,
                                table,
                                p0,
                              ).harvestWindowsTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.varietyId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (localFavoritesTableRefs)
                        await $_getPrefetchedData<
                          VarietiesTableData,
                          $VarietiesTableTable,
                          LocalFavoritesTableData
                        >(
                          currentTable: table,
                          referencedTable: $$VarietiesTableTableReferences
                              ._localFavoritesTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VarietiesTableTableReferences(
                                db,
                                table,
                                p0,
                              ).localFavoritesTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.varietyId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$VarietiesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VarietiesTableTable,
      VarietiesTableData,
      $$VarietiesTableTableFilterComposer,
      $$VarietiesTableTableOrderingComposer,
      $$VarietiesTableTableAnnotationComposer,
      $$VarietiesTableTableCreateCompanionBuilder,
      $$VarietiesTableTableUpdateCompanionBuilder,
      (VarietiesTableData, $$VarietiesTableTableReferences),
      VarietiesTableData,
      PrefetchHooks Function({
        bool speciesId,
        bool varietyTranslationsTableRefs,
        bool harvestWindowsTableRefs,
        bool localFavoritesTableRefs,
      })
    >;
typedef $$VarietyTranslationsTableTableCreateCompanionBuilder =
    VarietyTranslationsTableCompanion Function({
      Value<int> id,
      required int varietyId,
      required String languageCode,
      Value<String?> description,
      Value<String?> skinColorDescription,
    });
typedef $$VarietyTranslationsTableTableUpdateCompanionBuilder =
    VarietyTranslationsTableCompanion Function({
      Value<int> id,
      Value<int> varietyId,
      Value<String> languageCode,
      Value<String?> description,
      Value<String?> skinColorDescription,
    });

final class $$VarietyTranslationsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $VarietyTranslationsTableTable,
          VarietyTranslationsTableData
        > {
  $$VarietyTranslationsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $VarietiesTableTable _varietyIdTable(_$AppDatabase db) =>
      db.varietiesTable.createAlias(
        $_aliasNameGenerator(
          db.varietyTranslationsTable.varietyId,
          db.varietiesTable.id,
        ),
      );

  $$VarietiesTableTableProcessedTableManager get varietyId {
    final $_column = $_itemColumn<int>('variety_id')!;

    final manager = $$VarietiesTableTableTableManager(
      $_db,
      $_db.varietiesTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_varietyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$VarietyTranslationsTableTableFilterComposer
    extends Composer<_$AppDatabase, $VarietyTranslationsTableTable> {
  $$VarietyTranslationsTableTableFilterComposer({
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

  ColumnFilters<String> get languageCode => $composableBuilder(
    column: $table.languageCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get skinColorDescription => $composableBuilder(
    column: $table.skinColorDescription,
    builder: (column) => ColumnFilters(column),
  );

  $$VarietiesTableTableFilterComposer get varietyId {
    final $$VarietiesTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.varietyId,
      referencedTable: $db.varietiesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VarietiesTableTableFilterComposer(
            $db: $db,
            $table: $db.varietiesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VarietyTranslationsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $VarietyTranslationsTableTable> {
  $$VarietyTranslationsTableTableOrderingComposer({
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

  ColumnOrderings<String> get languageCode => $composableBuilder(
    column: $table.languageCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get skinColorDescription => $composableBuilder(
    column: $table.skinColorDescription,
    builder: (column) => ColumnOrderings(column),
  );

  $$VarietiesTableTableOrderingComposer get varietyId {
    final $$VarietiesTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.varietyId,
      referencedTable: $db.varietiesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VarietiesTableTableOrderingComposer(
            $db: $db,
            $table: $db.varietiesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VarietyTranslationsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $VarietyTranslationsTableTable> {
  $$VarietyTranslationsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get languageCode => $composableBuilder(
    column: $table.languageCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get skinColorDescription => $composableBuilder(
    column: $table.skinColorDescription,
    builder: (column) => column,
  );

  $$VarietiesTableTableAnnotationComposer get varietyId {
    final $$VarietiesTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.varietyId,
      referencedTable: $db.varietiesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VarietiesTableTableAnnotationComposer(
            $db: $db,
            $table: $db.varietiesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VarietyTranslationsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VarietyTranslationsTableTable,
          VarietyTranslationsTableData,
          $$VarietyTranslationsTableTableFilterComposer,
          $$VarietyTranslationsTableTableOrderingComposer,
          $$VarietyTranslationsTableTableAnnotationComposer,
          $$VarietyTranslationsTableTableCreateCompanionBuilder,
          $$VarietyTranslationsTableTableUpdateCompanionBuilder,
          (
            VarietyTranslationsTableData,
            $$VarietyTranslationsTableTableReferences,
          ),
          VarietyTranslationsTableData,
          PrefetchHooks Function({bool varietyId})
        > {
  $$VarietyTranslationsTableTableTableManager(
    _$AppDatabase db,
    $VarietyTranslationsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VarietyTranslationsTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$VarietyTranslationsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$VarietyTranslationsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> varietyId = const Value.absent(),
                Value<String> languageCode = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String?> skinColorDescription = const Value.absent(),
              }) => VarietyTranslationsTableCompanion(
                id: id,
                varietyId: varietyId,
                languageCode: languageCode,
                description: description,
                skinColorDescription: skinColorDescription,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int varietyId,
                required String languageCode,
                Value<String?> description = const Value.absent(),
                Value<String?> skinColorDescription = const Value.absent(),
              }) => VarietyTranslationsTableCompanion.insert(
                id: id,
                varietyId: varietyId,
                languageCode: languageCode,
                description: description,
                skinColorDescription: skinColorDescription,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$VarietyTranslationsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({varietyId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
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
                    if (varietyId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.varietyId,
                                referencedTable:
                                    $$VarietyTranslationsTableTableReferences
                                        ._varietyIdTable(db),
                                referencedColumn:
                                    $$VarietyTranslationsTableTableReferences
                                        ._varietyIdTable(db)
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

typedef $$VarietyTranslationsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VarietyTranslationsTableTable,
      VarietyTranslationsTableData,
      $$VarietyTranslationsTableTableFilterComposer,
      $$VarietyTranslationsTableTableOrderingComposer,
      $$VarietyTranslationsTableTableAnnotationComposer,
      $$VarietyTranslationsTableTableCreateCompanionBuilder,
      $$VarietyTranslationsTableTableUpdateCompanionBuilder,
      (VarietyTranslationsTableData, $$VarietyTranslationsTableTableReferences),
      VarietyTranslationsTableData,
      PrefetchHooks Function({bool varietyId})
    >;
typedef $$HarvestWindowsTableTableCreateCompanionBuilder =
    HarvestWindowsTableCompanion Function({
      Value<int> id,
      required int varietyId,
      required int startWeek,
      required int endWeek,
      required int hemisphere,
      Value<String> country,
      Value<String?> regionName,
    });
typedef $$HarvestWindowsTableTableUpdateCompanionBuilder =
    HarvestWindowsTableCompanion Function({
      Value<int> id,
      Value<int> varietyId,
      Value<int> startWeek,
      Value<int> endWeek,
      Value<int> hemisphere,
      Value<String> country,
      Value<String?> regionName,
    });

final class $$HarvestWindowsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $HarvestWindowsTableTable,
          HarvestWindowsTableData
        > {
  $$HarvestWindowsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $VarietiesTableTable _varietyIdTable(_$AppDatabase db) =>
      db.varietiesTable.createAlias(
        $_aliasNameGenerator(
          db.harvestWindowsTable.varietyId,
          db.varietiesTable.id,
        ),
      );

  $$VarietiesTableTableProcessedTableManager get varietyId {
    final $_column = $_itemColumn<int>('variety_id')!;

    final manager = $$VarietiesTableTableTableManager(
      $_db,
      $_db.varietiesTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_varietyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$HarvestWindowsTableTableFilterComposer
    extends Composer<_$AppDatabase, $HarvestWindowsTableTable> {
  $$HarvestWindowsTableTableFilterComposer({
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

  ColumnFilters<int> get startWeek => $composableBuilder(
    column: $table.startWeek,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get endWeek => $composableBuilder(
    column: $table.endWeek,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hemisphere => $composableBuilder(
    column: $table.hemisphere,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get country => $composableBuilder(
    column: $table.country,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get regionName => $composableBuilder(
    column: $table.regionName,
    builder: (column) => ColumnFilters(column),
  );

  $$VarietiesTableTableFilterComposer get varietyId {
    final $$VarietiesTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.varietyId,
      referencedTable: $db.varietiesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VarietiesTableTableFilterComposer(
            $db: $db,
            $table: $db.varietiesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HarvestWindowsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $HarvestWindowsTableTable> {
  $$HarvestWindowsTableTableOrderingComposer({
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

  ColumnOrderings<int> get startWeek => $composableBuilder(
    column: $table.startWeek,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get endWeek => $composableBuilder(
    column: $table.endWeek,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hemisphere => $composableBuilder(
    column: $table.hemisphere,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get country => $composableBuilder(
    column: $table.country,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get regionName => $composableBuilder(
    column: $table.regionName,
    builder: (column) => ColumnOrderings(column),
  );

  $$VarietiesTableTableOrderingComposer get varietyId {
    final $$VarietiesTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.varietyId,
      referencedTable: $db.varietiesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VarietiesTableTableOrderingComposer(
            $db: $db,
            $table: $db.varietiesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HarvestWindowsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $HarvestWindowsTableTable> {
  $$HarvestWindowsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get startWeek =>
      $composableBuilder(column: $table.startWeek, builder: (column) => column);

  GeneratedColumn<int> get endWeek =>
      $composableBuilder(column: $table.endWeek, builder: (column) => column);

  GeneratedColumn<int> get hemisphere => $composableBuilder(
    column: $table.hemisphere,
    builder: (column) => column,
  );

  GeneratedColumn<String> get country =>
      $composableBuilder(column: $table.country, builder: (column) => column);

  GeneratedColumn<String> get regionName => $composableBuilder(
    column: $table.regionName,
    builder: (column) => column,
  );

  $$VarietiesTableTableAnnotationComposer get varietyId {
    final $$VarietiesTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.varietyId,
      referencedTable: $db.varietiesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VarietiesTableTableAnnotationComposer(
            $db: $db,
            $table: $db.varietiesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HarvestWindowsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HarvestWindowsTableTable,
          HarvestWindowsTableData,
          $$HarvestWindowsTableTableFilterComposer,
          $$HarvestWindowsTableTableOrderingComposer,
          $$HarvestWindowsTableTableAnnotationComposer,
          $$HarvestWindowsTableTableCreateCompanionBuilder,
          $$HarvestWindowsTableTableUpdateCompanionBuilder,
          (HarvestWindowsTableData, $$HarvestWindowsTableTableReferences),
          HarvestWindowsTableData,
          PrefetchHooks Function({bool varietyId})
        > {
  $$HarvestWindowsTableTableTableManager(
    _$AppDatabase db,
    $HarvestWindowsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HarvestWindowsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HarvestWindowsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$HarvestWindowsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> varietyId = const Value.absent(),
                Value<int> startWeek = const Value.absent(),
                Value<int> endWeek = const Value.absent(),
                Value<int> hemisphere = const Value.absent(),
                Value<String> country = const Value.absent(),
                Value<String?> regionName = const Value.absent(),
              }) => HarvestWindowsTableCompanion(
                id: id,
                varietyId: varietyId,
                startWeek: startWeek,
                endWeek: endWeek,
                hemisphere: hemisphere,
                country: country,
                regionName: regionName,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int varietyId,
                required int startWeek,
                required int endWeek,
                required int hemisphere,
                Value<String> country = const Value.absent(),
                Value<String?> regionName = const Value.absent(),
              }) => HarvestWindowsTableCompanion.insert(
                id: id,
                varietyId: varietyId,
                startWeek: startWeek,
                endWeek: endWeek,
                hemisphere: hemisphere,
                country: country,
                regionName: regionName,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$HarvestWindowsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({varietyId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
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
                    if (varietyId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.varietyId,
                                referencedTable:
                                    $$HarvestWindowsTableTableReferences
                                        ._varietyIdTable(db),
                                referencedColumn:
                                    $$HarvestWindowsTableTableReferences
                                        ._varietyIdTable(db)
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

typedef $$HarvestWindowsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HarvestWindowsTableTable,
      HarvestWindowsTableData,
      $$HarvestWindowsTableTableFilterComposer,
      $$HarvestWindowsTableTableOrderingComposer,
      $$HarvestWindowsTableTableAnnotationComposer,
      $$HarvestWindowsTableTableCreateCompanionBuilder,
      $$HarvestWindowsTableTableUpdateCompanionBuilder,
      (HarvestWindowsTableData, $$HarvestWindowsTableTableReferences),
      HarvestWindowsTableData,
      PrefetchHooks Function({bool varietyId})
    >;
typedef $$LocalFavoritesTableTableCreateCompanionBuilder =
    LocalFavoritesTableCompanion Function({
      Value<int> id,
      required int varietyId,
      required DateTime createdAt,
    });
typedef $$LocalFavoritesTableTableUpdateCompanionBuilder =
    LocalFavoritesTableCompanion Function({
      Value<int> id,
      Value<int> varietyId,
      Value<DateTime> createdAt,
    });

final class $$LocalFavoritesTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $LocalFavoritesTableTable,
          LocalFavoritesTableData
        > {
  $$LocalFavoritesTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $VarietiesTableTable _varietyIdTable(_$AppDatabase db) =>
      db.varietiesTable.createAlias(
        $_aliasNameGenerator(
          db.localFavoritesTable.varietyId,
          db.varietiesTable.id,
        ),
      );

  $$VarietiesTableTableProcessedTableManager get varietyId {
    final $_column = $_itemColumn<int>('variety_id')!;

    final manager = $$VarietiesTableTableTableManager(
      $_db,
      $_db.varietiesTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_varietyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$LocalFavoritesTableTableFilterComposer
    extends Composer<_$AppDatabase, $LocalFavoritesTableTable> {
  $$LocalFavoritesTableTableFilterComposer({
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

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$VarietiesTableTableFilterComposer get varietyId {
    final $$VarietiesTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.varietyId,
      referencedTable: $db.varietiesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VarietiesTableTableFilterComposer(
            $db: $db,
            $table: $db.varietiesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LocalFavoritesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalFavoritesTableTable> {
  $$LocalFavoritesTableTableOrderingComposer({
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

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$VarietiesTableTableOrderingComposer get varietyId {
    final $$VarietiesTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.varietyId,
      referencedTable: $db.varietiesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VarietiesTableTableOrderingComposer(
            $db: $db,
            $table: $db.varietiesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LocalFavoritesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalFavoritesTableTable> {
  $$LocalFavoritesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$VarietiesTableTableAnnotationComposer get varietyId {
    final $$VarietiesTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.varietyId,
      referencedTable: $db.varietiesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VarietiesTableTableAnnotationComposer(
            $db: $db,
            $table: $db.varietiesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LocalFavoritesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LocalFavoritesTableTable,
          LocalFavoritesTableData,
          $$LocalFavoritesTableTableFilterComposer,
          $$LocalFavoritesTableTableOrderingComposer,
          $$LocalFavoritesTableTableAnnotationComposer,
          $$LocalFavoritesTableTableCreateCompanionBuilder,
          $$LocalFavoritesTableTableUpdateCompanionBuilder,
          (LocalFavoritesTableData, $$LocalFavoritesTableTableReferences),
          LocalFavoritesTableData,
          PrefetchHooks Function({bool varietyId})
        > {
  $$LocalFavoritesTableTableTableManager(
    _$AppDatabase db,
    $LocalFavoritesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalFavoritesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalFavoritesTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$LocalFavoritesTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> varietyId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => LocalFavoritesTableCompanion(
                id: id,
                varietyId: varietyId,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int varietyId,
                required DateTime createdAt,
              }) => LocalFavoritesTableCompanion.insert(
                id: id,
                varietyId: varietyId,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$LocalFavoritesTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({varietyId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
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
                    if (varietyId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.varietyId,
                                referencedTable:
                                    $$LocalFavoritesTableTableReferences
                                        ._varietyIdTable(db),
                                referencedColumn:
                                    $$LocalFavoritesTableTableReferences
                                        ._varietyIdTable(db)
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

typedef $$LocalFavoritesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LocalFavoritesTableTable,
      LocalFavoritesTableData,
      $$LocalFavoritesTableTableFilterComposer,
      $$LocalFavoritesTableTableOrderingComposer,
      $$LocalFavoritesTableTableAnnotationComposer,
      $$LocalFavoritesTableTableCreateCompanionBuilder,
      $$LocalFavoritesTableTableUpdateCompanionBuilder,
      (LocalFavoritesTableData, $$LocalFavoritesTableTableReferences),
      LocalFavoritesTableData,
      PrefetchHooks Function({bool varietyId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$SpeciesTableTableTableManager get speciesTable =>
      $$SpeciesTableTableTableManager(_db, _db.speciesTable);
  $$SpeciesTranslationsTableTableTableManager get speciesTranslationsTable =>
      $$SpeciesTranslationsTableTableTableManager(
        _db,
        _db.speciesTranslationsTable,
      );
  $$VarietiesTableTableTableManager get varietiesTable =>
      $$VarietiesTableTableTableManager(_db, _db.varietiesTable);
  $$VarietyTranslationsTableTableTableManager get varietyTranslationsTable =>
      $$VarietyTranslationsTableTableTableManager(
        _db,
        _db.varietyTranslationsTable,
      );
  $$HarvestWindowsTableTableTableManager get harvestWindowsTable =>
      $$HarvestWindowsTableTableTableManager(_db, _db.harvestWindowsTable);
  $$LocalFavoritesTableTableTableManager get localFavoritesTable =>
      $$LocalFavoritesTableTableTableManager(_db, _db.localFavoritesTable);
}
