import '../../../domain/laureate_model.dart';

sealed class LaureateDetailState {
  const LaureateDetailState();
}

class LaureateDetailLoading extends LaureateDetailState {
  const LaureateDetailLoading();
}

class LaureateDetailNotFound extends LaureateDetailState {
  const LaureateDetailNotFound();
}

class LaureateDetailLoaded extends LaureateDetailState {
  final LaureateModel laureate;
  final List<LaureateModel> related;

  const LaureateDetailLoaded({
    required this.laureate,
    required this.related,
  });
}