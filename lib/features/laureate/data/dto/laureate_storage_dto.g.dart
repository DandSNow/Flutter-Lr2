// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'laureate_storage_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LaureateStorageDto _$LaureateStorageDtoFromJson(Map<String, dynamic> json) =>
    LaureateStorageDto(
      id: json['id'] as String,
      name: json['name'] as String,
      category: json['category'] as String,
      year: (json['year'] as num).toInt(),
      motivation: json['motivation'] as String,
      country: json['country'] as String,
    );

Map<String, dynamic> _$LaureateStorageDtoToJson(LaureateStorageDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'category': instance.category,
      'year': instance.year,
      'motivation': instance.motivation,
      'country': instance.country,
    };
