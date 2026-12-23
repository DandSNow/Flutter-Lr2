import 'package:dio/dio.dart';
import '../../../../common/network/load_exception.dart';
import '../api/laureate_api.dart';
import '../dto/laureate_dto.dart';
import '../dto/laureates_response_dto.dart';
import 'i_laureate_data_source.dart';

class NetworkLaureateDataSource implements ILaureateDataSource {
  const NetworkLaureateDataSource(this._api);
  final LaureateApi _api;

  Future<T> _guard<T>(Future<T> Function() call) async {
    try {
      return await call();
    } on DioException catch (e) {
      final code = e.response?.statusCode;
      if (code == 404) {
        throw const NotFoundLoadException('Лауреат не найден');
      }
      if (code != null && code >= 500) {
        throw ServerLoadException('Ошибка сервера ($code)');
      }
      if (e.response != null) {
        throw const ServerLoadException('Ошибка обработки ответа сервера');
      }
      throw const NetworkLoadException('Нет соединения с сервером');
    } on FormatException {
      throw const ServerLoadException('Некорректный ответ сервера');
    } on TypeError {
      throw const ServerLoadException('Неверный формат данных от сервера');
    }
  }

  @override
  Future<LaureatesResponseDto> fetchLaureates({
    int offset = 0,
    int limit = 25,
    String? name,
    String? categoryCode,
  }) {
    return _guard(
      () => _api.getLaureates(
        offset: offset,
        limit: limit,
        name: name,
        categoryCode: categoryCode,
      ),
    );
  }

  @override
  Future<LaureateDto> fetchLaureateById(String id) {
    return _guard(() => _api.getLaureateById(id));
  }
}
