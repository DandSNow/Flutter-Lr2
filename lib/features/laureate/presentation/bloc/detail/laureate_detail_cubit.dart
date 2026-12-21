import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/i_laureate_repository.dart';
import 'laureate_detail_state.dart';

class LaureateDetailCubit extends Cubit<LaureateDetailState> {
  final ILaureateRepository _repository;

  LaureateDetailCubit(this._repository) : super(const LaureateDetailLoading());

  Future<void> load(String id) async {
    emit(const LaureateDetailLoading());
    try {
      final laureate = await _repository.getById(id);
      if (isClosed) return;

      if (laureate == null) {
        emit(const LaureateDetailNotFound());
        return;
      }

      // Запрашиваем связанные записи (ту же категорию, исключая текущего)
      final related = await _repository.getByCategory(
        laureate.category,
        excludeId: laureate.id,
      );
      if (isClosed) return;

      emit(LaureateDetailLoaded(laureate: laureate, related: related));
    } catch (_) {
      if (isClosed) return;
      emit(const LaureateDetailNotFound());
    }
  }
}
