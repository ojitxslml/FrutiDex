import '../models/species_model.dart';
import '../models/variety_model.dart';

abstract class CatalogRepository {
  Future<List<SpeciesModel>> getSpecies({String lang = 'es'});
  Future<List<VarietyModel>> getVarietiesBySpecies(int speciesId, {String lang = 'es'});
  Future<VarietyModel?> getVarietyById(int id, {String lang = 'es'});
  Future<List<VarietyModel>> getVarietiesByHarvestCalendar(int week, int hemisphere, {String lang = 'es', String? country});
  Future<List<VarietyModel>> searchVarieties(String query, {String lang = 'es'});
  Future<List<VarietyModel>> getFavorites({String lang = 'es'});
  Future<bool> isFavorite(int varietyId);
  Future<bool> toggleFavorite(int varietyId);
  Stream<String?> watchSpeciesImageUrl(int id);
  Stream<String?> watchVarietyImageUrl(int id);
  Future<void> syncWithBackend();
}

