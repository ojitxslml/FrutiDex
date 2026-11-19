import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import '../dao/species_dao.dart';
import '../dao/variety_dao.dart';
import '../dao/favorite_dao.dart';

part 'app_database.g.dart';

// ──────────────────────────────────────────────
//  Tablas Drift (equivalente a las entidades del backend)
// ──────────────────────────────────────────────

/// Tabla de Especies frutales
class SpeciesTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get scientificName => text().nullable()();
  TextColumn get iconName => text().nullable()();
  TextColumn get imageUrl => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  String get tableName => 'species';
}

/// Traducciones de especie
class SpeciesTranslationsTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get speciesId => integer().references(SpeciesTable, #id)();
  TextColumn get languageCode => text().withLength(min: 2, max: 10)();
  TextColumn get commonName => text().withLength(max: 100)();
  TextColumn get description => text().nullable()();

  @override
  String get tableName => 'species_translations';

  @override
  List<Set<Column>> get uniqueKeys => [
        {speciesId, languageCode},
      ];
}

/// Tabla de Variedades comerciales
class VarietiesTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get speciesId => integer().references(SpeciesTable, #id)();
  TextColumn get name => text().withLength(max: 150)();
  TextColumn get breederOrigin => text().nullable()();
  RealColumn get brixMin => real().nullable()();
  RealColumn get brixMax => real().nullable()();
  RealColumn get acidityLevel => real().nullable()();
  TextColumn get caliberStandard => text().nullable()();
  TextColumn get hexColorSample => text().nullable()();
  TextColumn get imageUrl => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  String get tableName => 'varieties';
}

/// Traducciones de variedad
class VarietyTranslationsTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get varietyId => integer().references(VarietiesTable, #id)();
  TextColumn get languageCode => text().withLength(min: 2, max: 10)();
  TextColumn get description => text().nullable()();
  TextColumn get skinColorDescription => text().nullable()();

  @override
  String get tableName => 'variety_translations';

  @override
  List<Set<Column>> get uniqueKeys => [
        {varietyId, languageCode},
      ];
}

/// Tabla de Ventanas de Cosecha
class HarvestWindowsTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get varietyId => integer().references(VarietiesTable, #id)();
  IntColumn get startWeek => integer()();
  IntColumn get endWeek => integer()();
  IntColumn get hemisphere => integer()(); // 1 = South, 2 = North
  TextColumn get country => text().withDefault(const Constant('Chile'))();
  TextColumn get regionName => text().nullable()();

  @override
  String get tableName => 'harvest_windows';
}

/// Tabla de Favoritos (local, sin necesidad de usuario)
class LocalFavoritesTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get varietyId => integer().references(VarietiesTable, #id)();
  DateTimeColumn get createdAt => dateTime()();

  @override
  String get tableName => 'local_favorites';

  @override
  List<Set<Column>> get uniqueKeys => [
        {varietyId},
      ];
}

// ──────────────────────────────────────────────
//  Base de datos principal
// ──────────────────────────────────────────────

@DriftDatabase(
  tables: [
    SpeciesTable,
    SpeciesTranslationsTable,
    VarietiesTable,
    VarietyTranslationsTable,
    HarvestWindowsTable,
    LocalFavoritesTable,
  ],
  daos: [SpeciesDao, VarietyDao, FavoriteDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase({QueryExecutor? executor}) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 4;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (Migrator m) async {
        await m.createAll();
      },
      onUpgrade: (Migrator m, int from, int to) async {
        if (from < 2) {
          await m.addColumn(harvestWindowsTable, harvestWindowsTable.country);
        }
        if (from < 3) {
          await m.addColumn(speciesTable, speciesTable.imageUrl);
        }
        if (from < 4) {
          await transaction(_removeRetiredPhotoUrls);
        }
      },
    );
  }

  Future<void> _removeRetiredPhotoUrls() async {
    const legacyCherry =
        'https://images.unsplash.com/photo-1559181567-c3190ca9959b?auto=format&fit=crop&w=600&q=80';
    const otherCherry =
        'https://images.unsplash.com/photo-1528825871115-3581a5387919?auto=format&fit=crop&w=600&q=80';
    const hostedCherry =
        'https://frutidexstorage.blob.core.windows.net/fd-species/20261115211417_b352c877_NGDQLZ4C6ZF6NDE6P57ZFK5JQM.jpg';
    const legacyBacon =
        'https://images.unsplash.com/photo-1523049673857-eb18f1d7b578?auto=format&fit=crop&w=600&q=80';
    const hostedBacon =
        'https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023356_bdf43393_frutidex-avocado-bacon.jpg';

    await customStatement(
      "UPDATE species SET image_url = NULL WHERE icon_name = 'cherry' AND image_url IN (?, ?)",
      [legacyCherry, hostedCherry],
    );
    await customStatement(
      '''
      UPDATE varieties SET image_url = NULL
      WHERE species_id IN (SELECT id FROM species WHERE icon_name = 'cherry')
        AND image_url IN (?, ?)
      ''',
      [legacyCherry, otherCherry],
    );
    await customStatement(
      '''
      UPDATE varieties SET image_url = NULL
      WHERE name = 'Bacon'
        AND species_id IN (SELECT id FROM species WHERE icon_name = 'avocado')
        AND image_url IN (?, ?)
      ''',
      [legacyBacon, hostedBacon],
    );
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'frutidex.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
