import 'laureate_model.dart';

class LaureatesLoadResult {
  const LaureatesLoadResult({required this.items, required this.fromCache});

  final List<LaureateModel> items;
  final bool fromCache;
}

class LaureateLoadResult {
  const LaureateLoadResult({required this.item, required this.fromCache});

  final LaureateModel? item;
  final bool fromCache;
}

abstract interface class ILaureateRepository {
  Future<LaureatesLoadResult> getAll();

  Future<LaureateLoadResult> getById(String id);

  Future<LaureatesLoadResult> getByCategory(
    String category, {
    String? excludeId,
  });

  Future<LaureatesLoadResult> searchLaureates(String query);
}
