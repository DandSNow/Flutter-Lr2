import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/i_laureate_repository.dart';
import '../../../domain/laureate_model.dart';
import 'laureate_list_state.dart';

class LaureateListCubit extends Cubit<LaureateListState> {
  LaureateListCubit(this._repository) : super(const LaureateListLoading()) {
    load();
  }

  final ILaureateRepository _repository;
  String _currentQuery = '';
  int _requestId = 0;

  Future<void> load() async {
    final requestId = ++_requestId;
    emit(const LaureateListLoading());

    try {
      final result = _currentQuery.isEmpty
          ? await _repository.getAll()
          : await _repository.searchLaureates(_currentQuery);

      if (isClosed || requestId != _requestId) return;
      _emitResult(result.items, _currentQuery, result.fromCache);
    } on Object catch (e) {
      if (isClosed || requestId != _requestId) return;
      emit(LaureateListError(e.toString()));
    }
  }

  Future<void> search(String query) async {
    final trimmed = query.trim();
    _currentQuery = trimmed;

    if (state is LaureateListLoading) return;

    final requestId = ++_requestId;

    try {
      final result = await _repository.searchLaureates(trimmed);
      if (isClosed || requestId != _requestId) return;
      _emitResult(result.items, trimmed, result.fromCache);
    } on Object catch (e) {
      if (isClosed || requestId != _requestId) return;
      emit(LaureateListError(e.toString()));
    }
  }

  void _emitResult(
    List<LaureateModel> laureates,
    String query,
    bool fromCache,
  ) {
    if (laureates.isEmpty && query.isNotEmpty) {
      emit(LaureateListNotFound(query: query, fromCache: fromCache));
    } else {
      emit(
        LaureateListLoaded(
          laureates: laureates,
          query: query,
          fromCache: fromCache,
        ),
      );
    }
  }
}
