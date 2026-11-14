import '../../domain/models/harvest_window_model.dart';
import '../../domain/models/species_model.dart';
import '../../domain/models/variety_model.dart';
import '../../domain/repositories/catalog_repository.dart';
import '../dao/variety_dao.dart';
import '../database/app_database.dart';

class CatalogRepositoryImpl implements CatalogRepository {
  final AppDatabase db;

  CatalogRepositoryImpl(this.db);

  @override
  Future<List<SpeciesModel>> getSpecies({String lang = 'es'}) async {
    final list = await db.speciesDao.getAllSpecies(lang);
    final result = <SpeciesModel>[];

    for (final item in list) {
      final count = await db.speciesDao.getVarietiesCount(item.species.id);
      result.add(SpeciesModel(
        id: item.species.id,
        commonName: item.commonName,
        scientificName: item.species.scientificName,
        description: item.description,
        iconName: item.species.iconName,
        varietiesCount: count,
      ));
    }

    return result;
  }

  @override
  Future<List<VarietyModel>> getVarietiesBySpecies(int speciesId, {String lang = 'es'}) async {
    final list = await db.varietyDao.getVarietiesBySpecies(speciesId, lang);
    return _mapVarietyList(list);
  }

  @override
  Future<VarietyModel?> getVarietyById(int id, {String lang = 'es'}) async {
    final item = await db.varietyDao.getVarietyById(id, lang);
    if (item == null) return null;
    final isFav = await db.favoriteDao.isFavorite(item.variety.id);
    return _mapVariety(item, isFav);
  }

  @override
  Future<List<VarietyModel>> getVarietiesByHarvestCalendar(
      int week, int hemisphere, {String lang = 'es', String? country}) async {
    final list = await db.varietyDao.getVarietiesByHarvestWeek(
      week,
      hemisphere,
      lang,
      country: country,
    );
    return _mapVarietyList(list);
  }

  @override
  Future<List<VarietyModel>> searchVarieties(String query, {String lang = 'es'}) async {
    final list = await db.varietyDao.searchVarieties(query, lang);
    return _mapVarietyList(list);
  }

  @override
  Future<List<VarietyModel>> getFavorites({String lang = 'es'}) async {
    final list = await db.favoriteDao.getFavorites(lang);
    return list.map((item) => _mapVariety(item, true)).toList();
  }

  @override
  Future<bool> isFavorite(int varietyId) async {
    return db.favoriteDao.isFavorite(varietyId);
  }

  @override
  Future<bool> toggleFavorite(int varietyId) async {
    return db.favoriteDao.toggleFavorite(varietyId);
  }

  Future<List<VarietyModel>> _mapVarietyList(List<VarietyWithDetails> list) async {
    final result = <VarietyModel>[];
    for (final item in list) {
      final isFav = await db.favoriteDao.isFavorite(item.variety.id);
      result.add(_mapVariety(item, isFav));
    }
    return result;
  }

  VarietyModel _mapVariety(VarietyWithDetails item, bool isFav) {
    return VarietyModel(
      id: item.variety.id,
      speciesId: item.variety.speciesId,
      name: item.name,
      breederOrigin: item.variety.breederOrigin,
      brixMin: item.variety.brixMin,
      brixMax: item.variety.brixMax,
      acidityLevel: item.variety.acidityLevel,
      caliberStandard: item.variety.caliberStandard,
      hexColorSample: item.variety.hexColorSample,
      imageUrl: item.variety.imageUrl,
      description: item.description,
      skinColorDescription: item.skinColorDescription,
      speciesCommonName: item.speciesCommonName,
      speciesIconName: item.speciesIconName,
      harvestWindows: item.harvestWindows
          .map((hw) => HarvestWindowModel(
                id: hw.id,
                varietyId: hw.varietyId,
                startWeek: hw.startWeek,
                endWeek: hw.endWeek,
                hemisphere: hw.hemisphere,
                country: hw.country,
                regionName: hw.regionName,
              ))
          .toList(),
      isFavorite: isFav,
    );
  }
}
