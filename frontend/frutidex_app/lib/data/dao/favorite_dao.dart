import 'package:drift/drift.dart';
import '../database/app_database.dart';
import 'variety_dao.dart';

part 'favorite_dao.g.dart';

@DriftAccessor(tables: [
  LocalFavoritesTable,
  VarietiesTable,
  VarietyTranslationsTable,
  HarvestWindowsTable,
  SpeciesTable,
  SpeciesTranslationsTable,
])
class FavoriteDao extends DatabaseAccessor<AppDatabase>
    with _$FavoriteDaoMixin {
  FavoriteDao(super.db);

  /// Obtiene la lista de favoritos con detalles de la variedad
  Future<List<VarietyWithDetails>> getFavorites(String lang) async {
    final query = select(localFavoritesTable).join([
      innerJoin(
        varietiesTable,
        varietiesTable.id.equalsExp(localFavoritesTable.varietyId),
      ),
      leftOuterJoin(
        varietyTranslationsTable,
        varietyTranslationsTable.varietyId.equalsExp(varietiesTable.id) &
            varietyTranslationsTable.languageCode.equals(lang),
      ),
    ])
      ..orderBy([OrderingTerm.desc(localFavoritesTable.createdAt)]);

    final rows = await query.get();
    final results = <VarietyWithDetails>[];

    for (final row in rows) {
      final variety = row.readTable(varietiesTable);
      final translation = row.readTableOrNull(varietyTranslationsTable);
      final harvestWindows = await _getHarvestWindows(variety.id);

      results.add(VarietyWithDetails(
        variety: variety,
        translation: translation,
        harvestWindows: harvestWindows,
      ));
    }

    return results;
  }

  /// Verifica si una variedad está en favoritos
  Future<bool> isFavorite(int varietyId) async {
    final count = countAll();
    final query = selectOnly(localFavoritesTable)
      ..addColumns([count])
      ..where(localFavoritesTable.varietyId.equals(varietyId));
    final result = await query.getSingle();
    return (result.read(count) ?? 0) > 0;
  }

  /// Agrega una variedad a favoritos
  Future<void> addFavorite(int varietyId) async {
    await into(localFavoritesTable).insert(
      LocalFavoritesTableCompanion.insert(
        varietyId: varietyId,
        createdAt: DateTime.now(),
      ),
      mode: InsertMode.insertOrIgnore,
    );
  }

  /// Elimina una variedad de favoritos
  Future<void> removeFavorite(int varietyId) async {
    await (delete(localFavoritesTable)
          ..where((f) => f.varietyId.equals(varietyId)))
        .go();
  }

  /// Alterna el estado de favorito (toggle)
  Future<bool> toggleFavorite(int varietyId) async {
    final fav = await isFavorite(varietyId);
    if (fav) {
      await removeFavorite(varietyId);
      return false;
    } else {
      await addFavorite(varietyId);
      return true;
    }
  }

  Future<List<HarvestWindowsTableData>> _getHarvestWindows(int varietyId) async {
    final query = select(harvestWindowsTable)
      ..where((hw) => hw.varietyId.equals(varietyId));
    return query.get();
  }
}

