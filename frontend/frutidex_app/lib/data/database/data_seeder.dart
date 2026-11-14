import 'package:drift/drift.dart';
import 'app_database.dart';

class DataSeeder {
  final AppDatabase db;

  DataSeeder(this.db);

  Future<void> seedIfEmpty({bool force = false}) async {
    final hasData = await db.speciesDao.hasData();
    
    // Si ya tiene datos, verificar si tiene el catálogo global (con Argentina o Palta)
    if (hasData && !force) {
      final argentinaCount = await db.customSelect(
        'SELECT COUNT(*) AS c FROM harvest_windows WHERE country = ?',
        variables: [Variable.withString('Argentina')],
      ).getSingle();

      if (argentinaCount.read<int>('c') > 0) {
        return; // Ya tiene el catálogo global completo
      }
    }

    final now = DateTime.now();

    await db.transaction(() async {
      // Si estamos actualizando, limpiamos las tablas del catálogo respetando las foreign keys
      if (hasData) {
        await db.delete(db.harvestWindowsTable).go();
        await db.delete(db.varietyTranslationsTable).go();
        await db.delete(db.varietiesTable).go();
        await db.delete(db.speciesTranslationsTable).go();
        await db.delete(db.speciesTable).go();
      }

      // ──────────────────────────────────────────────
      // 1. ESPECIE: CEREZA (Prunus avium)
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

      // 1.1 Santina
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
          imageUrl: const Value('https://images.unsplash.com/photo-1528825871115-3581a5387919?auto=format&fit=crop&w=600&q=80'),
          createdAt: now,
          updatedAt: now,
        ),
      );

      await db.batch((batch) {
        batch.insertAll(db.varietyTranslationsTable, [
          VarietyTranslationsTableCompanion.insert(
            varietyId: santinaId,
            languageCode: 'es',
            description: const Value('Variedad temprana muy codiciada para los envíos aéreos iniciales. Pulpa firme y sabor suave.'),
            skinColorDescription: const Value('Rojo caoba brillante'),
          ),
          VarietyTranslationsTableCompanion.insert(
            varietyId: santinaId,
            languageCode: 'en',
            description: const Value('Early variety highly coveted for opening air-freight markets. Firm flesh and mild flavor.'),
            skinColorDescription: const Value('Bright mahogany red'),
          ),
        ]);

        batch.insertAll(db.harvestWindowsTable, [
          HarvestWindowsTableCompanion.insert(
            varietyId: santinaId,
            startWeek: 47,
            endWeek: 49,
            hemisphere: 1,
            country: const Value('Chile'),
            regionName: const Value('Valle Central (O\'Higgins y Maule)'),
          ),
          HarvestWindowsTableCompanion.insert(
            varietyId: santinaId,
            startWeek: 20,
            endWeek: 22,
            hemisphere: 2,
            country: const Value('España'),
            regionName: const Value('Valle del Jerte (Extremadura)'),
          ),
          HarvestWindowsTableCompanion.insert(
            varietyId: santinaId,
            startWeek: 48,
            endWeek: 50,
            hemisphere: 1,
            country: const Value('Argentina'),
            regionName: const Value('Mendoza y Valle de Uco'),
          ),
        ]);
      });

      // 1.2 Lapins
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
          imageUrl: const Value('https://images.unsplash.com/photo-1559181567-c3190ca9959b?auto=format&fit=crop&w=600&q=80'),
          createdAt: now,
          updatedAt: now,
        ),
      );

      await db.batch((batch) {
        batch.insertAll(db.varietyTranslationsTable, [
          VarietyTranslationsTableCompanion.insert(
            varietyId: lapinsId,
            languageCode: 'es',
            description: const Value('Variedad autofértil de enorme productividad. Fruto grande, firme y resistente a la partidura por lluvia.'),
            skinColorDescription: const Value('Rojo oscuro purpúreo'),
          ),
          VarietyTranslationsTableCompanion.insert(
            varietyId: lapinsId,
            languageCode: 'en',
            description: const Value('Self-fertile variety with high yields. Large, firm fruit with high resistance to rain cracking.'),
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
          HarvestWindowsTableCompanion.insert(
            varietyId: lapinsId,
            startWeek: 51,
            endWeek: 1,
            hemisphere: 1,
            country: const Value('Argentina'),
            regionName: const Value('Valle de Uco y Neuquén'),
          ),
          HarvestWindowsTableCompanion.insert(
            varietyId: lapinsId,
            startWeek: 25,
            endWeek: 28,
            hemisphere: 2,
            country: const Value('Estados Unidos'),
            regionName: const Value('Yakima Valley (Washington)'),
          ),
        ]);
      });

      // 1.3 Regina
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
          imageUrl: const Value('https://images.unsplash.com/photo-1528825871115-3581a5387919?auto=format&fit=crop&w=600&q=80'),
          createdAt: now,
          updatedAt: now,
        ),
      );

      await db.batch((batch) {
        batch.insertAll(db.varietyTranslationsTable, [
          VarietyTranslationsTableCompanion.insert(
            varietyId: reginaId,
            languageCode: 'es',
            description: const Value('Variedad tardía de excelente calidad poscosecha para largos viajes marítimos. Pedúnculo largo y firme.'),
            skinColorDescription: const Value('Rojo caoba muy oscuro'),
          ),
          VarietyTranslationsTableCompanion.insert(
            varietyId: reginaId,
            languageCode: 'en',
            description: const Value('Late-season variety outstanding for prolonged ocean shipping. Long, firm stem.'),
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
          HarvestWindowsTableCompanion.insert(
            varietyId: reginaId,
            startWeek: 27,
            endWeek: 30,
            hemisphere: 2,
            country: const Value('Estados Unidos'),
            regionName: const Value('Hood River (Oregon) y Wenatchee (WA)'),
          ),
        ]);
      });

      // 1.4 Bing
      final bingId = await db.into(db.varietiesTable).insert(
        VarietiesTableCompanion.insert(
          speciesId: cherryId,
          name: 'Bing',
          breederOrigin: const Value('EE.UU. (Oregon)'),
          brixMin: const Value(18.0),
          brixMax: const Value(22.0),
          acidityLevel: const Value(7.8),
          caliberStandard: const Value('26-30mm'),
          hexColorSample: const Value('#460010'),
          imageUrl: const Value('https://images.unsplash.com/photo-1559181567-c3190ca9959b?auto=format&fit=crop&w=600&q=80'),
          createdAt: now,
          updatedAt: now,
        ),
      );

      await db.batch((batch) {
        batch.insertAll(db.varietyTranslationsTable, [
          VarietyTranslationsTableCompanion.insert(
            varietyId: bingId,
            languageCode: 'es',
            description: const Value('El clásico histórico de cerezas de exportación. Pulpa firme, crocante y muy dulce.'),
            skinColorDescription: const Value('Granate oscuro a negro'),
          ),
          VarietyTranslationsTableCompanion.insert(
            varietyId: bingId,
            languageCode: 'en',
            description: const Value('The historic benchmark for sweet cherries. Extremely firm, crunchy, and richly sweet.'),
            skinColorDescription: const Value('Dark garnet to near black'),
          ),
        ]);

        batch.insertAll(db.harvestWindowsTable, [
          HarvestWindowsTableCompanion.insert(
            varietyId: bingId,
            startWeek: 23,
            endWeek: 26,
            hemisphere: 2,
            country: const Value('Estados Unidos'),
            regionName: const Value('San Joaquin Valley CA y Yakima WA'),
          ),
          HarvestWindowsTableCompanion.insert(
            varietyId: bingId,
            startWeek: 49,
            endWeek: 51,
            hemisphere: 1,
            country: const Value('Chile'),
            regionName: const Value('Rancagua y O\'Higgins'),
          ),
          HarvestWindowsTableCompanion.insert(
            varietyId: bingId,
            startWeek: 49,
            endWeek: 52,
            hemisphere: 1,
            country: const Value('Argentina'),
            regionName: const Value('Mendoza y Alto Valle'),
          ),
        ]);
      });

      // ──────────────────────────────────────────────
      // 2. ESPECIE: MANZANA (Malus domestica)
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
            description: const Value('Fruta pomácea de gran versatilidad agronómica y prolongada capacidad de almacenaje.'),
          ),
          SpeciesTranslationsTableCompanion.insert(
            speciesId: appleId,
            languageCode: 'en',
            commonName: 'Apple',
            description: const Value('Pome fruit known for versatile cultivation and extended cold storage capability.'),
          ),
        ]);
      });

      // 2.1 Royal Gala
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
          imageUrl: const Value('https://images.unsplash.com/photo-1560806887-1e4cd0b6cbd6?auto=format&fit=crop&w=600&q=80'),
          createdAt: now,
          updatedAt: now,
        ),
      );

      await db.batch((batch) {
        batch.insertAll(db.varietyTranslationsTable, [
          VarietyTranslationsTableCompanion.insert(
            varietyId: galaId,
            languageCode: 'es',
            description: const Value('Manzana bicolor dulce y aromática. Pulpa densa, muy jugosa y crujiente al morder.'),
            skinColorDescription: const Value('Estrías rojas sobre fondo amarillo'),
          ),
          VarietyTranslationsTableCompanion.insert(
            varietyId: galaId,
            languageCode: 'en',
            description: const Value('Sweet and aromatic bi-colored apple. Dense, highly juicy and crisp texture.'),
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
          HarvestWindowsTableCompanion.insert(
            varietyId: galaId,
            startWeek: 4,
            endWeek: 8,
            hemisphere: 1,
            country: const Value('Argentina'),
            regionName: const Value('Alto Valle de Río Negro'),
          ),
          HarvestWindowsTableCompanion.insert(
            varietyId: galaId,
            startWeek: 33,
            endWeek: 37,
            hemisphere: 2,
            country: const Value('Estados Unidos'),
            regionName: const Value('Wenatchee y Yakima (WA)'),
          ),
        ]);
      });

      // 2.2 Pink Lady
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
          imageUrl: const Value('https://images.unsplash.com/photo-1619546813926-a78fa6372cd2?auto=format&fit=crop&w=600&q=80'),
          createdAt: now,
          updatedAt: now,
        ),
      );

      await db.batch((batch) {
        batch.insertAll(db.varietyTranslationsTable, [
          VarietyTranslationsTableCompanion.insert(
            varietyId: pinkLadyId,
            languageCode: 'es',
            description: const Value('Distinguida por su rubor rosado sobre piel verde-amarilla. Gran balance azúcar-acidez.'),
            skinColorDescription: const Value('Rosa intenso / ruborizado'),
          ),
          VarietyTranslationsTableCompanion.insert(
            varietyId: pinkLadyId,
            languageCode: 'en',
            description: const Value('Known for its distinct pink blush over green-yellow skin. Outstanding sugar-acid balance.'),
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
            regionName: const Value('Región de O\'Higgins y Maule'),
          ),
          HarvestWindowsTableCompanion.insert(
            varietyId: pinkLadyId,
            startWeek: 43,
            endWeek: 46,
            hemisphere: 2,
            country: const Value('España'),
            regionName: const Value('Lleida (Cataluña)'),
          ),
          HarvestWindowsTableCompanion.insert(
            varietyId: pinkLadyId,
            startWeek: 14,
            endWeek: 17,
            hemisphere: 1,
            country: const Value('Argentina'),
            regionName: const Value('Río Negro y Neuquén'),
          ),
          HarvestWindowsTableCompanion.insert(
            varietyId: pinkLadyId,
            startWeek: 42,
            endWeek: 46,
            hemisphere: 2,
            country: const Value('Estados Unidos'),
            regionName: const Value('Columbia Basin (Washington)'),
          ),
        ]);
      });

      // ──────────────────────────────────────────────
      // 3. ESPECIE: UVA DE MESA (Vitis vinifera)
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
            description: const Value('Baya agrupada en racimos carnosos, altamente seleccionada por crocancia y ausencia de semillas.'),
          ),
          SpeciesTranslationsTableCompanion.insert(
            speciesId: grapeId,
            languageCode: 'en',
            commonName: 'Table Grape',
            description: const Value('Clustered berries bred specifically for crunchiness and seedlessness.'),
          ),
        ]);
      });

      // 3.1 Crimson Seedless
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
          imageUrl: const Value('https://images.unsplash.com/photo-1537640538966-79f369143f8f?auto=format&fit=crop&w=600&q=80'),
          createdAt: now,
          updatedAt: now,
        ),
      );

      await db.batch((batch) {
        batch.insertAll(db.varietyTranslationsTable, [
          VarietyTranslationsTableCompanion.insert(
            varietyId: crimsonId,
            languageCode: 'es',
            description: const Value('Uva roja apirena tardía. Bayas elípticas de pulpa crujiente y excelente tenacidad de pedicelo.'),
            skinColorDescription: const Value('Rojo carmesí brillante'),
          ),
          VarietyTranslationsTableCompanion.insert(
            varietyId: crimsonId,
            languageCode: 'en',
            description: const Value('Late season seedless red grape. Elongated berries with crunchy flesh and strong pedicel attachment.'),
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
          HarvestWindowsTableCompanion.insert(
            varietyId: crimsonId,
            startWeek: 35,
            endWeek: 41,
            hemisphere: 2,
            country: const Value('España'),
            regionName: const Value('Región de Murcia'),
          ),
          HarvestWindowsTableCompanion.insert(
            varietyId: crimsonId,
            startWeek: 34,
            endWeek: 42,
            hemisphere: 2,
            country: const Value('Estados Unidos'),
            regionName: const Value('San Joaquin Valley (California)'),
          ),
        ]);
      });

      // 3.2 Sweet Globe
      final sweetGlobeId = await db.into(db.varietiesTable).insert(
        VarietiesTableCompanion.insert(
          speciesId: grapeId,
          name: 'Sweet Globe',
          breederOrigin: const Value('EE.UU. (IFG)'),
          brixMin: const Value(18.0),
          brixMax: const Value(22.0),
          acidityLevel: const Value(4.5),
          caliberStandard: const Value('22-26mm'),
          hexColorSample: const Value('#8EB021'),
          imageUrl: const Value('https://images.unsplash.com/photo-1596363505729-4190a9506133?auto=format&fit=crop&w=600&q=80'),
          createdAt: now,
          updatedAt: now,
        ),
      );

      await db.batch((batch) {
        batch.insertAll(db.varietyTranslationsTable, [
          VarietyTranslationsTableCompanion.insert(
            varietyId: sweetGlobeId,
            languageCode: 'es',
            description: const Value('Uva blanca sin semilla de calibre jumbo. Textura extremadamente crocante y sabor muy refrescante.'),
            skinColorDescription: const Value('Verde claro brillante'),
          ),
          VarietyTranslationsTableCompanion.insert(
            varietyId: sweetGlobeId,
            languageCode: 'en',
            description: const Value('Jumbo seedless green grape. Exceptionally crunchy texture and highly refreshing flavor.'),
            skinColorDescription: const Value('Bright light green'),
          ),
        ]);

        batch.insertAll(db.harvestWindowsTable, [
          HarvestWindowsTableCompanion.insert(
            varietyId: sweetGlobeId,
            startWeek: 40,
            endWeek: 48,
            hemisphere: 1,
            country: const Value('Perú'),
            regionName: const Value('Piura e Ica'),
          ),
          HarvestWindowsTableCompanion.insert(
            varietyId: sweetGlobeId,
            startWeek: 5,
            endWeek: 10,
            hemisphere: 1,
            country: const Value('Chile'),
            regionName: const Value('Copiapó y San Felipe'),
          ),
          HarvestWindowsTableCompanion.insert(
            varietyId: sweetGlobeId,
            startWeek: 32,
            endWeek: 38,
            hemisphere: 2,
            country: const Value('España'),
            regionName: const Value('Alicante y Murcia'),
          ),
        ]);
      });

      // ──────────────────────────────────────────────
      // 4. ESPECIE: ARÁNDANO (Vaccinium corymbosum)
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
            description: const Value('Baya azul oscura de alto contenido antioxidante, demanda global constante.'),
          ),
          SpeciesTranslationsTableCompanion.insert(
            speciesId: blueberryId,
            languageCode: 'en',
            commonName: 'Blueberry',
            description: const Value('Dark blue antioxidant-rich superfruit with sustained global market demand.'),
          ),
        ]);
      });

      // 4.1 Duke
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
          imageUrl: const Value('https://images.unsplash.com/photo-1498557850523-fd3d118b962e?auto=format&fit=crop&w=600&q=80'),
          createdAt: now,
          updatedAt: now,
        ),
      );

      await db.batch((batch) {
        batch.insertAll(db.varietyTranslationsTable, [
          VarietyTranslationsTableCompanion.insert(
            varietyId: dukeId,
            languageCode: 'es',
            description: const Value('Variedad estándar temprana de arándano alto. Frutos de calibre uniforme, pruina clara y cicatriz pequeña.'),
            skinColorDescription: const Value('Azul claro con abundante pruina'),
          ),
          VarietyTranslationsTableCompanion.insert(
            varietyId: dukeId,
            languageCode: 'en',
            description: const Value('Standard early highbush blueberry. Uniform berry size, light blue bloom and small dry picking scar.'),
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
          HarvestWindowsTableCompanion.insert(
            varietyId: dukeId,
            startWeek: 18,
            endWeek: 23,
            hemisphere: 2,
            country: const Value('España'),
            regionName: const Value('Huelva (Andalucía)'),
          ),
          HarvestWindowsTableCompanion.insert(
            varietyId: dukeId,
            startWeek: 26,
            endWeek: 30,
            hemisphere: 2,
            country: const Value('Estados Unidos'),
            regionName: const Value('Willamette Valley (Oregon)'),
          ),
        ]);
      });

      // 4.2 Legacy
      final legacyId = await db.into(db.varietiesTable).insert(
        VarietiesTableCompanion.insert(
          speciesId: blueberryId,
          name: 'Legacy',
          breederOrigin: const Value('EE.UU. (USDA)'),
          brixMin: const Value(13.0),
          brixMax: const Value(16.0),
          acidityLevel: const Value(5.8),
          caliberStandard: const Value('16-19mm'),
          hexColorSample: const Value('#1F2D52'),
          imageUrl: const Value('https://images.unsplash.com/photo-1509223197845-458d87318791?auto=format&fit=crop&w=600&q=80'),
          createdAt: now,
          updatedAt: now,
        ),
      );

      await db.batch((batch) {
        batch.insertAll(db.varietyTranslationsTable, [
          VarietyTranslationsTableCompanion.insert(
            varietyId: legacyId,
            languageCode: 'es',
            description: const Value('Gran productividad y excepcional sabor dulce y aromático. Excelente firmeza de poscosecha.'),
            skinColorDescription: const Value('Azul medio con pruina persistente'),
          ),
          VarietyTranslationsTableCompanion.insert(
            varietyId: legacyId,
            languageCode: 'en',
            description: const Value('High yielding with exceptional sweet and aromatic flavor. Superior post-harvest firmness.'),
            skinColorDescription: const Value('Medium blue with persistent bloom'),
          ),
        ]);

        batch.insertAll(db.harvestWindowsTable, [
          HarvestWindowsTableCompanion.insert(
            varietyId: legacyId,
            startWeek: 50,
            endWeek: 2,
            hemisphere: 1,
            country: const Value('Chile'),
            regionName: const Value('Maule, Ñuble y La Araucanía'),
          ),
          HarvestWindowsTableCompanion.insert(
            varietyId: legacyId,
            startWeek: 40,
            endWeek: 46,
            hemisphere: 1,
            country: const Value('Argentina'),
            regionName: const Value('Concordia (Entre Ríos) y Tucumán'),
          ),
          HarvestWindowsTableCompanion.insert(
            varietyId: legacyId,
            startWeek: 28,
            endWeek: 32,
            hemisphere: 2,
            country: const Value('Estados Unidos'),
            regionName: const Value('Hammonton (New Jersey) y Michigan'),
          ),
        ]);
      });

      // ──────────────────────────────────────────────
      // 5. ESPECIE: PALTA / AGUACATE (Persea americana) - Conectado con FAO Crop ID 0020
      // ──────────────────────────────────────────────
      final avocadoId = await db.into(db.speciesTable).insert(
        SpeciesTableCompanion.insert(
          scientificName: const Value('Persea americana'),
          iconName: const Value('avocado'),
          createdAt: now,
          updatedAt: now,
        ),
      );

      await db.batch((batch) {
        batch.insertAll(db.speciesTranslationsTable, [
          SpeciesTranslationsTableCompanion.insert(
            speciesId: avocadoId,
            languageCode: 'es',
            commonName: 'Palta / Aguacate',
            description: const Value('Fruto oleaginoso subtropical con pulpa cremosa y grasas saludables monoinsaturadas.'),
          ),
          SpeciesTranslationsTableCompanion.insert(
            speciesId: avocadoId,
            languageCode: 'en',
            commonName: 'Avocado',
            description: const Value('Subtropical oil-rich fruit with creamy texture and healthy monounsaturated fats.'),
          ),
        ]);
      });

      // 5.1 Hass
      final hassId = await db.into(db.varietiesTable).insert(
        VarietiesTableCompanion.insert(
          speciesId: avocadoId,
          name: 'Hass',
          breederOrigin: const Value('EE.UU. (Rudolph Hass, California)'),
          brixMin: const Value(22.0),
          brixMax: const Value(28.0),
          acidityLevel: const Value(1.2),
          caliberStandard: const Value('Calibre 12-24 (170-260g)'),
          hexColorSample: const Value('#384E29'),
          imageUrl: const Value('https://images.unsplash.com/photo-1523049673857-eb18f1d7b578?auto=format&fit=crop&w=600&q=80'),
          createdAt: now,
          updatedAt: now,
        ),
      );

      await db.batch((batch) {
        batch.insertAll(db.varietyTranslationsTable, [
          VarietyTranslationsTableCompanion.insert(
            varietyId: hassId,
            languageCode: 'es',
            description: const Value('La variedad reina del comercio mundial. Piel rugosa que vira a negro al madurar. Pulpa untuosa de alto contenido de aceite.'),
            skinColorDescription: const Value('Verde oscuro rugoso que pasa a violáceo negro'),
          ),
          VarietyTranslationsTableCompanion.insert(
            varietyId: hassId,
            languageCode: 'en',
            description: const Value('The dominant commercial avocado worldwide. Pebbly skin that turns purple-black when ripe. Creamy high-oil flesh.'),
            skinColorDescription: const Value('Rough dark green turning to purplish black'),
          ),
        ]);

        batch.insertAll(db.harvestWindowsTable, [
          HarvestWindowsTableCompanion.insert(
            varietyId: hassId,
            startWeek: 32,
            endWeek: 48,
            hemisphere: 1,
            country: const Value('Chile'),
            regionName: const Value('Valle de Petorca y Quillota'),
          ),
          HarvestWindowsTableCompanion.insert(
            varietyId: hassId,
            startWeek: 16,
            endWeek: 34,
            hemisphere: 1,
            country: const Value('Perú'),
            regionName: const Value('La Libertad, Ica y Lima'),
          ),
          HarvestWindowsTableCompanion.insert(
            varietyId: hassId,
            startWeek: 48,
            endWeek: 16,
            hemisphere: 2,
            country: const Value('España'),
            regionName: const Value('La Axarquía (Málaga y Granada)'),
          ),
          HarvestWindowsTableCompanion.insert(
            varietyId: hassId,
            startWeek: 14,
            endWeek: 36,
            hemisphere: 2,
            country: const Value('Estados Unidos'),
            regionName: const Value('San Diego y Ventura (California)'),
          ),
        ]);
      });
    });
  }
}
