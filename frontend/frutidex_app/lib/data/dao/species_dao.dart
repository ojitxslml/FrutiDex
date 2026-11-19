import 'package:drift/drift.dart';
import '../database/app_database.dart';

part 'species_dao.g.dart';

@DriftAccessor(tables: [SpeciesTable, SpeciesTranslationsTable, VarietiesTable])
class SpeciesDao extends DatabaseAccessor<AppDatabase>
    with _$SpeciesDaoMixin {
  SpeciesDao(super.db);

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

  Future<int> getVarietiesCount(int speciesId) async {
    final count = countAll();
    final query = selectOnly(varietiesTable)
      ..addColumns([count])
      ..where(varietiesTable.speciesId.equals(speciesId));
    final result = await query.getSingle();
    return result.read(count) ?? 0;
  }

  Stream<String?> watchImageUrl(int id) {
    final query = selectOnly(speciesTable)
      ..addColumns([speciesTable.imageUrl])
      ..where(speciesTable.id.equals(id));
    return query.watchSingleOrNull().map((row) => row?.read(speciesTable.imageUrl)).distinct();
  }

  Future<bool> hasData() async {
    final count = countAll();
    final query = selectOnly(speciesTable)..addColumns([count]);
    final result = await query.getSingle();
    return (result.read(count) ?? 0) > 0;
  }
}

class SpeciesWithTranslation {
  final SpeciesTableData species;
  final SpeciesTranslationsTableData? translation;

  SpeciesWithTranslation({required this.species, this.translation});

  String get commonName =>
      translation?.commonName ?? species.scientificName ?? 'Sin nombre';
  String? get description => translation?.description;
}
