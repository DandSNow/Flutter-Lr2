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

class LaureateDetailError extends LaureateDetailState {
  const LaureateDetailError(this.message);
  final String message;
}

class LaureateDetailLoaded extends LaureateDetailState {
  const LaureateDetailLoaded({
    required this.laureate,
    required this.related,
    this.fromCache = false,
  });

  final LaureateModel laureate;
  final List<LaureateModel> related;
  final bool fromCache;
}
