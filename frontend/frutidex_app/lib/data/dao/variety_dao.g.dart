// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'variety_dao.dart';

// ignore_for_file: type=lint
mixin _$VarietyDaoMixin on DatabaseAccessor<AppDatabase> {
  $SpeciesTableTable get speciesTable => attachedDatabase.speciesTable;
  $VarietiesTableTable get varietiesTable => attachedDatabase.varietiesTable;
  $VarietyTranslationsTableTable get varietyTranslationsTable =>
      attachedDatabase.varietyTranslationsTable;
  $HarvestWindowsTableTable get harvestWindowsTable =>
      attachedDatabase.harvestWindowsTable;
  $SpeciesTranslationsTableTable get speciesTranslationsTable =>
      attachedDatabase.speciesTranslationsTable;
  VarietyDaoManager get managers => VarietyDaoManager(this);
}

class VarietyDaoManager {
  final _$VarietyDaoMixin _db;
  VarietyDaoManager(this._db);
  $$SpeciesTableTableTableManager get speciesTable =>
      $$SpeciesTableTableTableManager(_db.attachedDatabase, _db.speciesTable);
  $$VarietiesTableTableTableManager get varietiesTable =>
      $$VarietiesTableTableTableManager(
        _db.attachedDatabase,
        _db.varietiesTable,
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
