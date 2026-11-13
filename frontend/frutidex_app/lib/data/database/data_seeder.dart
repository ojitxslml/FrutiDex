import 'package:drift/drift.dart';
import 'app_database.dart';

class DataSeeder {
  final AppDatabase db;

  DataSeeder(this.db);

  Future<void> seedIfEmpty() async {
    final hasData = await db.speciesDao.hasData();
    if (hasData) return;

    final now = DateTime.now();

    await db.transaction(() async {
      // ──────────────────────────────────────────────
      // 1. ESPECIE: CEREZA
      // ──────────────────────────────────────────────
      final cherryId = await db.into(db.speciesTable).insert(
        SpeciesTableCompanion.insert(
          scientificName: const Value('Prunus avium'),
          iconName: const Value('cherry'),
          createdAt: now,
          updatedAt: now,
        ),
      );

      await db.batch((batch) {
        batch.insertAll(db.speciesTranslationsTable, [
          SpeciesTranslationsTableCompanion.insert(
            speciesId: cherryId,
            languageCode: 'es',
            commonName: 'Cereza',
            description: const Value(
              'Fruto carnoso de carozo, de color rojo oscuro a caoba, alta demanda de exportación.',
            ),
          ),
          SpeciesTranslationsTableCompanion.insert(
            speciesId: cherryId,
            languageCode: 'en',
            commonName: 'Sweet Cherry',
            description: const Value(
              'Fleshy stone fruit, deep red to dark mahogany, premium export crop.',
            ),
          ),
        ]);
      });

      // Variedad 1.1: Santina
      final santinaId = await db.into(db.varietiesTable).insert(
        VarietiesTableCompanion.insert(
          speciesId: cherryId,
          name: 'Santina',
          breederOrigin: const Value('Canadá (Summerland)'),
          brixMin: const Value(17.0),
          brixMax: const Value(21.0),
          acidityLevel: const Value(7.2),
          caliberStandard: const Value('28-30mm'),
          hexColorSample: const Value('#5C061C'),
          imageUrl: const Value('https://images.unsplash.com/photo-1528825871115-3581a5387919?auto=format&fit=crop&w=400&q=80'),
          createdAt: now,
          updatedAt: now,
        ),
      );

      await db.batch((batch) {
        batch.insertAll(db.varietyTranslationsTable, [
          VarietyTranslationsTableCompanion.insert(
            varietyId: santinaId,
            languageCode: 'es',
            description: const Value(
              'Variedad temprana muy codiciada para los envíos aéreos iniciales. Pulpa firme y sabor suave.',
            ),
            skinColorDescription: const Value('Rojo caoba brillante'),
          ),
          VarietyTranslationsTableCompanion.insert(
            varietyId: santinaId,
            languageCode: 'en',
            description: const Value(
              'Early variety highly coveted for opening air-freight markets. Firm flesh and mild flavor.',
            ),
            skinColorDescription: const Value('Bright mahogany red'),
          ),
        ]);

        batch.insertAll(db.harvestWindowsTable, [
          HarvestWindowsTableCompanion.insert(
            varietyId: santinaId,
            startWeek: 47,
            endWeek: 49,
            hemisphere: 1, // South
            country: const Value('Chile'),
            regionName: const Value('Valle Central (O\'Higgins y Maule)'),
          ),
          HarvestWindowsTableCompanion.insert(
            varietyId: santinaId,
            startWeek: 20,
            endWeek: 22,
            hemisphere: 2, // North
            country: const Value('España'),
            regionName: const Value('Valle del Jerte (Extremadura)'),
          ),
        ]);
      });

      // Variedad 1.2: Lapins
      final lapinsId = await db.into(db.varietiesTable).insert(
        VarietiesTableCompanion.insert(
          speciesId: cherryId,
          name: 'Lapins',
          breederOrigin: const Value('Canadá (Summerland)'),
          brixMin: const Value(18.0),
          brixMax: const Value(22.0),
          acidityLevel: const Value(8.0),
          caliberStandard: const Value('28-32mm'),
          hexColorSample: const Value('#4A0413'),
          imageUrl: const Value('https://images.unsplash.com/photo-1559181567-c3190ca9959b?auto=format&fit=crop&w=400&q=80'),
          createdAt: now,
          updatedAt: now,
        ),
      );

      await db.batch((batch) {
        batch.insertAll(db.varietyTranslationsTable, [
          VarietyTranslationsTableCompanion.insert(
            varietyId: lapinsId,
            languageCode: 'es',
            description: const Value(
              'Variedad autofértil de enorme productividad. Fruto grande, firme y resistente a la partidura por lluvia.',
            ),
            skinColorDescription: const Value('Rojo oscuro purpúreo'),
          ),
          VarietyTranslationsTableCompanion.insert(
            varietyId: lapinsId,
            languageCode: 'en',
            description: const Value(
              'Self-fertile variety with high yields. Large, firm fruit with high resistance to rain cracking.',
            ),
            skinColorDescription: const Value('Dark purple red'),
          ),
        ]);

        batch.insertAll(db.harvestWindowsTable, [
          HarvestWindowsTableCompanion.insert(
            varietyId: lapinsId,
            startWeek: 50,
            endWeek: 52,
            hemisphere: 1,
            country: const Value('Chile'),
            regionName: const Value('Valle de Curicó y Maule'),
          ),
          HarvestWindowsTableCompanion.insert(
            varietyId: lapinsId,
            startWeek: 23,
            endWeek: 25,
            hemisphere: 2,
            country: const Value('España'),
            regionName: const Value('Zaragoza y Valle del Ebro'),
          ),
        ]);
      });

      // Variedad 1.3: Regina
      final reginaId = await db.into(db.varietiesTable).insert(
        VarietiesTableCompanion.insert(
          speciesId: cherryId,
          name: 'Regina',
          breederOrigin: const Value('Alemania (Jork)'),
          brixMin: const Value(19.0),
          brixMax: const Value(23.0),
          acidityLevel: const Value(8.5),
          caliberStandard: const Value('28-32mm'),
          hexColorSample: const Value('#3F0310'),
          imageUrl: const Value('https://images.unsplash.com/photo-1528825871115-3581a5387919?auto=format&fit=crop&w=400&q=80'),
          createdAt: now,
          updatedAt: now,
        ),
      );

      await db.batch((batch) {
        batch.insertAll(db.varietyTranslationsTable, [
          VarietyTranslationsTableCompanion.insert(
            varietyId: reginaId,
            languageCode: 'es',
            description: const Value(
              'Variedad tardía de excelente calidad poscosecha para largos viajes marítimos. Pedúnculo largo y firme.',
            ),
            skinColorDescription: const Value('Rojo caoba muy oscuro'),
          ),
          VarietyTranslationsTableCompanion.insert(
            varietyId: reginaId,
            languageCode: 'en',
            description: const Value(
              'Late-season variety outstanding for prolonged ocean shipping. Long, firm stem.',
            ),
            skinColorDescription: const Value('Very dark mahogany'),
          ),
        ]);

        batch.insertAll(db.harvestWindowsTable, [
          HarvestWindowsTableCompanion.insert(
            varietyId: reginaId,
            startWeek: 52,
            endWeek: 2,
            hemisphere: 1,
            country: const Value('Chile'),
            regionName: const Value('Región de Los Lagos (Osorno)'),
          ),
          HarvestWindowsTableCompanion.insert(
            varietyId: reginaId,
            startWeek: 25,
            endWeek: 28,
            hemisphere: 2,
            country: const Value('España'),
            regionName: const Value('Lleida y El Bierzo'),
          ),
        ]);
      });

      // ──────────────────────────────────────────────
      // 2. ESPECIE: MANZANA
      // ──────────────────────────────────────────────
      final appleId = await db.into(db.speciesTable).insert(
        SpeciesTableCompanion.insert(
          scientificName: const Value('Malus domestica'),
          iconName: const Value('apple'),
          createdAt: now,
          updatedAt: now,
        ),
      );

      await db.batch((batch) {
        batch.insertAll(db.speciesTranslationsTable, [
          SpeciesTranslationsTableCompanion.insert(
            speciesId: appleId,
            languageCode: 'es',
            commonName: 'Manzana',
            description: const Value(
              'Fruta pomácea de gran versatilidad agronómica y prolongada capacidad de almacenaje.',
            ),
          ),
          SpeciesTranslationsTableCompanion.insert(
            speciesId: appleId,
            languageCode: 'en',
            commonName: 'Apple',
            description: const Value(
              'Pome fruit known for versatile cultivation and extended cold storage capability.',
            ),
          ),
        ]);
      });

      // Variedad 2.1: Royal Gala
      final galaId = await db.into(db.varietiesTable).insert(
        VarietiesTableCompanion.insert(
          speciesId: appleId,
          name: 'Royal Gala',
          breederOrigin: const Value('Nueva Zelanda'),
          brixMin: const Value(12.0),
          brixMax: const Value(15.0),
          acidityLevel: const Value(4.5),
          caliberStandard: const Value('75-80mm'),
          hexColorSample: const Value('#DE3831'),
          imageUrl: const Value('https://images.unsplash.com/photo-1560806887-1e4cd0b6cbd6?auto=format&fit=crop&w=400&q=80'),
          createdAt: now,
          updatedAt: now,
        ),
      );

      await db.batch((batch) {
        batch.insertAll(db.varietyTranslationsTable, [
          VarietyTranslationsTableCompanion.insert(
            varietyId: galaId,
            languageCode: 'es',
            description: const Value(
              'Manzana bicolor dulce y aromática. Pulpa densa, muy jugosa y crujiente al morder.',
            ),
            skinColorDescription: const Value('Estrías rojas sobre fondo amarillo'),
          ),
          VarietyTranslationsTableCompanion.insert(
            varietyId: galaId,
            languageCode: 'en',
            description: const Value(
              'Sweet and aromatic bi-colored apple. Dense, highly juicy and crisp texture.',
            ),
            skinColorDescription: const Value('Red stripes over yellow background'),
          ),
        ]);

        batch.insertAll(db.harvestWindowsTable, [
          HarvestWindowsTableCompanion.insert(
            varietyId: galaId,
            startWeek: 6,
            endWeek: 9,
            hemisphere: 1,
            country: const Value('Chile'),
            regionName: const Value('Valle del Maule'),
          ),
          HarvestWindowsTableCompanion.insert(
            varietyId: galaId,
            startWeek: 32,
            endWeek: 35,
            hemisphere: 2,
            country: const Value('España'),
            regionName: const Value('Girona (Cataluña)'),
          ),
        ]);
      });

      // Variedad 2.2: Cripps Pink (Pink Lady)
      final pinkLadyId = await db.into(db.varietiesTable).insert(
        VarietiesTableCompanion.insert(
          speciesId: appleId,
          name: 'Cripps Pink (Pink Lady)',
          breederOrigin: const Value('Australia'),
          brixMin: const Value(13.5),
          brixMax: const Value(16.0),
          acidityLevel: const Value(6.0),
          caliberStandard: const Value('70-80mm'),
          hexColorSample: const Value('#E86D82'),
          imageUrl: const Value('https://images.unsplash.com/photo-1619546813926-a78fa6372cd2?auto=format&fit=crop&w=400&q=80'),
          createdAt: now,
          updatedAt: now,
        ),
      );

      await db.batch((batch) {
        batch.insertAll(db.varietyTranslationsTable, [
          VarietyTranslationsTableCompanion.insert(
            varietyId: pinkLadyId,
            languageCode: 'es',
            description: const Value(
              'Distinguida por su rubor rosado sobre piel verde-amarilla. Gran balance azúcar-acidez.',
            ),
            skinColorDescription: const Value('Rosa intenso / ruborizado'),
          ),
          VarietyTranslationsTableCompanion.insert(
            varietyId: pinkLadyId,
            languageCode: 'en',
            description: const Value(
              'Known for its distinct pink blush over green-yellow skin. Outstanding sugar-acid balance.',
            ),
            skinColorDescription: const Value('Deep pink blush'),
          ),
        ]);

        batch.insertAll(db.harvestWindowsTable, [
          HarvestWindowsTableCompanion.insert(
            varietyId: pinkLadyId,
            startWeek: 15,
            endWeek: 18,
            hemisphere: 1,
            country: const Value('Chile'),
            regionName: const Value('Región de O\'Higgins'),
          ),
          HarvestWindowsTableCompanion.insert(
            varietyId: pinkLadyId,
            startWeek: 43,
            endWeek: 46,
            hemisphere: 2,
            country: const Value('España'),
            regionName: const Value('Lleida (Cataluña)'),
          ),
        ]);
      });

      // ──────────────────────────────────────────────
      // 3. ESPECIE: UVA DE MESA
      // ──────────────────────────────────────────────
      final grapeId = await db.into(db.speciesTable).insert(
        SpeciesTableCompanion.insert(
          scientificName: const Value('Vitis vinifera'),
          iconName: const Value('grape'),
          createdAt: now,
          updatedAt: now,
        ),
      );

      await db.batch((batch) {
        batch.insertAll(db.speciesTranslationsTable, [
          SpeciesTranslationsTableCompanion.insert(
            speciesId: grapeId,
            languageCode: 'es',
            commonName: 'Uva de Mesa',
            description: const Value(
              'Baya agrupada en racimos carnosos, altamente seleccionada por crocancia y ausencia de semillas.',
            ),
          ),
          SpeciesTranslationsTableCompanion.insert(
            speciesId: grapeId,
            languageCode: 'en',
            commonName: 'Table Grape',
            description: const Value(
              'Clustered berries bred specifically for crunchiness and seedlessness.',
            ),
          ),
        ]);
      });

      // Variedad 3.1: Crimson Seedless
      final crimsonId = await db.into(db.varietiesTable).insert(
        VarietiesTableCompanion.insert(
          speciesId: grapeId,
          name: 'Crimson Seedless',
          breederOrigin: const Value('EE.UU. (USDA Fresno)'),
          brixMin: const Value(18.0),
          brixMax: const Value(21.0),
          acidityLevel: const Value(5.0),
          caliberStandard: const Value('18-22mm'),
          hexColorSample: const Value('#A32842'),
          imageUrl: const Value('https://images.unsplash.com/photo-1537640538966-79f369143f8f?auto=format&fit=crop&w=400&q=80'),
          createdAt: now,
          updatedAt: now,
        ),
      );

      await db.batch((batch) {
        batch.insertAll(db.varietyTranslationsTable, [
          VarietyTranslationsTableCompanion.insert(
            varietyId: crimsonId,
            languageCode: 'es',
            description: const Value(
              'Uva roja apirena tardía. Bayas elípticas de pulpa crujiente y excelente tenacidad de pedicelo.',
            ),
            skinColorDescription: const Value('Rojo carmesí brillante'),
          ),
          VarietyTranslationsTableCompanion.insert(
            varietyId: crimsonId,
            languageCode: 'en',
            description: const Value(
              'Late season seedless red grape. Elongated berries with crunchy flesh and strong pedicel attachment.',
            ),
            skinColorDescription: const Value('Bright crimson red'),
          ),
        ]);

        batch.insertAll(db.harvestWindowsTable, [
          HarvestWindowsTableCompanion.insert(
            varietyId: crimsonId,
            startWeek: 8,
            endWeek: 13,
            hemisphere: 1,
            country: const Value('Chile'),
            regionName: const Value('Valle de Aconcagua'),
          ),
          HarvestWindowsTableCompanion.insert(
            varietyId: crimsonId,
            startWeek: 44,
            endWeek: 50,
            hemisphere: 1,
            country: const Value('Perú'),
            regionName: const Value('Valle de Ica'),
          ),
        ]);
      });

      // ──────────────────────────────────────────────
      // 4. ESPECIE: ARÁNDANO
      // ──────────────────────────────────────────────
      final blueberryId = await db.into(db.speciesTable).insert(
        SpeciesTableCompanion.insert(
          scientificName: const Value('Vaccinium corymbosum'),
          iconName: const Value('blueberry'),
          createdAt: now,
          updatedAt: now,
        ),
      );

      await db.batch((batch) {
        batch.insertAll(db.speciesTranslationsTable, [
          SpeciesTranslationsTableCompanion.insert(
            speciesId: blueberryId,
            languageCode: 'es',
            commonName: 'Arándano',
            description: const Value(
              'Baya azul oscura de alto contenido antioxidante, demanda global constante.',
            ),
          ),
          SpeciesTranslationsTableCompanion.insert(
            speciesId: blueberryId,
            languageCode: 'en',
            commonName: 'Blueberry',
            description: const Value(
              'Dark blue antioxidant-rich superfruit with sustained global market demand.',
            ),
          ),
        ]);
      });

      // Variedad 4.1: Duke
      final dukeId = await db.into(db.varietiesTable).insert(
        VarietiesTableCompanion.insert(
          speciesId: blueberryId,
          name: 'Duke',
          breederOrigin: const Value('EE.UU. (USDA Beltsville)'),
          brixMin: const Value(12.0),
          brixMax: const Value(14.5),
          acidityLevel: const Value(6.5),
          caliberStandard: const Value('16-20mm'),
          hexColorSample: const Value('#2B3A67'),
          imageUrl: const Value('https://images.unsplash.com/photo-1498557850523-fd3d118b962e?auto=format&fit=crop&w=400&q=80'),
          createdAt: now,
          updatedAt: now,
        ),
      );

      await db.batch((batch) {
        batch.insertAll(db.varietyTranslationsTable, [
          VarietyTranslationsTableCompanion.insert(
            varietyId: dukeId,
            languageCode: 'es',
            description: const Value(
              'Variedad estándar temprana de arándano alto. Frutos de calibre uniforme, pruina clara y cicatriz pequeña.',
            ),
            skinColorDescription: const Value('Azul claro con abundante pruina'),
          ),
          VarietyTranslationsTableCompanion.insert(
            varietyId: dukeId,
            languageCode: 'en',
            description: const Value(
              'Standard early highbush blueberry. Uniform berry size, light blue bloom and small dry picking scar.',
            ),
            skinColorDescription: const Value('Light blue with heavy wax bloom'),
          ),
        ]);

        batch.insertAll(db.harvestWindowsTable, [
          HarvestWindowsTableCompanion.insert(
            varietyId: dukeId,
            startWeek: 46,
            endWeek: 49,
            hemisphere: 1,
            country: const Value('Chile'),
            regionName: const Value('Centro-Sur (Ñuble y Biobío)'),
          ),
          HarvestWindowsTableCompanion.insert(
            varietyId: dukeId,
            startWeek: 32,
            endWeek: 40,
            hemisphere: 1,
            country: const Value('Perú'),
            regionName: const Value('La Libertad (Trujillo y Chao)'),
          ),
        ]);
      });
    });
  }
}
