import 'package:flutter_test/flutter_test.dart';
import 'package:nobel_laureates/features/laureate/data/dto/laureate_storage_dto.dart';

void main() {
  test('LaureateStorageDto roundtrip', () {
    const dto = LaureateStorageDto(
      id: '1',
      name: 'Test Laureate',
      category: 'physics',
      year: 2000,
      motivation: 'motivation',
      country: 'country',
    );

    final json = dto.toJson();
    final restored = LaureateStorageDto.fromJson(json);

    expect(restored.id, '1');
    expect(restored.name, 'Test Laureate');
    expect(restored.category, 'physics');
    expect(restored.year, 2000);
  });
}
