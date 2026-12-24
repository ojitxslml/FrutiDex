import '../../core/constants/country_data.dart';
import 'package:equatable/equatable.dart';

class HarvestWindowModel extends Equatable {
  final int id;
  final int varietyId;
  final int startWeek;
  final int endWeek;
  final int hemisphere;
  final String country;
  final String? regionName;

  const HarvestWindowModel({
    required this.id,
    required this.varietyId,
    required this.startWeek,
    required this.endWeek,
    required this.hemisphere,
    this.country = 'Chile',
    this.regionName,
  });

  String get hemisphereName => hemisphere == 1 ? 'Hemisferio Sur' : 'Hemisferio Norte';

  static int weekToMonthInt(int week) {
    if (week <= 4) return 1;
    if (week <= 8) return 2;
    if (week <= 13) return 3;
    if (week <= 17) return 4;
    if (week <= 21) return 5;
    if (week <= 26) return 6;
    if (week <= 30) return 7;
    if (week <= 35) return 8;
    if (week <= 39) return 9;
    if (week <= 44) return 10;
    if (week <= 48) return 11;
    return 12;
  }

  String get startMonth => weekToMonth(startWeek);
  String get endMonth => weekToMonth(endWeek);

  String get formattedMonths => getFormattedMonths('es');

  String getFormattedMonths(String lang) {
    final startM = weekToMonthInt(startWeek);
    final endM = weekToMonthInt(endWeek);
    const esMonths = [
      '', 'Enero', 'Febrero', 'Marzo', 'Abril', 'Mayo', 'Junio',
      'Julio', 'Agosto', 'Septiembre', 'Octubre', 'Noviembre', 'Diciembre'
    ];
    const enMonths = [
      '', 'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    final isEn = lang.toLowerCase().startsWith('en');
    final startName = isEn ? enMonths[startM] : esMonths[startM];
    final endName = isEn ? enMonths[endM] : esMonths[endM];

    if (startM == endM) {
      return isEn ? 'Throughout $startName' : 'Durante $startName';
    }
    return isEn ? 'From $startName to $endName' : 'De $startName a $endName';
  }

  String get countryCode {
    final normalized = country.trim().toLowerCase();
    const aliases = {'ee.uu.': 'US', 'usa': 'US', 'peru': 'PE'};
    for (final entry in CountryInfo.supportedCountries) {
      if ([entry.nameEs, entry.nameEn, entry.code].any((name) => name.toLowerCase() == normalized)) {
        return entry.code;
      }
    }
    return aliases[normalized] ?? '';
  }

  String getLocalizedCountry(String lang) {
    final normalized = country.trim().toLowerCase();
    for (final entry in CountryInfo.supportedCountries) {
      if ([entry.nameEs, entry.nameEn, entry.code]
          .any((name) => name.toLowerCase() == normalized)) {
        return entry.getName(lang);
      }
    }
    return country;
  }

  static String weekToMonth(int week) {
    if (week <= 4) return 'Enero';
    if (week <= 8) return 'Febrero';
    if (week <= 13) return 'Marzo';
    if (week <= 17) return 'Abril';
    if (week <= 21) return 'Mayo';
    if (week <= 26) return 'Junio';
    if (week <= 30) return 'Julio';
    if (week <= 35) return 'Agosto';
    if (week <= 39) return 'Septiembre';
    if (week <= 44) return 'Octubre';
    if (week <= 48) return 'Noviembre';
    return 'Diciembre';
  }

  @override
  List<Object?> get props => [
        id,
        varietyId,
        startWeek,
        endWeek,
        hemisphere,
        country,
        regionName,
      ];
}
