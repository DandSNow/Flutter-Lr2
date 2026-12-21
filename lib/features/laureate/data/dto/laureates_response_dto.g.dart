// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'laureates_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LaureatesResponseDto _$LaureatesResponseDtoFromJson(
  Map<String, dynamic> json,
) =>
    LaureatesResponseDto(
      meta: MetaDto.fromJson(json['meta'] as Map<String, dynamic>),
      laureates: (json['laureates'] as List<dynamic>?)
              ?.map((e) => LaureateDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <LaureateDto>[],
    );

Map<String, dynamic> _$LaureatesResponseDtoToJson(
  LaureatesResponseDto instance,
) =>
    <String, dynamic>{'meta': instance.meta, 'laureates': instance.laureates};

MetaDto _$MetaDtoFromJson(Map<String, dynamic> json) => MetaDto(
      offset: (json['offset'] as num?)?.toInt() ?? 0,
      limit: (json['limit'] as num?)?.toInt() ?? 25,
      count: (json['count'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$MetaDtoToJson(MetaDto instance) => <String, dynamic>{
      'offset': instance.offset,
      'limit': instance.limit,
      'count': instance.count,
    };
