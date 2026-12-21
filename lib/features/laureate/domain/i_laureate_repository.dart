import 'laureate_model.dart';

abstract interface class ILaureateRepository {
  Future<List<LaureateModel>> getAll();

  Future<LaureateModel?> getById(String id);

  Future<List<LaureateModel>> getByCategory(
    String category, {
    String? excludeId,
  });

  Future<List<LaureateModel>> searchLaureates(String query);
}
