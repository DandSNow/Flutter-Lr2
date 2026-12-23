import '../../../common/network/load_exception.dart';
import '../domain/i_laureate_repository.dart';
import '../domain/laureate_model.dart';
import 'data_sources/i_laureate_data_source.dart';
import 'data_sources/i_laureate_local_data_source.dart';
import 'mappers/laureate_mapper.dart';

class LaureateRepository implements ILaureateRepository {
  const LaureateRepository(this._remoteDataSource, this._localDataSource);

  final ILaureateDataSource _remoteDataSource;
  final ILaureateLocalDataSource _localDataSource;

  bool _isNetworkError(Object e) =>
      e is NetworkLoadException || e is ServerLoadException;

  LaureateModel? _findById(List<LaureateModel> list, String id) {
    for (final item in list) {
      if (item.id == id) return item;
    }
    return null;
  }

  @override
  Future<LaureatesLoadResult> getAll() async {
    try {
      final response = await _remoteDataSource.fetchLaureates(limit: 25);
      final models = response.laureates.map((dto) => dto.toModel()).toList();
      await _localDataSource.saveCachedLaureates(models);
      return LaureatesLoadResult(items: models, fromCache: false);
    } on Object catch (e) {
      if (_isNetworkError(e)) {
        final cached = await _localDataSource.getCachedLaureates();
        if (cached.isNotEmpty) {
          return LaureatesLoadResult(items: cached, fromCache: true);
        }
      }
      rethrow;
    }
  }

  @override
  Future<LaureateLoadResult> getById(String id) async {
    try {
      final dto = await _remoteDataSource.fetchLaureateById(id);
      final model = dto.toModel();
      await _localDataSource.saveCachedDetail(model);
      return LaureateLoadResult(item: model, fromCache: false);
    } on Object catch (e) {
      if (_isNetworkError(e) || e is NotFoundLoadException) {
        final cachedDetail = await _localDataSource.getCachedDetail(id);
        if (cachedDetail != null) {
          return LaureateLoadResult(item: cachedDetail, fromCache: true);
        }
        final cachedList = await _localDataSource.getCachedLaureates();
        final fromList = _findById(cachedList, id);
        if (fromList != null) {
          return LaureateLoadResult(item: fromList, fromCache: true);
        }
        final favorites = await _localDataSource.getFavorites();
        final fromFav = _findById(favorites, id);
        if (fromFav != null) {
          return LaureateLoadResult(item: fromFav, fromCache: true);
        }
        if (e is NotFoundLoadException) {
          return const LaureateLoadResult(item: null, fromCache: false);
        }
      }
      rethrow;
    }
  }

  @override
  Future<LaureatesLoadResult> searchLaureates(String query) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return getAll();

    try {
      final response = await _remoteDataSource.fetchLaureates(
        name: trimmed,
        limit: 25,
      );
      final models = response.laureates.map((dto) => dto.toModel()).toList();
      return LaureatesLoadResult(items: models, fromCache: false);
    } on Object catch (e) {
      if (_isNetworkError(e)) {
        final cached = await _localDataSource.getCachedLaureates();
        if (cached.isNotEmpty) {
          final lower = trimmed.toLowerCase();
          final filtered = cached
              .where((l) => l.name.toLowerCase().contains(lower))
              .toList(growable: false);
          return LaureatesLoadResult(items: filtered, fromCache: true);
        }
      }
      rethrow;
    }
  }

  @override
  Future<LaureatesLoadResult> getByCategory(
    String category, {
    String? excludeId,
  }) async {
    try {
      final code = categoryToApiCode(category);
      final response = await _remoteDataSource.fetchLaureates(
        categoryCode: code,
        limit: 50,
      );
      final models = response.laureates
          .map((dto) => dto.toModel())
          .where((l) => l.category == category && l.id != excludeId)
          .toList(growable: false);
      return LaureatesLoadResult(items: models, fromCache: false);
    } on Object catch (e) {
      if (_isNetworkError(e)) {
        final cached = await _localDataSource.getCachedLaureates();
        final filtered = cached
            .where((l) => l.category == category && l.id != excludeId)
            .toList(growable: false);
        return LaureatesLoadResult(items: filtered, fromCache: true);
      }
      rethrow;
    }
  }
}
