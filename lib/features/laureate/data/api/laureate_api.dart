import 'package:dio/dio.dart';
import '../dto/laureate_dto.dart';
import '../dto/laureates_response_dto.dart';

class LaureateApi {
  const LaureateApi(this._dio);
  final Dio _dio;

  Future<LaureatesResponseDto> getLaureates({
    int offset = 0,
    int limit = 25,
    String? name,
    String? categoryCode,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/laureates',
      queryParameters: <String, dynamic>{
        'offset': offset,
        'limit': limit,
        if (name != null && name.trim().isNotEmpty) 'name': name.trim(),
        if (categoryCode != null && categoryCode.isNotEmpty)
          'nobelPrizeCategory': categoryCode,
      },
    );

    final data = response.data;
    if (data == null) {
      throw const FormatException('Empty response');
    }

    return LaureatesResponseDto.fromJson(data);
  }

  Future<LaureateDto> getLaureateById(String id) async {
    // Меняем на dynamic, потому что сервер может вернуть и список [...], и объект {...}
    final response = await _dio.get<dynamic>('/laureate/$id');
    final data = response.data;

    if (data == null) {
      throw const FormatException('Empty response');
    }

    // Вариант 1: сервер вернул [ { ... } ]
    if (data is List && data.isNotEmpty && data.first is Map<String, dynamic>) {
      return LaureateDto.fromJson(data.first as Map<String, dynamic>);
    }

    // Вариант 2: сервер вернул { "laureate": ... } или сам объект { ... }
    if (data is Map<String, dynamic>) {
      final raw = data['laureate'];
      if (raw is List && raw.isNotEmpty && raw.first is Map<String, dynamic>) {
        return LaureateDto.fromJson(raw.first as Map<String, dynamic>);
      }
      if (raw is Map<String, dynamic>) {
        return LaureateDto.fromJson(raw);
      }
      if (data['id'] is String) {
        return LaureateDto.fromJson(data);
      }
    }

    throw const FormatException('Unexpected laureate response');
  }
}
