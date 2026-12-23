import '../../../domain/laureate_model.dart';

sealed class LaureateListState {
  const LaureateListState();
}

class LaureateListLoading extends LaureateListState {
  const LaureateListLoading();
}

class LaureateListError extends LaureateListState {
  const LaureateListError(this.message);
  final String message;
}

class LaureateListLoaded extends LaureateListState {
  const LaureateListLoaded({
    required this.laureates,
    required this.query,
    this.fromCache = false,
  });

  final List<LaureateModel> laureates;
  final String query;
  final bool fromCache;
}

class LaureateListNotFound extends LaureateListState {
  const LaureateListNotFound({required this.query, this.fromCache = false});
  final String query;
  final bool fromCache;
}
