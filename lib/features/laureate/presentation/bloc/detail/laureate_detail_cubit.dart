import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/i_laureate_repository.dart';
import '../../../domain/laureate_model.dart';
import 'laureate_detail_state.dart';

class LaureateDetailCubit extends Cubit<LaureateDetailState> {
  LaureateDetailCubit(this._repository) : super(const LaureateDetailLoading());

  final ILaureateRepository _repository;
  String? _currentId;

  Future<void> load(String id) async {
    _currentId = id;
    emit(const LaureateDetailLoading());

    try {
      final result = await _repository.getById(id);
      if (isClosed) return;

      final laureate = result.item;
      if (laureate == null) {
        emit(const LaureateDetailNotFound());
        return;
      }

      List<LaureateModel> related = const [];
      var relatedFromCache = false;
      try {
        final relResult = await _repository.getByCategory(
          laureate.category,
          excludeId: id,
        );
        related = relResult.items;
        relatedFromCache = relResult.fromCache;
      } on Object {
        related = const [];
      }

      if (isClosed) return;
      emit(
        LaureateDetailLoaded(
          laureate: laureate,
          related: related,
          fromCache: result.fromCache || relatedFromCache,
        ),
      );
    } on Object catch (e) {
      if (isClosed) return;
      emit(LaureateDetailError(e.toString()));
    }
  }

  Future<void> retry() async {
    final id = _currentId;
    if (id != null) await load(id);
  }
}
