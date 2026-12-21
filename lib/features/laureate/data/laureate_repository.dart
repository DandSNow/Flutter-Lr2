import '../../../common/network/load_exception.dart';
import '../domain/i_laureate_repository.dart';
import '../domain/laureate_model.dart';
import 'data_sources/i_laureate_data_source.dart';
import 'mappers/laureate_mapper.dart';

class LaureateRepository implements ILaureateRepository {
  const LaureateRepository(this._dataSource);
  final ILaureateDataSource _dataSource;

  @override
  Future<List<LaureateModel>> getAll() async {
    final response = await _dataSource.fetchLaureates(limit: 25);
    return response.laureates.map((dto) => dto.toModel()).toList();
  }

  @override
  Future<LaureateModel?> getById(String id) async {
    try {
      final dto = await _dataSource.fetchLaureateById(id);
      return dto.toModel();
    } on NotFoundLoadException {
      return null;
    }
  }

  @override
  Future<List<LaureateModel>> searchLaureates(String query) async {
    final response = await _dataSource.fetchLaureates(name: query, limit: 25);
    return response.laureates.map((dto) => dto.toModel()).toList();
  }

  @override
  Future<List<LaureateModel>> getByCategory(
    String category, {
    String? excludeId,
  }) async {
    final code = categoryToApiCode(category);
    final response = await _dataSource.fetchLaureates(
      categoryCode: code,
      limit: 50,
    );
    return response.laureates
        .map((dto) => dto.toModel())
        .where((l) => l.category == category && l.id != excludeId)
        .toList(growable: false);
  }
}
