class ServerException implements Exception {
  ServerException(this.statusCode, this.message);

  final int statusCode;
  final String message;
}
