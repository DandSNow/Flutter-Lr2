import 'package:flutter/foundation.dart';

@immutable
class LaureateModel {
  final String id;
  final String name;
  final String
      category; // physics|chemistry|medicine|literature|peace|economics
  final int year;
  final String motivation;
  final String country;

  const LaureateModel({
    required this.id,
    required this.name,
    required this.category,
    required this.year,
    required this.motivation,
    required this.country,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LaureateModel &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}
