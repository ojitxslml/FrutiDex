import 'package:drift/drift.dart';
import '../database/app_database.dart';

/// Data Access Object para Especies y Traducciones
part 'species_dao.g.dart';

@DriftAccessor(tables: [SpeciesTable, SpeciesTranslationsTable, VarietiesTable])
class SpeciesDao extends DatabaseAccessor<AppDatabase>
    with _$SpeciesDaoMixin {
  SpeciesDao(super.db);

  /// Obtiene todas las especies con su traducción en el idioma solicitado
  Future<List<SpeciesWithTranslation>> getAllSpecies(String lang) async {
    final query = select(speciesTable).join([
      leftOuterJoin(
        speciesTranslationsTable,
        speciesTranslationsTable.speciesId.equalsExp(speciesTable.id) &
            speciesTranslationsTable.languageCode.equals(lang),
      ),
    ]);

    final rows = await query.get();
    return rows.map((row) {
      return SpeciesWithTranslation(
        species: row.readTable(speciesTable),
        translation: row.readTableOrNull(speciesTranslationsTable),
      );
    }).toList();
  }

  /// Obtiene una especie por ID con su traducción
  Future<SpeciesWithTranslation?> getSpeciesById(int id, String lang) async {
    final query = select(speciesTable).join([
      leftOuterJoin(
        speciesTranslationsTable,
        speciesTranslationsTable.speciesId.equalsExp(speciesTable.id) &
            speciesTranslationsTable.languageCode.equals(lang),
      ),
    ])
      ..where(speciesTable.id.equals(id));

    final row = await query.getSingleOrNull();
    if (row == null) return null;

    return SpeciesWithTranslation(
      species: row.readTable(speciesTable),
      translation: row.readTableOrNull(speciesTranslationsTable),
    );
  }

  /// Cuenta cuántas variedades tiene una especie
  Future<int> getVarietiesCount(int speciesId) async {
    final count = countAll();
    final query = selectOnly(varietiesTable)
      ..addColumns([count])
      ..where(varietiesTable.speciesId.equals(speciesId));
    final result = await query.getSingle();
    return result.read(count) ?? 0;
  }

  /// Actualiza la URL de imagen de una especie por su nombre científico
  Future<void> updateSpeciesImageUrlByScientificName(String scientificName, String imageUrl) async {
    await (update(speciesTable)..where((tbl) => tbl.scientificName.equals(scientificName))).write(
      SpeciesTableCompanion(
        imageUrl: Value(imageUrl),
      ),
    );
  }

  /// Actualiza la URL de imagen de una especie por ID
  Future<void> updateSpeciesImageUrl(int id, String imageUrl) async {
    await (update(speciesTable)..where((tbl) => tbl.id.equals(id))).write(
      SpeciesTableCompanion(
        imageUrl: Value(imageUrl),
      ),
    );
  }

  /// Verifica si la tabla de especies tiene datos
  Future<bool> hasData() async {
    final count = countAll();
    final query = selectOnly(speciesTable)..addColumns([count]);
    final result = await query.getSingle();
    return (result.read(count) ?? 0) > 0;
  }
}

/// Modelo que agrupa una especie con su traducción resuelta
class SpeciesWithTranslation {
  final SpeciesTableData species;
  final SpeciesTranslationsTableData? translation;

  SpeciesWithTranslation({required this.species, this.translation});

  String get commonName =>
      translation?.commonName ?? species.scientificName ?? 'Sin nombre';
  String? get description => translation?.description;
}

