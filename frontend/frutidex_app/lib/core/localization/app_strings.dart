class AppStrings {
  AppStrings._();

  static bool _isEn(String lang) => lang.toLowerCase().startsWith('en');

  static String catalog(String lang) => _isEn(lang) ? 'Catalog' : 'Catálogo';
  static String harvest(String lang) => _isEn(lang) ? 'Harvest' : 'Cosecha';
  static String favorites(String lang) => _isEn(lang) ? 'Favorites' : 'Favoritos';

  static String searchCatalogHint(String lang) =>
      _isEn(lang) ? 'Search any fruit, variety or color...' : 'Buscar cualquier fruta, variedad o color...';
  static String noVarietiesFound(String lang, String query) =>
      _isEn(lang) ? 'No varieties found for "$query".' : 'No se encontraron variedades para "$query".';
  static String commercialFruitSpecies(String lang) =>
      _isEn(lang) ? 'Commercial Fruit Species' : 'Especies de Fruta Comercial';
  static String speciesCount(String lang, int count) =>
      _isEn(lang) ? '$count species' : '$count especies';
  static String varietiesCount(String lang, int count) =>
      _isEn(lang) ? '$count Varieties' : '$count Variedades';

  static String searchSpeciesVarietiesHint(String lang, String speciesName) =>
      _isEn(lang) ? 'Search $speciesName varieties...' : 'Buscar variedades de $speciesName...';
  static String calibratedForCountry(String lang, String countryName) =>
      _isEn(lang)
          ? 'Showing varieties and dates calibrated for $countryName'
          : 'Mostrando variedades y fechas calibradas para $countryName';
  static String commercialVarietiesHeader(String lang, int count) =>
      _isEn(lang) ? 'Commercial varieties ($count)' : 'Variedades comerciales ($count)';
  static String noVarietiesMatchSearch(String lang) =>
      _isEn(lang) ? 'No varieties matching your search.' : 'No se encontraron variedades que coincidan con la búsqueda.';

  static String skinColoration(String lang) => _isEn(lang) ? 'Skin coloration' : 'Coloración de epidermis';
  static String typicalOfVariety(String lang) => _isEn(lang) ? 'Typical of variety' : 'Típico de la variedad';
  static String agronomicParameters(String lang) => _isEn(lang) ? 'Agronomic Parameters' : 'Parámetros Agronómicos';
  static String solubleSolids(String lang) => _isEn(lang) ? 'Soluble Solids' : 'Sólidos Solubles';
  static String commercialBrixScale(String lang) => _isEn(lang) ? 'Commercial Brix scale' : 'Escala Brix comercial';
  static String standardCaliber(String lang) => _isEn(lang) ? 'Standard Caliber' : 'Calibre Estándar';
  static String equatorialDiameter(String lang) => _isEn(lang) ? 'Equatorial diameter' : 'Diámetro ecuatorial';
  static String titratableAcidity(String lang) => _isEn(lang) ? 'Titratable Acidity' : 'Acidez Titulable';
  static String sugarAcidBalance(String lang) =>
      _isEn(lang) ? 'Organoleptic sugar-acid balance' : 'Equilibrio organoléptico azúcar / acidez';
  static String descriptionAndAgronomy(String lang) =>
      _isEn(lang) ? 'Description & Agronomy' : 'Descripción y Manejo';
  static String harvestIn(String lang, String countryName) =>
      _isEn(lang) ? 'Harvest in $countryName' : 'Cosecha en $countryName';
  static String weekTag(String lang, int start, int end) =>
      _isEn(lang) ? 'Wk $start-$end' : 'Sem $start-$end';
  static String regionsLabel(String lang, String regions) =>
      _isEn(lang) ? 'Regions: $regions' : 'Regiones: $regions';
  static String noHarvestRecordForCountry(String lang, String countryName) =>
      _isEn(lang)
          ? 'No commercial harvest records of this variety for $countryName.'
          : 'No hay registro de cosecha comercial de esta variedad para $countryName.';
  static String productionOtherCountries(String lang) =>
      _isEn(lang) ? 'Production in other countries:' : 'Producción en otros países:';

  static String harvestCalendarTitle(String lang) =>
      _isEn(lang) ? 'Harvest Calendar' : 'Calendario de Cosecha';
  static String southHemisphere(String lang) => _isEn(lang) ? 'South' : 'Sur';
  static String northHemisphere(String lang) => _isEn(lang) ? 'North' : 'Norte';
  static String weekOf52(String lang, int week) =>
      _isEn(lang) ? 'Week $week of 52' : 'Semana $week de 52';
  static String inHarvestInCountry(String lang, String countryName, int count) =>
      _isEn(lang) ? 'In Harvest in $countryName ($count)' : 'En Cosecha en $countryName ($count)';
  static String noVarietiesInHarvest(String lang, String countryName, int week) =>
      _isEn(lang)
          ? 'No varieties in peak harvest in $countryName for week $week.'
          : 'No hay variedades en pico de cosecha en $countryName para la semana $week.';
  static String tryMovingSlider(String lang) =>
      _isEn(lang)
          ? 'Try moving the slider to the spring/summer weeks of this country or tap top-right to change country.'
          : 'Prueba moviendo el control deslizante a las semanas de primavera/verano del país o toca arriba a la derecha para cambiar de país.';

  static String myFavoritesTitle(String lang) =>
      _isEn(lang) ? 'Favorites' : 'Favoritos';
  static String noFavoritesSaved(String lang) =>
      _isEn(lang) ? 'You don\'t have any favorite varieties saved yet.' : 'Aún no tienes variedades favoritas guardadas.';
  static String noFavoritesDescription(String lang) =>
      _isEn(lang)
          ? 'Explore the catalog or harvest calendar and tap the heart icon to save varieties for quick offline field reference.'
          : 'Explora el catálogo o el calendario de cosecha y toca el corazón para guardar variedades para consulta rápida en terreno sin internet.';

  static String removeFromFavorites(String lang) =>
      _isEn(lang) ? 'Remove from favorites' : 'Quitar de favoritos';
  static String addToFavorites(String lang) =>
      _isEn(lang) ? 'Add to favorites' : 'Agregar a favoritos';
  static String inFavorites(String lang) =>
      _isEn(lang) ? 'In Favorites' : 'En Favoritos';
  static String addToFavoritesAction(String lang) =>
      _isEn(lang) ? 'Add to Favorites' : 'Agregar a Favoritos';
  static String addedToFavorites(String lang, String name) =>
      _isEn(lang) ? 'Added "$name" to favorites.' : 'Se agregó "$name" a tus favoritos.';
  static String removedFromFavorites(String lang, String name) =>
      _isEn(lang) ? 'Removed "$name" from favorites.' : 'Se quitó "$name" de tus favoritos.';

  static String selectCountryTitle(String lang) =>
      _isEn(lang) ? 'Select your growing country' : 'Selecciona tu país de cultivo';
  static String selectCountrySubtitle(String lang) =>
      _isEn(lang)
          ? 'The harvest calendar and regions will adapt to this country\'s season.'
          : 'El calendario y las regiones productivas se adaptarán a la temporada de este país.';
  static String searchCountryHint(String lang) =>
      _isEn(lang) ? 'Search country or code (e.g. Chile, ES, US)...' : 'Buscar país o código (ej. Chile, ES, US)...';

  static String monthName(int month, String lang) {
    const esMonths = [
      '', 'Enero', 'Febrero', 'Marzo', 'Abril', 'Mayo', 'Junio',
      'Julio', 'Agosto', 'Septiembre', 'Octubre', 'Noviembre', 'Diciembre'
    ];
    const enMonths = [
      '', 'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    if (month < 1 || month > 12) return '';
    return _isEn(lang) ? enMonths[month] : esMonths[month];
  }

  static String formattedMonths(int startMonth, int endMonth, String lang) {
    final start = monthName(startMonth, lang);
    final end = monthName(endMonth, lang);
    if (startMonth == endMonth) {
      return _isEn(lang) ? 'Throughout $start' : 'Durante $start';
    }
    return _isEn(lang) ? 'From $start to $end' : 'De $start a $end';
  }

  static String weekMonthSeasonalLabel(int week, int hemisphere, String lang) {
    final en = _isEn(lang);
    if (hemisphere == 1) {
      if (week <= 4) return en ? 'January (Peak Summer)' : 'Enero (Pleno Verano)';
      if (week <= 8) return en ? 'February (Mid-Season Harvest)' : 'Febrero (Cosecha Media)';
      if (week <= 13) return en ? 'March (Autumn / Late Varieties)' : 'Marzo (Otoño / Tardías)';
      if (week <= 17) return en ? 'April (Post-Harvest)' : 'Abril (Poscosecha)';
      if (week <= 21) return en ? 'May (Dormancy Stage)' : 'Mayo (Reposo Vegetativo)';
      if (week <= 26) return en ? 'June (Winter)' : 'Junio (Invierno)';
      if (week <= 30) return en ? 'July (Pruning Season)' : 'Julio (Poda)';
      if (week <= 35) return en ? 'August (Budbreak)' : 'Agosto (Brotación)';
      if (week <= 39) return en ? 'September (Spring Bloom)' : 'Septiembre (Floración Primavera)';
      if (week <= 44) return en ? 'October (Fruit Set)' : 'Octubre (Cuaje de Fruto)';
      if (week <= 48) return en ? 'November (Early Season Primor)' : 'Noviembre (Cosecha Temprana Primor)';
      return en ? 'December (Peak Cherry Harvest)' : 'Diciembre (Pico Cosecha Cerezas)';
    } else {
      if (week <= 4) return en ? 'January (Winter / Dormancy)' : 'Enero (Invierno / Reposo)';
      if (week <= 8) return en ? 'February (Winter)' : 'Febrero (Invierno)';
      if (week <= 13) return en ? 'March (Early Spring)' : 'Marzo (Inicios Primavera)';
      if (week <= 17) return en ? 'April (Bloom Stage)' : 'Abril (Floración)';
      if (week <= 21) return en ? 'May (Early Harvest)' : 'Mayo (Cosecha Temprana)';
      if (week <= 26) return en ? 'June (Peak Cherry Harvest)' : 'Junio (Pico Cosecha Cerezas)';
      if (week <= 30) return en ? 'July (Peak Summer)' : 'Julio (Pleno Verano)';
      if (week <= 35) return en ? 'August (Mid-Season Harvest)' : 'Agosto (Cosecha Media)';
      if (week <= 39) return en ? 'September (Late Harvest)' : 'Septiembre (Cosecha Tardía)';
      if (week <= 44) return en ? 'October (Autumn)' : 'Octubre (Otoño)';
      if (week <= 48) return en ? 'November (Post-Harvest)' : 'Noviembre (Poscosecha)';
      return en ? 'December (Winter Dormancy)' : 'Diciembre (Invierno)';
    }
  }

  static String localizeOrigin(String origin, String lang) {
    if (!_isEn(lang)) return origin;
    var result = origin;
    const replacements = <String, String>{
      'Univ. de California Davis': 'UC Davis',
      'Univ. de Bolonia y Udine': 'Univ. of Bologna & Udine',
      'Nueva Zelanda': 'New Zealand',
      'Reino Unido': 'United Kingdom',
      'Sudáfrica': 'South Africa',
      'Isla Reunión': 'Réunion Island',
      'Mediterráneo': 'Mediterranean',
      'Nueva York': 'New York',
      'Alemania': 'Germany',
      'Cataluña': 'Catalonia',
      'Marruecos': 'Morocco',
      'EE.UU.': 'USA',
      'Canadá': 'Canada',
      'España': 'Spain',
      'Francia': 'France',
      'Bélgica': 'Belgium',
      'Italia': 'Italy',
      'Japón': 'Japan',
      'México': 'Mexico',
      'Aragón': 'Aragon',
    };
    replacements.forEach((es, en) {
      result = result.replaceAll(es, en);
    });
    return result;
  }
}
