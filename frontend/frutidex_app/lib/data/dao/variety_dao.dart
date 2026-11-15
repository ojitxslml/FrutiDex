import 'package:drift/drift.dart';
import '../database/app_database.dart';

/// Data Access Object para Variedades, Traducciones y Ventanas de Cosecha
part 'variety_dao.g.dart';

@DriftAccessor(tables: [
  VarietiesTable,
  VarietyTranslationsTable,
  HarvestWindowsTable,
  SpeciesTable,
  SpeciesTranslationsTable,
])
class VarietyDao extends DatabaseAccessor<AppDatabase>
    with _$VarietyDaoMixin {
  VarietyDao(super.db);

  /// Obtiene todas las variedades de una especie con traducción
  Future<List<VarietyWithDetails>> getVarietiesBySpecies(
      int speciesId, String lang) async {
    final query = select(varietiesTable).join([
      leftOuterJoin(
        varietyTranslationsTable,
        varietyTranslationsTable.varietyId.equalsExp(varietiesTable.id) &
            varietyTranslationsTable.languageCode.equals(lang),
      ),
      leftOuterJoin(
        speciesTable,
        speciesTable.id.equalsExp(varietiesTable.speciesId),
      ),
      leftOuterJoin(
        speciesTranslationsTable,
        speciesTranslationsTable.speciesId.equalsExp(varietiesTable.speciesId) &
            speciesTranslationsTable.languageCode.equals(lang),
      ),
    ])
      ..where(varietiesTable.speciesId.equals(speciesId));

    final rows = await query.get();

    final results = <VarietyWithDetails>[];
    for (final row in rows) {
      final variety = row.readTable(varietiesTable);
      final translation = row.readTableOrNull(varietyTranslationsTable);
      final species = row.readTableOrNull(speciesTable);
      final speciesTranslation = row.readTableOrNull(speciesTranslationsTable);
      final harvestWindows = await _getHarvestWindows(variety.id);

      results.add(VarietyWithDetails(
        variety: variety,
        translation: translation,
        harvestWindows: harvestWindows,
        species: species,
        speciesTranslation: speciesTranslation,
      ));
    }
    return results;
  }

  /// Obtiene una variedad por ID con todos los detalles
  Future<VarietyWithDetails?> getVarietyById(int id, String lang) async {
    final query = select(varietiesTable).join([
      leftOuterJoin(
        varietyTranslationsTable,
        varietyTranslationsTable.varietyId.equalsExp(varietiesTable.id) &
            varietyTranslationsTable.languageCode.equals(lang),
      ),
      leftOuterJoin(
        speciesTable,
        speciesTable.id.equalsExp(varietiesTable.speciesId),
      ),
      leftOuterJoin(
        speciesTranslationsTable,
        speciesTranslationsTable.speciesId.equalsExp(varietiesTable.speciesId) &
            speciesTranslationsTable.languageCode.equals(lang),
      ),
    ])
      ..where(varietiesTable.id.equals(id));

    final row = await query.getSingleOrNull();
    if (row == null) return null;

    final variety = row.readTable(varietiesTable);
    final translation = row.readTableOrNull(varietyTranslationsTable);
    final species = row.readTableOrNull(speciesTable);
    final speciesTranslation = row.readTableOrNull(speciesTranslationsTable);
    final harvestWindows = await _getHarvestWindows(variety.id);

    return VarietyWithDetails(
      variety: variety,
      translation: translation,
      harvestWindows: harvestWindows,
      species: species,
      speciesTranslation: speciesTranslation,
    );
  }

  /// Filtra variedades que están en cosecha en la semana, hemisferio y país dados
  Future<List<VarietyWithDetails>> getVarietiesByHarvestWeek(
      int week, int hemisphere, String lang, {String? country}) async {
    // Buscar ventanas que contengan la semana solicitada
    final windowQuery = select(harvestWindowsTable)
      ..where((hw) {
        final hemiMatch = hw.hemisphere.equals(hemisphere);
        final countryMatch = country != null && country.isNotEmpty
            ? hw.country.equals(country)
            : const Constant(true);
        final normalWindow = hw.startWeek.isSmallerOrEqual(hw.endWeek) &
            hw.startWeek.isSmallerOrEqualValue(week) &
            hw.endWeek.isBiggerOrEqualValue(week);
        final crossYearWindow = hw.startWeek.isBiggerThan(hw.endWeek) &
            (hw.startWeek.isSmallerOrEqualValue(week) |
                hw.endWeek.isBiggerOrEqualValue(week));
        return hemiMatch & countryMatch & (normalWindow | crossYearWindow);
      });

    final windows = await windowQuery.get();
    final varietyIds = windows.map((w) => w.varietyId).toSet();

    if (varietyIds.isEmpty) return [];

    final query = select(varietiesTable).join([
      leftOuterJoin(
        varietyTranslationsTable,
        varietyTranslationsTable.varietyId.equalsExp(varietiesTable.id) &
            varietyTranslationsTable.languageCode.equals(lang),
      ),
      leftOuterJoin(
        speciesTable,
        speciesTable.id.equalsExp(varietiesTable.speciesId),
      ),
      leftOuterJoin(
        speciesTranslationsTable,
        speciesTranslationsTable.speciesId.equalsExp(varietiesTable.speciesId) &
            speciesTranslationsTable.languageCode.equals(lang),
      ),
    ])
      ..where(varietiesTable.id.isIn(varietyIds));

    final rows = await query.get();
    final results = <VarietyWithDetails>[];
    for (final row in rows) {
      final variety = row.readTable(varietiesTable);
      final translation = row.readTableOrNull(varietyTranslationsTable);
      final species = row.readTableOrNull(speciesTable);
      final speciesTranslation = row.readTableOrNull(speciesTranslationsTable);
      final hvWindows = await _getHarvestWindows(variety.id);

      results.add(VarietyWithDetails(
        variety: variety,
        translation: translation,
        harvestWindows: hvWindows,
        species: species,
        speciesTranslation: speciesTranslation,
      ));
    }
    return results;
  }

  /// Buscar variedades por texto (nombre comercial o descripción)
  Future<List<VarietyWithDetails>> searchVarieties(
      String query, String lang) async {
    final pattern = '%$query%';

    final varietyQuery = select(varietiesTable).join([
      leftOuterJoin(
        varietyTranslationsTable,
        varietyTranslationsTable.varietyId.equalsExp(varietiesTable.id) &
            varietyTranslationsTable.languageCode.equals(lang),
      ),
      leftOuterJoin(
        speciesTable,
        speciesTable.id.equalsExp(varietiesTable.speciesId),
      ),
      leftOuterJoin(
        speciesTranslationsTable,
        speciesTranslationsTable.speciesId.equalsExp(varietiesTable.speciesId) &
            speciesTranslationsTable.languageCode.equals(lang),
      ),
    ])
      ..where(
        varietiesTable.name.like(pattern) |
            varietyTranslationsTable.description.like(pattern) |
            varietyTranslationsTable.skinColorDescription.like(pattern),
      );

    final rows = await varietyQuery.get();
    final results = <VarietyWithDetails>[];
    for (final row in rows) {
      final variety = row.readTable(varietiesTable);
      final translation = row.readTableOrNull(varietyTranslationsTable);
      final species = row.readTableOrNull(speciesTable);
      final speciesTranslation = row.readTableOrNull(speciesTranslationsTable);
      final harvestWindows = await _getHarvestWindows(variety.id);

      results.add(VarietyWithDetails(
        variety: variety,
        translation: translation,
        harvestWindows: harvestWindows,
        species: species,
        speciesTranslation: speciesTranslation,
      ));
    }
    return results;
  }

  /// Actualiza la URL de imagen de una variedad por su nombre comercial
  Future<void> updateVarietyImageUrlByName(String name, String imageUrl) async {
    await (update(varietiesTable)..where((tbl) => tbl.name.equals(name))).write(
      VarietiesTableCompanion(
        imageUrl: Value(imageUrl),
      ),
    );
  }

  /// Actualiza la URL de imagen de una variedad por ID
  Future<void> updateVarietyImageUrl(int id, String imageUrl) async {
    await (update(varietiesTable)..where((tbl) => tbl.id.equals(id))).write(
      VarietiesTableCompanion(
        imageUrl: Value(imageUrl),
      ),
    );
  }

  Future<List<HarvestWindowsTableData>> _getHarvestWindows(
      int varietyId) async {
    final query = select(harvestWindowsTable)
      ..where((hw) => hw.varietyId.equals(varietyId));
    return query.get();
  }
}

/// Modelo que agrupa una variedad con su traducción y ventanas de cosecha
class VarietyWithDetails {
  final VarietiesTableData variety;
  final VarietyTranslationsTableData? translation;
  final List<HarvestWindowsTableData> harvestWindows;
  final SpeciesTableData? species;
  final SpeciesTranslationsTableData? speciesTranslation;

  VarietyWithDetails({
    required this.variety,
    this.translation,
    this.harvestWindows = const [],
    this.species,
    this.speciesTranslation,
  });

  String get name => variety.name;
  String? get description => translation?.description;
  String? get skinColorDescription => translation?.skinColorDescription;
  String? get speciesCommonName => speciesTranslation?.commonName;
  String? get speciesIconName => species?.iconName;
}

