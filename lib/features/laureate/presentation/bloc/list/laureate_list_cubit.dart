import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/i_laureate_repository.dart';
import '../../../domain/laureate_model.dart';
import 'laureate_list_state.dart';

class LaureateListCubit extends Cubit<LaureateListState> {
  final ILaureateRepository _repository;
  String _currentQuery = '';
  int _requestId = 0;

  LaureateListCubit(this._repository) : super(const LaureateListLoading()) {
    load();
  }

  Future<void> load() async {
    final requestId = ++_requestId;
    emit(const LaureateListLoading());

    try {
      final laureates = _currentQuery.isEmpty
          ? await _repository.getAll()
          : await _repository.searchLaureates(_currentQuery);

      if (isClosed || requestId != _requestId) return;

      _emitResult(laureates, _currentQuery);
    } catch (_) {
      if (isClosed || requestId != _requestId) return;
      emit(const LaureateListError());
    }
  }

  Future<void> search(String query) async {
    final trimmed = query.trim();
    _currentQuery = trimmed;

    if (state is LaureateListLoading || state is LaureateListError) {
      return;
    }

    final requestId = ++_requestId;

    try {
      final filtered = await _repository.searchLaureates(trimmed);

      if (isClosed || requestId != _requestId) return;

      _emitResult(filtered, trimmed);
    } catch (_) {
      if (isClosed || requestId != _requestId) return;
      emit(const LaureateListError());
    }
  }

  void _emitResult(List<LaureateModel> laureates, String query) {
    if (laureates.isEmpty && query.isNotEmpty) {
      emit(LaureateListNotFound(query: query));
    } else {
      emit(LaureateListLoaded(laureates: laureates, query: query));
    }
  }
}
