import 'package:equatable/equatable.dart';

class HarvestWindowModel extends Equatable {
  final int id;
  final int varietyId;
  final int startWeek;
  final int endWeek;
  final int hemisphere; // 1 = South, 2 = North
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

  String get startMonth => weekToMonth(startWeek);
  String get endMonth => weekToMonth(endWeek);

  String get formattedMonths {
    if (startMonth == endMonth) {
      return 'Durante $startMonth';
    }
    return 'De $startMonth a $endMonth';
  }

  String get countryFlag {
    switch (country.toLowerCase()) {
      case 'chile':
        return '🇨🇱';
      case 'españa':
      case 'spain':
        return '🇪🇸';
      case 'perú':
      case 'peru':
        return '🇵🇪';
      case 'argentina':
        return '🇦🇷';
      case 'estados unidos':
      case 'ee.uu.':
      case 'usa':
        return '🇺🇸';
      default:
        return '🌍';
    }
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
