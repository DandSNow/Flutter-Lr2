import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/i_laureate_repository.dart';
import '../../../domain/laureate_model.dart';
import 'laureate_list_state.dart';

class LaureateListCubit extends Cubit<LaureateListState> {
  final ILaureateRepository _repository;
  List<LaureateModel> _allLaureates = const [];
  String _currentQuery = '';

  LaureateListCubit(this._repository) : super(const LaureateListLoading()) {
    load();
  }

  Future<void> load() async {
    emit(const LaureateListLoading());
    try {
      _allLaureates = await _repository.getAll();

      // Проверка, что Cubit не был закрыт, пока мы ждали ответ от репозитория
      if (isClosed) return;

      _applyFilter();
    } catch (_) {
      if (isClosed) return;
      emit(const LaureateListError());
    }
  }

  void search(String query) {
    _currentQuery = query.trim();

    // Если данные еще грузятся или произошла ошибка, не пытаемся фильтровать
    if (state is LaureateListLoading || state is LaureateListError) return;

    _applyFilter();
  }

  void _applyFilter() {
    if (_currentQuery.isEmpty) {
      emit(LaureateListLoaded(laureates: _allLaureates, query: ''));
      return;
    }

    final lowerQuery = _currentQuery.toLowerCase();
    final filtered = _allLaureates
        .where((l) => l.name.toLowerCase().contains(lowerQuery))
        .toList(growable: false);

    if (filtered.isEmpty) {
      emit(LaureateListNotFound(query: _currentQuery));
    } else {
      emit(LaureateListLoaded(laureates: filtered, query: _currentQuery));
    }
  }
}