import 'dart:convert';
import 'package:drift/drift.dart';
import 'app_database.dart';
import 'catalog_seed_data.dart';

class DataSeeder {
  final AppDatabase db;

  DataSeeder(this.db);

  Future<void> seedIfEmpty({bool force = false}) async {
    final varietyCountQuery = await (db.selectOnly(db.varietiesTable)
          ..addColumns([db.varietiesTable.id.count()]))
        .getSingle();
    final count = varietyCountQuery.read(db.varietiesTable.id.count()) ?? 0;

    final windowCountQuery = await (db.selectOnly(db.harvestWindowsTable)
          ..addColumns([db.harvestWindowsTable.id.count()]))
        .getSingle();
    final windowCount = windowCountQuery.read(db.harvestWindowsTable.id.count()) ?? 0;

    // Si ya tiene las 66 variedades y al menos 325 ventanas de cosecha globales, salir
    if (count >= 66 && windowCount >= 325 && !force) return;

    final now = DateTime.now();
    final dynamic catalog = jsonDecode(globalCatalogJsonRaw);
    final List<dynamic> speciesList = catalog['species'] as List<dynamic>;

    await db.transaction(() async {
      // Limpiar datos antiguos para actualizar al catálogo de 24 especies
      if (count > 0) {
        await db.delete(db.harvestWindowsTable).go();
        await db.delete(db.varietyTranslationsTable).go();
        await db.delete(db.varietiesTable).go();
        await db.delete(db.speciesTranslationsTable).go();
        await db.delete(db.speciesTable).go();
      }

      for (final sp in speciesList) {
        final scientificName = sp['scientificName'] as String?;
        final iconName = sp['iconName'] as String?;

        final speciesId = await db.into(db.speciesTable).insert(
          SpeciesTableCompanion.insert(
            scientificName: Value(scientificName),
            iconName: Value(iconName),
            imageUrl: Value(sp['imageUrl'] as String?),
            createdAt: now,
            updatedAt: now,
          ),
        );

        final translations = sp['translations'] as Map<String, dynamic>? ?? {};
        final speciesTranslations = <SpeciesTranslationsTableCompanion>[];

        translations.forEach((lang, trans) {
          speciesTranslations.add(
            SpeciesTranslationsTableCompanion.insert(
              speciesId: speciesId,
              languageCode: lang,
              commonName: trans['commonName'] as String? ?? 'Fruta',
              description: Value(trans['description'] as String?),
            ),
          );
        });

        if (speciesTranslations.isNotEmpty) {
          await db.batch((batch) {
            batch.insertAll(db.speciesTranslationsTable, speciesTranslations);
          });
        }

        final varieties = sp['varieties'] as List<dynamic>? ?? [];
        for (final v in varieties) {
          final varName = v['name'] as String? ?? 'Variedad';
          final breeder = v['breederOrigin'] as String?;
          final brixMin = (v['brixMin'] as num?)?.toDouble();
          final brixMax = (v['brixMax'] as num?)?.toDouble();
          final acidity = (v['acidityLevel'] as num?)?.toDouble();
          final caliber = v['caliberStandard'] as String?;
          final hexColor = v['hexColorSample'] as String?;
          final imgUrl = v['imageUrl'] as String?;

          final varietyId = await db.into(db.varietiesTable).insert(
            VarietiesTableCompanion.insert(
              speciesId: speciesId,
              name: varName,
              breederOrigin: Value(breeder),
              brixMin: Value(brixMin),
              brixMax: Value(brixMax),
              acidityLevel: Value(acidity),
              caliberStandard: Value(caliber),
              hexColorSample: Value(hexColor),
              imageUrl: Value(imgUrl),
              createdAt: now,
              updatedAt: now,
            ),
          );

          final varTransMap = v['translations'] as Map<String, dynamic>? ?? {};
          final varietyTranslations = <VarietyTranslationsTableCompanion>[];
          varTransMap.forEach((lang, trans) {
            varietyTranslations.add(
              VarietyTranslationsTableCompanion.insert(
                varietyId: varietyId,
                languageCode: lang,
                description: Value(trans['description'] as String?),
                skinColorDescription: Value(trans['skinColorDescription'] as String?),
              ),
            );
          });

          final harvestWindows = v['harvestWindows'] as List<dynamic>? ?? [];
          final harvestCompanions = <HarvestWindowsTableCompanion>[];
          for (final hw in harvestWindows) {
            harvestCompanions.add(
              HarvestWindowsTableCompanion.insert(
                varietyId: varietyId,
                startWeek: hw['startWeek'] as int? ?? 1,
                endWeek: hw['endWeek'] as int? ?? 52,
                hemisphere: hw['hemisphere'] as int? ?? 1,
                country: Value(hw['country'] as String? ?? 'Chile'),
                regionName: Value(hw['regionName'] as String?),
              ),
            );
          }

          await db.batch((batch) {
            if (varietyTranslations.isNotEmpty) {
              batch.insertAll(db.varietyTranslationsTable, varietyTranslations);
            }
            if (harvestCompanions.isNotEmpty) {
              batch.insertAll(db.harvestWindowsTable, harvestCompanions);
            }
          });
        }
      }
    });
  }
}
