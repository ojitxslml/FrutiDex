// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'favorite_dao.dart';

// ignore_for_file: type=lint
mixin _$FavoriteDaoMixin on DatabaseAccessor<AppDatabase> {
  $SpeciesTableTable get speciesTable => attachedDatabase.speciesTable;
  $VarietiesTableTable get varietiesTable => attachedDatabase.varietiesTable;
  $LocalFavoritesTableTable get localFavoritesTable =>
      attachedDatabase.localFavoritesTable;
  $VarietyTranslationsTableTable get varietyTranslationsTable =>
      attachedDatabase.varietyTranslationsTable;
  $HarvestWindowsTableTable get harvestWindowsTable =>
      attachedDatabase.harvestWindowsTable;
  $SpeciesTranslationsTableTable get speciesTranslationsTable =>
      attachedDatabase.speciesTranslationsTable;
  FavoriteDaoManager get managers => FavoriteDaoManager(this);
}

class FavoriteDaoManager {
  final _$FavoriteDaoMixin _db;
  FavoriteDaoManager(this._db);
  $$SpeciesTableTableTableManager get speciesTable =>
      $$SpeciesTableTableTableManager(_db.attachedDatabase, _db.speciesTable);
  $$VarietiesTableTableTableManager get varietiesTable =>
      $$VarietiesTableTableTableManager(
        _db.attachedDatabase,
        _db.varietiesTable,
      );
  $$LocalFavoritesTableTableTableManager get localFavoritesTable =>
      $$LocalFavoritesTableTableTableManager(
        _db.attachedDatabase,
        _db.localFavoritesTable,
      );
  $$VarietyTranslationsTableTableTableManager get varietyTranslationsTable =>
      $$VarietyTranslationsTableTableTableManager(
        _db.attachedDatabase,
        _db.varietyTranslationsTable,
      );
  $$HarvestWindowsTableTableTableManager get harvestWindowsTable =>
      $$HarvestWindowsTableTableTableManager(
        _db.attachedDatabase,
        _db.harvestWindowsTable,
      );
  $$SpeciesTranslationsTableTableTableManager get speciesTranslationsTable =>
      $$SpeciesTranslationsTableTableTableManager(
        _db.attachedDatabase,
        _db.speciesTranslationsTable,
      );
}
