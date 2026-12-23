import 'package:flutter/foundation.dart';
import '../../../laureate/domain/laureate_model.dart';

@immutable
class FavoritesState {
  const FavoritesState({this.items = const [], this.isLoading = false});

  final List<LaureateModel> items;
  final bool isLoading;

  bool contains(String id) => items.any((e) => e.id == id);

  FavoritesState copyWith({List<LaureateModel>? items, bool? isLoading}) {
    return FavoritesState(
      items: items ?? this.items,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
