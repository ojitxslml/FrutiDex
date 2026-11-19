import 'package:dio/dio.dart';
import 'package:drift/drift.dart';
import '../../core/constants/app_constants.dart';
import '../../domain/models/harvest_window_model.dart';
import '../../domain/models/species_model.dart';
import '../../domain/models/variety_model.dart';
import '../../domain/repositories/catalog_repository.dart';
import '../dao/variety_dao.dart';
import '../database/app_database.dart';

class CatalogRepositoryImpl implements CatalogRepository {
  final AppDatabase db;

  final Dio _api;
  Future<void>? _activeSync;

  CatalogRepositoryImpl(this.db, {Dio? api})
      : _api = api ??
            Dio(BaseOptions(
              baseUrl: AppConstants.apiBaseUrl,
              connectTimeout: const Duration(seconds: 4),
              receiveTimeout: const Duration(seconds: 4),
            ));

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
        imageUrl: item.species.imageUrl,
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

  @override
  Stream<String?> watchSpeciesImageUrl(int id) => db.speciesDao.watchImageUrl(id);

  @override
  Stream<String?> watchVarietyImageUrl(int id) => db.varietyDao.watchImageUrl(id);

  @override
  // Codex (OpenAI) helped synchronize species and variety images.
  Future<void> syncWithBackend() {
    return _activeSync ??= _syncImages().whenComplete(() => _activeSync = null);
  }

  Future<List<Map<String, dynamic>>?> _getCatalog(String path) async {
    try {
      final response = await _api.get<List<dynamic>>(path);
      return response.data?.whereType<Map<String, dynamic>>().toList();
    } on DioException {
      return null;
    }
  }

  Future<void> _syncImages() async {
    final responses = await Future.wait([
      _getCatalog('/species'),
      _getCatalog('/varieties'),
    ]);

    final remoteSpecies = responses[0];
    if (remoteSpecies == null) return;
    final remoteVarieties = responses[1];

    await db.transaction(() async {
      final localSpecies = await db.select(db.speciesTable).get();
      final localByName = <String, SpeciesTableData>{
        for (final species in localSpecies)
          ?_nameKey(species.scientificName): species,
      };
      final localByIcon = <String, SpeciesTableData>{
        for (final species in localSpecies)
          ?_nameKey(species.iconName): species,
      };
      final localByRemoteId = <int, int>{};

      await db.batch((batch) async {
        for (final item in remoteSpecies) {
          final remoteName = _nameKey(item['scientificName']);
          final local = remoteName == null
              ? localByIcon[_nameKey(item['iconName'])]
              : localByName[remoteName];
          if (local == null) continue;
          final remoteId = item['id'];
          if (remoteId is int) localByRemoteId[remoteId] = local.id;

          final url = _syncedImageUrl(item, local.imageUrl);
          if (url != local.imageUrl) {
            batch.update(db.speciesTable, SpeciesTableCompanion(imageUrl: Value(url)),
                where: (table) => table.id.equals(local.id));
          }
        }

        if (remoteVarieties == null) return;
        final localVarieties = await db.select(db.varietiesTable).get();
        final localByCultivar = {
          for (final variety in localVarieties)
            (variety.speciesId, _nameKey(variety.name)): variety,
        };

        for (final item in remoteVarieties) {
          final speciesId = localByRemoteId[item['speciesId']];
          final local = localByCultivar[(speciesId, _nameKey(item['name']))];
          if (local == null) continue;
          final url = _syncedImageUrl(item, local.imageUrl);
          if (url != local.imageUrl) {
            batch.update(db.varietiesTable, VarietiesTableCompanion(imageUrl: Value(url)),
                where: (table) => table.id.equals(local.id));
          }
        }
      });
    });
  }

  String? _nameKey(Object? value) {
    if (value is! String || value.trim().isEmpty) return null;
    return value.trim().toLowerCase().replaceAll(RegExp(r'\s+'), ' ');
  }

  String? _syncedImageUrl(Map<String, dynamic> item, String? previousUrl) {
    if (!item.containsKey('imageUrl')) return previousUrl;
    final value = item['imageUrl'];
    if (value == null) return null;
    if (value is! String) return previousUrl;
    final url = Uri.tryParse(value.trim());
    if (url == null || !url.hasAuthority || !['https', 'http'].contains(url.scheme)) {
      return previousUrl;
    }
    return url.toString();
  }
}
