import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import '../dao/species_dao.dart';
import '../dao/variety_dao.dart';
import '../dao/favorite_dao.dart';

import 'species_plates.dart';

part 'app_database.g.dart';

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

class HarvestWindowsTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get varietyId => integer().references(VarietiesTable, #id)();
  IntColumn get startWeek => integer()();
  IntColumn get endWeek => integer()();
  IntColumn get hemisphere => integer()();
  TextColumn get country => text().withDefault(const Constant('Chile'))();
  TextColumn get regionName => text().nullable()();

  @override
  String get tableName => 'harvest_windows';
}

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
  int get schemaVersion => 5;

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
        if (from < 5) await transaction(_installSpeciesPlates);
      },
    );
  }

  // Retira solo fotos antiguas y conserva las elegidas después.
  // Cambia solo las imágenes de la edición anterior al actualizar sin red.
  // Codex (OpenAI) helped install the illustrations in existing catalogs.
  Future<void> _installSpeciesPlates() async {
    const previous = <String, String?>{
      'cherry': null,
      'apple': 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023036_46b461ac_frutidex-apple-apple.jpg',
      'grape': 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023356_2e71a9da_frutidex-grape-grape.jpg',
      'blueberry': 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023036_93380e25_frutidex-blueberry-blueberry.jpg',
      'avocado': 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023036_03f0b379_frutidex-avocado-avocado.jpg',
      'peach': 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023036_a5455782_frutidex-peach-peach.jpg',
      'pear': 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023036_958be9fb_frutidex-pear-pear.jpg',
      'plum': 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023036_341e4bfb_frutidex-plum-plum.jpg',
      'apricot': 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023036_ecd209fc_frutidex-apricot-apricot.jpg',
      'orange': 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023036_e75c5dfd_frutidex-orange-orange.jpg',
      'lemon': 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023036_e88a9e0d_frutidex-lemon-lemon.jpg',
      'mandarin': 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023356_c6c355e7_frutidex-mandarin-mandarin.jpg',
      'mango': 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023036_b01e455e_frutidex-mango-mango.jpg',
      'strawberry': 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023036_2b8a76fc_frutidex-strawberry-strawberry.jpg',
      'banana': 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023037_bfdc6d6a_frutidex-banana-banana.jpg',
      'pineapple': 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023037_0f0d2706_frutidex-pineapple-pineapple.jpg',
      'fig': 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023356_e12a4278_frutidex-fig-fig.jpg',
      'olive': 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023356_993a8e5b_frutidex-olive-olive.jpg',
      'almond': 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023037_ff133f28_frutidex-almond-almond.jpg',
      'grapefruit': 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023037_5fe5c363_frutidex-grapefruit-grapefruit.jpg',
      'kiwi': 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023037_7b0ec2c5_frutidex-kiwi-kiwi.jpg',
      'raspberry': 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023037_36414786_frutidex-raspberry-raspberry.jpg',
      'pomegranate': 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023037_0191db52_frutidex-pomegranate-pomegranate.jpg',
      'walnut': 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023356_b2e2d84b_frutidex-walnut-walnut.jpg',
    };
    for (final entry in previous.entries) {
      await customStatement(
        'UPDATE species SET image_url = ? WHERE icon_name = ? AND image_url IS ?',
        [speciesPlateUrls[entry.key], entry.key, entry.value],
      );
    }
  }

  // Codex (OpenAI) helped remove retired photos while preserving custom ones.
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
