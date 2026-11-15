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
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 3;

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
      },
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
