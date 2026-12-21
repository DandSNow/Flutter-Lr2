import '../domain/i_laureate_repository.dart';
import '../domain/laureate_model.dart';
import 'laureates_mock.dart';

class LaureateRepository implements ILaureateRepository {
  static const _delay = Duration(milliseconds: 300);

  @override
  Future<List<LaureateModel>> getAll() async {
    await Future<void>.delayed(_delay);
    return laureatesMock;
  }

  @override
  Future<LaureateModel?> getById(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    try {
      return laureatesMock.firstWhere((l) => l.id == id);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<List<LaureateModel>> getByCategory(
    String category, {
    String? excludeId,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    return laureatesMock
        .where((l) => l.category == category && l.id != excludeId)
        .toList();
  }

  @override
  Future<List<LaureateModel>> searchLaureates(String query) async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    final lowerQuery = query.trim().toLowerCase();
    if (lowerQuery.isEmpty) {
      return laureatesMock;
    }
    return laureatesMock
        .where((l) => l.name.toLowerCase().contains(lowerQuery))
        .toList(growable: false);
  }
}
