import '../../domain/laureate_model.dart';

abstract interface class ILaureateLocalDataSource {
  Future<List<LaureateModel>> getCachedLaureates();
  Future<void> saveCachedLaureates(List<LaureateModel> laureates);

  Future<LaureateModel?> getCachedDetail(String id);
  Future<void> saveCachedDetail(LaureateModel laureate);

  Future<List<LaureateModel>> getFavorites();
  Future<void> saveFavorites(List<LaureateModel> favorites);
}
