sealed class LoadException implements Exception {
  const LoadException(this.message);
  final String message;

  @override
  String toString() => message;
}

class NetworkLoadException extends LoadException {
  const NetworkLoadException(super.message);
}

class ServerLoadException extends LoadException {
  const ServerLoadException(super.message);
}

class NotFoundLoadException extends LoadException {
  const NotFoundLoadException(super.message);
}
