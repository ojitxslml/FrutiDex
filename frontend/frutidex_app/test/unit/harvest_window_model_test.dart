import 'package:flutter_test/flutter_test.dart';
import 'package:frutidex_app/domain/models/harvest_window_model.dart';

void main() {
  group('HarvestWindowModel Unit Tests', () {
    test('Maps calendar weeks to correct months accurately', () {
      expect(HarvestWindowModel.weekToMonth(2), 'Enero');
      expect(HarvestWindowModel.weekToMonth(6), 'Febrero');
      expect(HarvestWindowModel.weekToMonth(11), 'Marzo');
      expect(HarvestWindowModel.weekToMonth(15), 'Abril');
      expect(HarvestWindowModel.weekToMonth(20), 'Mayo');
      expect(HarvestWindowModel.weekToMonth(25), 'Junio');
      expect(HarvestWindowModel.weekToMonth(28), 'Julio');
      expect(HarvestWindowModel.weekToMonth(33), 'Agosto');
      expect(HarvestWindowModel.weekToMonth(37), 'Septiembre');
      expect(HarvestWindowModel.weekToMonth(42), 'Octubre');
      expect(HarvestWindowModel.weekToMonth(46), 'Noviembre');
      expect(HarvestWindowModel.weekToMonth(51), 'Diciembre');
    });

    test('Bilingual formatted months for single and multi-month windows', () {
      const singleMonthWindow = HarvestWindowModel(
        id: 1,
        varietyId: 10,
        startWeek: 45,
        endWeek: 47,
        hemisphere: 1,
        country: 'Chile',
      );

      expect(singleMonthWindow.getFormattedMonths('es'), 'Durante Noviembre');
      expect(singleMonthWindow.getFormattedMonths('en'), 'Throughout November');

      const multiMonthWindow = HarvestWindowModel(
        id: 2,
        varietyId: 10,
        startWeek: 4,
        endWeek: 9,
        hemisphere: 1,
        country: 'Chile',
      );

      expect(multiMonthWindow.getFormattedMonths('es'), 'De Enero a Marzo');
      expect(multiMonthWindow.getFormattedMonths('en'), 'From January to March');
    });

    test('Country flags resolution for key agricultural nations', () {
      const cl = HarvestWindowModel(id: 1, varietyId: 1, startWeek: 1, endWeek: 4, hemisphere: 1, country: 'Chile');
      expect(cl.countryFlag, '🇨🇱');

      const es = HarvestWindowModel(id: 2, varietyId: 1, startWeek: 1, endWeek: 4, hemisphere: 2, country: 'España');
      expect(es.countryFlag, '🇪🇸');

      const pe = HarvestWindowModel(id: 3, varietyId: 1, startWeek: 1, endWeek: 4, hemisphere: 1, country: 'Perú');
      expect(pe.countryFlag, '🇵🇪');

      const ar = HarvestWindowModel(id: 4, varietyId: 1, startWeek: 1, endWeek: 4, hemisphere: 1, country: 'Argentina');
      expect(ar.countryFlag, '🇦🇷');

      const us = HarvestWindowModel(id: 5, varietyId: 1, startWeek: 1, endWeek: 4, hemisphere: 2, country: 'Estados Unidos');
      expect(us.countryFlag, '🇺🇸');
    });

    test('Hemisphere naming resolution', () {
      const south = HarvestWindowModel(id: 1, varietyId: 1, startWeek: 44, endWeek: 48, hemisphere: 1, country: 'Chile');
      expect(south.hemisphereName, 'Hemisferio Sur');

      const north = HarvestWindowModel(id: 2, varietyId: 1, startWeek: 20, endWeek: 24, hemisphere: 2, country: 'España');
      expect(north.hemisphereName, 'Hemisferio Norte');
    });

    test('Value equality works via Equatable', () {
      const w1 = HarvestWindowModel(id: 1, varietyId: 10, startWeek: 44, endWeek: 48, hemisphere: 1, country: 'Chile');
      const w2 = HarvestWindowModel(id: 1, varietyId: 10, startWeek: 44, endWeek: 48, hemisphere: 1, country: 'Chile');
      const w3 = HarvestWindowModel(id: 2, varietyId: 10, startWeek: 44, endWeek: 48, hemisphere: 1, country: 'Chile');

      expect(w1, equals(w2));
      expect(w1, isNot(equals(w3)));
    });
  });
}

