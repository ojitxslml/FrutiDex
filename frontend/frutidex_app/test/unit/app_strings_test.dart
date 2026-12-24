import 'package:flutter_test/flutter_test.dart';
import 'package:frutidex_app/core/localization/app_strings.dart';

void main() {
  group('AppStrings Bilingual Localization Tests', () {
    test('Navigation bar strings return correct values in ES and EN', () {
      expect(AppStrings.catalog('es'), 'Catálogo');
      expect(AppStrings.catalog('en'), 'Catalog');

      expect(AppStrings.harvest('es'), 'Cosecha');
      expect(AppStrings.harvest('en'), 'Harvest');

      expect(AppStrings.favorites('es'), 'Favoritos');
      expect(AppStrings.favorites('en'), 'Favorites');
    });

    test('Catalog screen search hints and headers', () {
      expect(AppStrings.searchCatalogHint('es'), contains('Buscar'));
      expect(AppStrings.searchCatalogHint('en'), contains('Search'));

      expect(AppStrings.commercialFruitSpecies('es'), 'Especies de Fruta Comercial');
      expect(AppStrings.commercialFruitSpecies('en'), 'Commercial Fruit Species');

      expect(AppStrings.speciesCount('es', 24), '24 especies');
      expect(AppStrings.speciesCount('en', 24), '24 species');

      expect(AppStrings.varietiesCount('es', 66), '66 Variedades');
      expect(AppStrings.varietiesCount('en', 66), '66 Varieties');
    });

    test('Variety technical sheet labels and parameter gauges', () {
      expect(AppStrings.agronomicParameters('es'), 'Parámetros Agronómicos');
      expect(AppStrings.agronomicParameters('en'), 'Agronomic Parameters');

      expect(AppStrings.solubleSolids('es'), 'Sólidos Solubles');
      expect(AppStrings.solubleSolids('en'), 'Soluble Solids');

      expect(AppStrings.standardCaliber('es'), 'Calibre Estándar');
      expect(AppStrings.standardCaliber('en'), 'Standard Caliber');

      expect(AppStrings.titratableAcidity('es'), 'Acidez Titulable');
      expect(AppStrings.titratableAcidity('en'), 'Titratable Acidity');

      expect(AppStrings.descriptionAndAgronomy('es'), 'Descripción y Manejo');
      expect(AppStrings.descriptionAndAgronomy('en'), 'Description & Agronomy');
    });

    test('Harvest calendar country and week tag formatting', () {
      expect(AppStrings.weekTag('es', 44, 48), 'Sem 44-48');
      expect(AppStrings.weekTag('en', 44, 48), 'Wk 44-48');

      expect(AppStrings.calibratedForCountry('es', 'Chile'), contains('Mostrando variedades'));
      expect(AppStrings.calibratedForCountry('en', 'Chile'), contains('Showing varieties'));
    });

    test('Case-insensitive language codes are handled gracefully', () {
      expect(AppStrings.catalog('EN'), 'Catalog');
      expect(AppStrings.catalog('en-US'), 'Catalog');
      expect(AppStrings.catalog('ES'), 'Catálogo');
      expect(AppStrings.catalog('es-CL'), 'Catálogo');
    });

    test('localizeOrigin translates breeder origins into English and preserves Spanish', () {
      expect(AppStrings.localizeOrigin('Nueva Zelanda', 'en'), 'New Zealand');
      expect(AppStrings.localizeOrigin('EE.UU. (UC Davis)', 'en'), 'USA (UC Davis)');
      expect(AppStrings.localizeOrigin('Japón (Aomori)', 'en'), 'Japan (Aomori)');
      expect(AppStrings.localizeOrigin('Alemania (Jork)', 'en'), 'Germany (Jork)');
      expect(AppStrings.localizeOrigin('Nueva Zelanda', 'es'), 'Nueva Zelanda');
    });
  });
}
