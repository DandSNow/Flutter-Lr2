import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/laureate_model.dart';
import '../dto/laureate_storage_dto.dart';
import '../mappers/laureate_storage_mapper.dart';
import 'i_laureate_local_data_source.dart';

class SharedPreferencesLaureateLocalDataSource
    implements ILaureateLocalDataSource {
  SharedPreferencesLaureateLocalDataSource(this._prefs);

  static const _keyLaureatesCache = 'cache.laureates.v1';
  static const _keyDetailPrefix = 'cache.laureate_detail.v1.';
  static const _keyFavorites = 'favorites.laureates.v1';

  final SharedPreferencesAsync _prefs;

  List<LaureateModel> _decodeList(String? raw) {
    if (raw == null || raw.isEmpty) return const [];
    try {
      final decoded = jsonDecode(raw) as List<dynamic>;
      return decoded
          .whereType<Map<String, dynamic>>()
          .map((e) => LaureateStorageDto.fromJson(e).toModel())
          .toList(growable: false);
    } catch (_) {
      return const [];
    }
  }

  String _encodeList(List<LaureateModel> items) {
    final dtos = items.map((e) => e.toStorageDto().toJson()).toList();
    return jsonEncode(dtos);
  }

  @override
  Future<List<LaureateModel>> getCachedLaureates() async {
    try {
      final raw = await _prefs.getString(_keyLaureatesCache);
      return _decodeList(raw);
    } catch (_) {
      return const [];
    }
  }

  @override
  Future<void> saveCachedLaureates(List<LaureateModel> laureates) async {
    try {
      await _prefs.setString(_keyLaureatesCache, _encodeList(laureates));
    } catch (_) {}
  }

  @override
  Future<LaureateModel?> getCachedDetail(String id) async {
    try {
      final raw = await _prefs.getString('$_keyDetailPrefix$id');
      if (raw == null || raw.isEmpty) return null;
      final map = jsonDecode(raw);
      if (map is! Map<String, dynamic>) return null;
      return LaureateStorageDto.fromJson(map).toModel();
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> saveCachedDetail(LaureateModel laureate) async {
    try {
      final json = jsonEncode(laureate.toStorageDto().toJson());
      await _prefs.setString('$_keyDetailPrefix${laureate.id}', json);
    } catch (_) {}
  }

  @override
  Future<List<LaureateModel>> getFavorites() async {
    try {
      final raw = await _prefs.getString(_keyFavorites);
      return _decodeList(raw);
    } catch (_) {
      return const [];
    }
  }

  @override
  Future<void> saveFavorites(List<LaureateModel> favorites) async {
    try {
      await _prefs.setString(_keyFavorites, _encodeList(favorites));
    } catch (_) {}
  }
}
