import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../laureate/data/data_sources/i_laureate_local_data_source.dart';
import '../../../laureate/domain/laureate_model.dart';
import 'favorites_state.dart';

class FavoritesCubit extends Cubit<FavoritesState> {
  FavoritesCubit(this._localDataSource) : super(const FavoritesState()) {
    load();
  }

  final ILaureateLocalDataSource _localDataSource;

  Future<void> load() async {
    emit(state.copyWith(isLoading: true));
    final saved = await _localDataSource.getFavorites();
    if (isClosed) return;
    emit(state.copyWith(items: saved, isLoading: false));
  }

  Future<void> toggleFavorite(LaureateModel laureate) async {
    final exists = state.contains(laureate.id);
    final updated = exists
        ? state.items.where((e) => e.id != laureate.id).toList()
        : [...state.items, laureate];

    await _localDataSource.saveFavorites(updated);
    if (isClosed) return;
    emit(state.copyWith(items: updated));
  }
}
