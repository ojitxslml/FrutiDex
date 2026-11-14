class CountryInfo {
  final String code;
  final String nameEs;
  final String nameEn;
  final int defaultHemisphere; // 1 = South, 2 = North

  const CountryInfo({
    required this.code,
    required this.nameEs,
    required this.nameEn,
    required this.defaultHemisphere,
  });

  /// Bandera dinámica generada mediante símbolos indicadores regionales Unicode
  String get flag {
    if (code.length != 2) return '🌐';
    final upper = code.toUpperCase();
    return String.fromCharCode(0x1F1E6 + upper.codeUnitAt(0) - 65) +
           String.fromCharCode(0x1F1E6 + upper.codeUnitAt(1) - 65);
  }

  /// Retorna el nombre según el idioma seleccionado
  String getName(String languageCode) {
    return languageCode.toLowerCase().startsWith('en') ? nameEn : nameEs;
  }

  /// Compatibilidad regresiva con la propiedad .name
  String get name => nameEs;

  static const List<CountryInfo> supportedCountries = [
    // --- Principales Productores y Exportadores Mundiales ---
    CountryInfo(code: 'CL', nameEs: 'Chile', nameEn: 'Chile', defaultHemisphere: 1),
    CountryInfo(code: 'ES', nameEs: 'España', nameEn: 'Spain', defaultHemisphere: 2),
    CountryInfo(code: 'PE', nameEs: 'Perú', nameEn: 'Peru', defaultHemisphere: 1),
    CountryInfo(code: 'AR', nameEs: 'Argentina', nameEn: 'Argentina', defaultHemisphere: 1),
    CountryInfo(code: 'US', nameEs: 'Estados Unidos', nameEn: 'United States', defaultHemisphere: 2),
    CountryInfo(code: 'MX', nameEs: 'México', nameEn: 'Mexico', defaultHemisphere: 2),
    CountryInfo(code: 'BR', nameEs: 'Brasil', nameEn: 'Brazil', defaultHemisphere: 1),
    CountryInfo(code: 'IT', nameEs: 'Italia', nameEn: 'Italy', defaultHemisphere: 2),
    CountryInfo(code: 'FR', nameEs: 'Francia', nameEn: 'France', defaultHemisphere: 2),
    CountryInfo(code: 'ZA', nameEs: 'Sudáfrica', nameEn: 'South Africa', defaultHemisphere: 1),
    CountryInfo(code: 'AU', nameEs: 'Australia', nameEn: 'Australia', defaultHemisphere: 1),
    CountryInfo(code: 'NZ', nameEs: 'Nueva Zelanda', nameEn: 'New Zealand', defaultHemisphere: 1),
    CountryInfo(code: 'TR', nameEs: 'Turquía', nameEn: 'Turkey', defaultHemisphere: 2),
    CountryInfo(code: 'GR', nameEs: 'Grecia', nameEn: 'Greece', defaultHemisphere: 2),
    CountryInfo(code: 'PT', nameEs: 'Portugal', nameEn: 'Portugal', defaultHemisphere: 2),
    CountryInfo(code: 'DE', nameEs: 'Alemania', nameEn: 'Germany', defaultHemisphere: 2),

    // --- Países de la Red Oficial FAO Crop Calendar ---
    CountryInfo(code: 'DZ', nameEs: 'Argelia', nameEn: 'Algeria', defaultHemisphere: 2),
    CountryInfo(code: 'AZ', nameEs: 'Azerbaiyán', nameEn: 'Azerbaijan', defaultHemisphere: 2),
    CountryInfo(code: 'BD', nameEs: 'Bangladesh', nameEn: 'Bangladesh', defaultHemisphere: 2),
    CountryInfo(code: 'BO', nameEs: 'Bolivia', nameEn: 'Bolivia', defaultHemisphere: 1),
    CountryInfo(code: 'BI', nameEs: 'Burundi', nameEn: 'Burundi', defaultHemisphere: 1),
    CountryInfo(code: 'CM', nameEs: 'Camerún', nameEn: 'Cameroon', defaultHemisphere: 2),
    CountryInfo(code: 'CV', nameEs: 'Cabo Verde', nameEn: 'Cape Verde', defaultHemisphere: 2),
    CountryInfo(code: 'CO', nameEs: 'Colombia', nameEn: 'Colombia', defaultHemisphere: 2),
    CountryInfo(code: 'CI', nameEs: 'Costa de Marfil', nameEn: 'Ivory Coast', defaultHemisphere: 2),
    CountryInfo(code: 'DJ', nameEs: 'Yibuti', nameEn: 'Djibouti', defaultHemisphere: 2),
    CountryInfo(code: 'EC', nameEs: 'Ecuador', nameEn: 'Ecuador', defaultHemisphere: 1),
    CountryInfo(code: 'EG', nameEs: 'Egipto', nameEn: 'Egypt', defaultHemisphere: 2),
    CountryInfo(code: 'ER', nameEs: 'Eritrea', nameEn: 'Eritrea', defaultHemisphere: 2),
    CountryInfo(code: 'SZ', nameEs: 'Esuatini', nameEn: 'Eswatini', defaultHemisphere: 1),
    CountryInfo(code: 'ET', nameEs: 'Etiopía', nameEn: 'Ethiopia', defaultHemisphere: 2),
    CountryInfo(code: 'GA', nameEs: 'Gabón', nameEn: 'Gabon', defaultHemisphere: 1),
    CountryInfo(code: 'GH', nameEs: 'Ghana', nameEn: 'Ghana', defaultHemisphere: 2),
    CountryInfo(code: 'GN', nameEs: 'Guinea', nameEn: 'Guinea', defaultHemisphere: 2),
    CountryInfo(code: 'GQ', nameEs: 'Guinea Ecuatorial', nameEn: 'Equatorial Guinea', defaultHemisphere: 2),
    CountryInfo(code: 'GW', nameEs: 'Guinea-Bisáu', nameEn: 'Guinea-Bissau', defaultHemisphere: 2),
    CountryInfo(code: 'MU', nameEs: 'Mauricio', nameEn: 'Mauritius', defaultHemisphere: 1),
    CountryInfo(code: 'JM', nameEs: 'Jamaica', nameEn: 'Jamaica', defaultHemisphere: 2),
    CountryInfo(code: 'JO', nameEs: 'Jordania', nameEn: 'Jordan', defaultHemisphere: 2),
    CountryInfo(code: 'KE', nameEs: 'Kenia', nameEn: 'Kenya', defaultHemisphere: 1),
    CountryInfo(code: 'KG', nameEs: 'Kirguistán', nameEn: 'Kyrgyzstan', defaultHemisphere: 2),
    CountryInfo(code: 'LS', nameEs: 'Lesoto', nameEn: 'Lesotho', defaultHemisphere: 1),
    CountryInfo(code: 'LR', nameEs: 'Liberia', nameEn: 'Liberia', defaultHemisphere: 2),
    CountryInfo(code: 'MG', nameEs: 'Madagascar', nameEn: 'Madagascar', defaultHemisphere: 1),
    CountryInfo(code: 'MW', nameEs: 'Malaui', nameEn: 'Malawi', defaultHemisphere: 1),
    CountryInfo(code: 'ML', nameEs: 'Malí', nameEn: 'Mali', defaultHemisphere: 2),
    CountryInfo(code: 'MA', nameEs: 'Marruecos', nameEn: 'Morocco', defaultHemisphere: 2),
    CountryInfo(code: 'MR', nameEs: 'Mauritania', nameEn: 'Mauritania', defaultHemisphere: 2),
    CountryInfo(code: 'MZ', nameEs: 'Mozambique', nameEn: 'Mozambique', defaultHemisphere: 1),
    CountryInfo(code: 'MM', nameEs: 'Myanmar', nameEn: 'Myanmar', defaultHemisphere: 2),
    CountryInfo(code: 'NA', nameEs: 'Namibia', nameEn: 'Namibia', defaultHemisphere: 1),
    CountryInfo(code: 'NE', nameEs: 'Níger', nameEn: 'Niger', defaultHemisphere: 2),
    CountryInfo(code: 'NP', nameEs: 'Nepal', nameEn: 'Nepal', defaultHemisphere: 2),
    CountryInfo(code: 'UG', nameEs: 'Uganda', nameEn: 'Uganda', defaultHemisphere: 1),
    CountryInfo(code: 'UZ', nameEs: 'Uzbekistán', nameEn: 'Uzbekistan', defaultHemisphere: 2),
    CountryInfo(code: 'PK', nameEs: 'Pakistán', nameEn: 'Pakistan', defaultHemisphere: 2),
    CountryInfo(code: 'KP', nameEs: 'Corea del Norte', nameEn: 'North Korea', defaultHemisphere: 2),
    CountryInfo(code: 'RW', nameEs: 'Ruanda', nameEn: 'Rwanda', defaultHemisphere: 1),
    CountryInfo(code: 'ST', nameEs: 'Santo Tomé y Príncipe', nameEn: 'Sao Tome and Principe', defaultHemisphere: 2),
    CountryInfo(code: 'SL', nameEs: 'Sierra Leona', nameEn: 'Sierra Leone', defaultHemisphere: 2),
    CountryInfo(code: 'SO', nameEs: 'Somalia', nameEn: 'Somalia', defaultHemisphere: 2),
    CountryInfo(code: 'SD', nameEs: 'Sudán', nameEn: 'Sudan', defaultHemisphere: 2),
    CountryInfo(code: 'LK', nameEs: 'Sri Lanka', nameEn: 'Sri Lanka', defaultHemisphere: 2),
    CountryInfo(code: 'SN', nameEs: 'Senegal', nameEn: 'Senegal', defaultHemisphere: 2),
    CountryInfo(code: 'TJ', nameEs: 'Tayikistán', nameEn: 'Tajikistan', defaultHemisphere: 2),
    CountryInfo(code: 'TZ', nameEs: 'Tanzania', nameEn: 'Tanzania', defaultHemisphere: 1),
    CountryInfo(code: 'TD', nameEs: 'Chad', nameEn: 'Chad', defaultHemisphere: 2),
    CountryInfo(code: 'TL', nameEs: 'Timor Oriental', nameEn: 'East Timor', defaultHemisphere: 1),
    CountryInfo(code: 'TG', nameEs: 'Togo', nameEn: 'Togo', defaultHemisphere: 2),
    CountryInfo(code: 'TN', nameEs: 'Túnez', nameEn: 'Tunisia', defaultHemisphere: 2),
    CountryInfo(code: 'ZM', nameEs: 'Zambia', nameEn: 'Zambia', defaultHemisphere: 1),
    CountryInfo(code: 'ZW', nameEs: 'Zimbabue', nameEn: 'Zimbabwe', defaultHemisphere: 1),
  ];

  static CountryInfo get defaultCountry => supportedCountries.first;

  static CountryInfo fromCode(String code) {
    return supportedCountries.firstWhere(
      (c) => c.code.toLowerCase() == code.toLowerCase(),
      orElse: () => defaultCountry,
    );
  }

  static CountryInfo fromName(String name) {
    return supportedCountries.firstWhere(
      (c) =>
          c.nameEs.toLowerCase() == name.toLowerCase() ||
          c.nameEn.toLowerCase() == name.toLowerCase() ||
          c.code.toLowerCase() == name.toLowerCase(),
      orElse: () => defaultCountry,
    );
  }
}
