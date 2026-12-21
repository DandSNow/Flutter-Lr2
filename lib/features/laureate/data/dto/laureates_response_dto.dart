import 'package:json_annotation/json_annotation.dart';

import 'laureate_dto.dart';

part 'laureates_response_dto.g.dart';

@JsonSerializable()
class LaureatesResponseDto {
  const LaureatesResponseDto({
    required this.meta,
    this.laureates = const <LaureateDto>[],
  });

  final MetaDto meta;
  final List<LaureateDto> laureates;

  factory LaureatesResponseDto.fromJson(Map<String, dynamic> json) =>
      _$LaureatesResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$LaureatesResponseDtoToJson(this);
}

@JsonSerializable()
class MetaDto {
  const MetaDto({this.offset = 0, this.limit = 25, this.count = 0});

  final int offset;
  final int limit;
  final int count;

  factory MetaDto.fromJson(Map<String, dynamic> json) =>
      _$MetaDtoFromJson(json);

  Map<String, dynamic> toJson() => _$MetaDtoToJson(this);
}
