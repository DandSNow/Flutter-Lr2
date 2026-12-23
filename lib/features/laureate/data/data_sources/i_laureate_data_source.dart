import '../dto/laureate_dto.dart';
import '../dto/laureates_response_dto.dart';

abstract interface class ILaureateDataSource {
  Future<LaureatesResponseDto> fetchLaureates({
    int offset = 0,
    int limit = 25,
    String? name,
    String? categoryCode,
  });

  Future<LaureateDto> fetchLaureateById(String id);
}
