import '../../../domain/laureate_model.dart';

sealed class LaureateListState {
  const LaureateListState();
}

class LaureateListLoading extends LaureateListState {
  const LaureateListLoading();
}

class LaureateListError extends LaureateListState {
  const LaureateListError();
}

class LaureateListLoaded extends LaureateListState {
  final List<LaureateModel> laureates;
  final String query;

  const LaureateListLoaded({
    required this.laureates,
    required this.query,
  });
}

class LaureateListNotFound extends LaureateListState {
  final String query;

  const LaureateListNotFound({required this.query});
}