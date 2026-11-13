class CountryInfo {
  final String name;
  final String code;
  final String flag;
  final int defaultHemisphere; // 1 = South, 2 = North

  const CountryInfo({
    required this.name,
    required this.code,
    required this.flag,
    required this.defaultHemisphere,
  });

  static const List<CountryInfo> supportedCountries = [
    CountryInfo(name: 'Chile', code: 'CL', flag: '🇨🇱', defaultHemisphere: 1),
    CountryInfo(name: 'España', code: 'ES', flag: '🇪🇸', defaultHemisphere: 2),
    CountryInfo(name: 'Perú', code: 'PE', flag: '🇵🇪', defaultHemisphere: 1),
    CountryInfo(name: 'Argentina', code: 'AR', flag: '🇦🇷', defaultHemisphere: 1),
    CountryInfo(name: 'Estados Unidos', code: 'US', flag: '🇺🇸', defaultHemisphere: 2),
  ];

  static CountryInfo get defaultCountry => supportedCountries.first;

  static CountryInfo fromName(String name) {
    return supportedCountries.firstWhere(
      (c) => c.name.toLowerCase() == name.toLowerCase(),
      orElse: () => defaultCountry,
    );
  }
}

