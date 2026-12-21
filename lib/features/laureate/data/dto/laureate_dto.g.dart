// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'laureate_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LaureateDto _$LaureateDtoFromJson(Map<String, dynamic> json) => LaureateDto(
      id: json['id'] as String,
      knownName: json['knownName'] as Map<String, dynamic>?,
      fullName: json['fullName'] as Map<String, dynamic>?,
      orgName: json['orgName'] as Map<String, dynamic>?,
      birth: json['birth'] == null
          ? null
          : BirthDto.fromJson(json['birth'] as Map<String, dynamic>),
      nobelPrizes: (json['nobelPrizes'] as List<dynamic>?)
              ?.map((e) => PrizeDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <PrizeDto>[],
    );

Map<String, dynamic> _$LaureateDtoToJson(LaureateDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'knownName': instance.knownName,
      'fullName': instance.fullName,
      'orgName': instance.orgName,
      'birth': instance.birth,
      'nobelPrizes': instance.nobelPrizes,
    };

BirthDto _$BirthDtoFromJson(Map<String, dynamic> json) =>
    BirthDto(place: json['place'] as Map<String, dynamic>?);

Map<String, dynamic> _$BirthDtoToJson(BirthDto instance) => <String, dynamic>{
      'place': instance.place,
    };

PrizeDto _$PrizeDtoFromJson(Map<String, dynamic> json) => PrizeDto(
      awardYear: json['awardYear'] as String,
      category: json['category'] as Map<String, dynamic>?,
      motivation: json['motivation'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$PrizeDtoToJson(PrizeDto instance) => <String, dynamic>{
      'awardYear': instance.awardYear,
      'category': instance.category,
      'motivation': instance.motivation,
    };
