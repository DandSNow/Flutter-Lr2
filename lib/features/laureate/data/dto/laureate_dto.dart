import 'package:json_annotation/json_annotation.dart';

part 'laureate_dto.g.dart';

@JsonSerializable()
class LaureateDto {
  const LaureateDto({
    required this.id,
    this.knownName,
    this.fullName,
    this.orgName,
    this.birth,
    this.nobelPrizes = const <PrizeDto>[],
  });

  final String id;
  final Map<String, dynamic>? knownName;
  final Map<String, dynamic>? fullName;
  final Map<String, dynamic>? orgName;
  final BirthDto? birth;
  final List<PrizeDto> nobelPrizes;

  factory LaureateDto.fromJson(Map<String, dynamic> json) =>
      _$LaureateDtoFromJson(json);

  Map<String, dynamic> toJson() => _$LaureateDtoToJson(this);
}

@JsonSerializable()
class BirthDto {
  const BirthDto({this.place});

  final Map<String, dynamic>? place;

  factory BirthDto.fromJson(Map<String, dynamic> json) =>
      _$BirthDtoFromJson(json);

  Map<String, dynamic> toJson() => _$BirthDtoToJson(this);
}

@JsonSerializable()
class PrizeDto {
  const PrizeDto({required this.awardYear, this.category, this.motivation});

  final String awardYear;
  final Map<String, dynamic>? category;
  final Map<String, dynamic>? motivation;

  factory PrizeDto.fromJson(Map<String, dynamic> json) =>
      _$PrizeDtoFromJson(json);

  Map<String, dynamic> toJson() => _$PrizeDtoToJson(this);
}
