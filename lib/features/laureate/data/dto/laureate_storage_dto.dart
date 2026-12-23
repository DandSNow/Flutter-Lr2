import 'package:json_annotation/json_annotation.dart';

part 'laureate_storage_dto.g.dart';

@JsonSerializable()
class LaureateStorageDto {
  const LaureateStorageDto({
    required this.id,
    required this.name,
    required this.category,
    required this.year,
    required this.motivation,
    required this.country,
  });

  final String id;
  final String name;
  final String category;
  final int year;
  final String motivation;
  final String country;

  factory LaureateStorageDto.fromJson(Map<String, dynamic> json) =>
      _$LaureateStorageDtoFromJson(json);

  Map<String, dynamic> toJson() => _$LaureateStorageDtoToJson(this);
}
