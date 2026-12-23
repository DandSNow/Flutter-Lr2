import '../../domain/laureate_model.dart';
import '../dto/laureate_dto.dart';

extension LaureateDtoMapper on LaureateDto {
  LaureateModel toModel() {
    final name =
        _localized(knownName) ??
        _localized(fullName) ??
        _localized(orgName) ??
        '';

    final firstPrize = nobelPrizes.isNotEmpty ? nobelPrizes.first : null;
    final rawCategory = _localized(firstPrize?.category) ?? '';
    final year = int.tryParse(firstPrize?.awardYear ?? '') ?? 0;
    final motivation = _localized(firstPrize?.motivation) ?? '';

    final place = birth?.place;
    final country = place != null
        ? (_localized(place['country'] as Map<String, dynamic>?) ?? '')
        : '';

    return LaureateModel(
      id: id,
      name: name,
      category: _normalizeCategory(rawCategory),
      year: year,
      motivation: motivation,
      country: country,
    );
  }
}

String? _localized(Map<String, dynamic>? map) {
  if (map == null) return null;
  final en = map['en'];
  if (en is String && en.isNotEmpty) return en;
  for (final value in map.values) {
    if (value is String && value.isNotEmpty) return value;
  }
  return null;
}

String _normalizeCategory(String raw) {
  final value = raw.toLowerCase();
  if (value.contains('phys')) return 'physics';
  if (value.contains('chem')) return 'chemistry';
  if (value.contains('med')) return 'medicine';
  if (value.contains('lit')) return 'literature';
  if (value.contains('peace')) return 'peace';
  if (value.contains('econ')) return 'economics';
  return value;
}

String? categoryToApiCode(String category) {
  switch (category) {
    case 'physics':
      return 'phy';
    case 'chemistry':
      return 'che';
    case 'medicine':
      return 'med';
    case 'literature':
      return 'lit';
    case 'peace':
      return 'pea';
    case 'economics':
      return 'eco';
    default:
      return null;
  }
}
